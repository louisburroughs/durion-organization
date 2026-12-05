#!/usr/bin/env python3
"""Validate every ontologies/*/knowledge-graph/*.yaml against the shared schema.

Checks the JSON Schema, that node ids use the file's prefix and are unique,
that every edge points at a node defined in some graph, and that every concrete
journey that is_a an abstract journey matches its shape or lists the difference
in props.deviations (see "Abstract and concrete journeys" in _schemas/README.md).
Usage: python3 scripts/validate_graphs.py   (needs PyYAML; uses jsonschema if installed)
"""
import glob, json, pathlib, sys
import yaml

root = pathlib.Path(__file__).resolve().parent.parent / "ontologies"
schema = json.loads((root / "_schemas/knowledge-graph.schema.json").read_text())
try:
    import jsonschema
except ImportError:
    jsonschema = None
    print("note: jsonschema not installed; checking structure and references only")

errors, ids, graphs = [], {}, []
for path in sorted(glob.glob(str(root / "*/knowledge-graph/*.yaml"))):
    rel = pathlib.Path(path).relative_to(root.parent)
    data = yaml.safe_load(open(path)) or {}
    if jsonschema:
        for e in jsonschema.Draft202012Validator(schema).iter_errors(data):
            errors.append(f"{rel}: {'/'.join(map(str, e.path))}: {e.message}")
    graphs.append((rel, data))
    for n in data.get("nodes") or []:
        nid = n.get("id", "")
        if not nid.startswith(f"{data.get('prefix')}:"):
            errors.append(f"{rel}: node {nid} does not use prefix '{data.get('prefix')}:'")
        if nid in ids:
            errors.append(f"{rel}: duplicate node id {nid} (also in {ids[nid]})")
        ids[nid] = rel

for rel, data in graphs:
    for e in data.get("edges") or []:
        for end in ("from", "to"):
            if e.get(end) not in ids:
                errors.append(f"{rel}: edge {e.get('from')} -[{e.get('type')}]-> {e.get('to')}: unknown {end} node")

# Abstract and concrete journeys -------------------------------------------------
warnings = []
nodes = {n["id"]: n for _, d in graphs for n in d.get("nodes") or []}
edges = [e for _, d in graphs for e in d.get("edges") or []]
is_abstract = lambda i: bool((nodes.get(i, {}).get("props") or {}).get("abstract"))
is_a = {}
for e in edges:
    if e.get("type") == "is_a":
        is_a.setdefault(e["from"], []).append(e["to"])
uses = {}
for e in edges:
    if e.get("type") == "uses" and ":journey/" in e.get("from", ""):
        uses.setdefault(e["from"], []).append((e["to"], (e.get("props") or {}).get("stage"), bool((e.get("props") or {}).get("optional"))))
DEVIATIONS = {"add-capability", "omit-capability", "add-stage", "omit-stage", "move-stage", "slot-unfilled"}

for nid, n in nodes.items():
    props = n.get("props") or {}
    if n["type"] == "Capability" and props.get("abstract"):
        if any(e["from"] == nid and e["type"] in ("part_of", "owned_by") for e in edges):
            errors.append(f"{nid}: a slot (abstract capability) is not part_of a subdomain and has no owner")
        fillers = [f for f, ts in is_a.items() if nid in ts]
        if len(fillers) < 2:
            warnings.append(f"{nid}: slot filled by {len(fillers)} capability(ies)")
    if n["type"] != "Journey":
        continue
    stages = props.get("stages") or []
    if props.get("abstract"):
        keys = [s.get("key") for s in stages]
        if None in keys or len(set(keys)) != len(keys):
            errors.append(f"{nid}: every stage of an abstract journey needs a unique key")
        if any(s.get("roles") for s in stages):
            errors.append(f"{nid}: an abstract journey's stages carry no roles")
        if any(e["from"] == nid and e["type"] == "relates_to" and (e.get("props") or {}).get("home") for e in edges):
            errors.append(f"{nid}: an abstract journey has no home domain")
        if is_a.get(nid):
            errors.append(f"{nid}: an abstract journey is_a nothing")
        continue
    parents = [t for t in is_a.get(nid, []) if nodes.get(t, {}).get("type") == "Journey"]
    if not parents:
        if props.get("deviations") or any(s.get("of") for s in stages):
            errors.append(f"{nid}: has deviations or stage 'of' keys but is_a no abstract journey")
        continue
    if len(parents) > 1 or not is_abstract(parents[0]):
        errors.append(f"{nid}: a journey is_a at most one journey, and that journey is abstract")
        continue
    shape = nodes[parents[0]]
    keys = [s["key"] for s in shape["props"].get("stages") or []]
    prefix = nid.split(":")[0]
    devs = props.get("deviations") or []
    used_devs = set()

    def recorded(kind, stage, cap=None, name=None):
        for i, d in enumerate(devs):
            if d.get("kind") == kind and (stage is None or d.get("stage") == stage) and (cap is None or d.get("capability") == cap) and (name is None or d.get("name") == name):
                used_devs.add(i)
                return True
        return False

    for i, d in enumerate(devs):
        if d.get("kind") not in DEVIATIONS:
            errors.append(f"{nid}: deviation {i + 1}: unknown kind {d.get('kind')}")
        if not d.get("reason"):
            errors.append(f"{nid}: deviation {i + 1}: no reason")
        if d.get("kind") != "slot-unfilled" and not d.get("decision"):
            warnings.append(f"{nid}: {d.get('kind')} at '{d.get('stage')}' ({d.get('capability') or d.get('name') or ''}) is proposed, no decision yet")
    ofs = [s.get("of") for s in stages]
    for k in keys:
        if ofs.count(k) > 1:
            errors.append(f"{nid}: abstract stage '{k}' appears {ofs.count(k)} times")
        elif ofs.count(k) == 0 and not recorded("omit-stage", k):
            errors.append(f"{nid}: abstract stage '{k}' is neither present nor in an omit-stage deviation")
    order = [k for k in ofs if k in keys and not recorded("move-stage", k)]
    if order != [k for k in keys if k in order]:
        errors.append(f"{nid}: stages are not in the abstract order (record a move-stage deviation)")
    shape_uses = {}
    for to, st, opt in uses.get(parents[0], []):
        shape_uses.setdefault(keys[st - 1], []).append((to, opt))
    for num, s in enumerate(stages, 1):
        mine = [to for to, st, _ in uses.get(nid, []) if st == num]
        k = s.get("of")
        if k is None:
            if not recorded("add-stage", None, name=s.get("name")):
                errors.append(f"{nid}: stage {num} '{s.get('name')}' has no 'of' and no add-stage deviation")
            continue
        if k not in keys:
            errors.append(f"{nid}: stage {num}: 'of: {k}' is not a stage of {parents[0]}")
            continue
        allowed = set()
        for to, opt in shape_uses.get(k, []):
            if is_abstract(to):
                fill = [c for c in mine if to in is_a.get(c, []) and c.startswith(prefix + ":")]
                allowed.update(fill)
                if not fill and not recorded("slot-unfilled", k, to):
                    errors.append(f"{nid}: stage {num} ({k}): slot {to} is not filled by a capability of this team and no slot-unfilled deviation records it")
                if fill and any(d.get("kind") == "slot-unfilled" and d.get("stage") == k and d.get("capability") == to for d in devs):
                    errors.append(f"{nid}: stage {num} ({k}): slot {to} is filled, but a slot-unfilled deviation still lists it")
            else:
                allowed.add(to)
                if to not in mine and not opt and not recorded("omit-capability", k, to):
                    errors.append(f"{nid}: stage {num} ({k}): shared capability {to} is not used and no omit-capability deviation records it")
        for c in mine:
            if c not in allowed and not recorded("add-capability", k, c):
                errors.append(f"{nid}: stage {num} ({k}): {c} is not in the shape and no add-capability deviation records it")
    for i, d in enumerate(devs):
        if i not in used_devs and d.get("kind") in DEVIATIONS:
            errors.append(f"{nid}: deviation {i + 1} ({d.get('kind')} at '{d.get('stage')}') matches no real difference")

for msg in warnings:
    print("warning:", msg)

for msg in errors:
    print("error:", msg)
print(f"{len(graphs)} graph file(s), {len(ids)} node(s), {len(warnings)} warning(s), {len(errors)} error(s)")
sys.exit(1 if errors else 0)
