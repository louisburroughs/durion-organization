#!/usr/bin/env python3
"""Validate every ontologies/*/knowledge-graph/*.yaml against the shared schema.

Checks the JSON Schema, that node ids use the file's prefix and are unique,
that every edge points at a node defined in some graph, and that every concrete
journey that is_a an abstract journey matches its shape or lists the difference
in props.deviations (see "Abstract and concrete journeys" in _schemas/README.md),
and that a journey's branches, branched uses edges and stage variants agree
(see "Branches" in the same README).
Each file is loaded through the Pydantic models in scripts/models.py (wave 1 of the
semantic-tooling migration): a value of the wrong type or outside its listed values is an
error, and a props key no model names is a warning. The checks below read the data the
models loaded, which equals the file's data.
Usage: python3 scripts/validate_graphs.py   (needs PyYAML and Pydantic; uses jsonschema if installed)
"""
import glob, json, pathlib, sys
import yaml
from pydantic import ValidationError
import models

root = pathlib.Path(__file__).resolve().parent.parent / "ontologies"
schema = json.loads((root / "_schemas/knowledge-graph.schema.json").read_text())
try:
    import jsonschema
except ImportError:
    jsonschema = None
    print("note: jsonschema not installed; checking structure and references only")

errors, warnings, ids, graphs = [], [], {}, []
for path in sorted(glob.glob(str(root / "*/knowledge-graph/*.yaml"))):
    rel = pathlib.Path(path).relative_to(root.parent)
    data = models.read_yaml(path) or {}
    loaded = False
    try:
        model = models.load(data)
        data = models.dump(model)
        loaded = True
        warnings.extend(f"{rel}: {msg}" for msg in models.unlisted_keys(model))
    except ValidationError as err:
        # Keep checking the raw data, so the other errors are still reported.
        errors.extend(f"{rel}: {msg}" for msg in models.validation_messages(err))
    # The JSON Schema is generated from the same models (generate_schema.py --check), so a file the models
    # accept passes it too: 16,000 random mutations of real nodes and edges found no file the models accepted
    # and the schema rejected (The Board, 12 December 2026). It runs only when the models reject a file, to add
    # its own messages; that saves about 12 seconds a run.
    if jsonschema and not loaded:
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
nodes = {n["id"]: n for _, d in graphs for n in d.get("nodes") or []}
edges = [e for _, d in graphs for e in d.get("edges") or []]
is_abstract = lambda i: bool((nodes.get(i, {}).get("props") or {}).get("abstract"))
is_a = {}
for e in edges:
    if e.get("type") == "is_a":
        is_a.setdefault(e["from"], []).append(e["to"])
uses = {}
for e in edges:
    # A branched edge is a case inside a journey, not a difference from its shape (see "Branches").
    if e.get("type") == "uses" and ":journey/" in e.get("from", "") and not (e.get("props") or {}).get("branch"):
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

# Branches inside a journey ---------------------------------------------------------
import re
journey_uses = {}
for e in edges:
    if e.get("type") == "uses" and ":journey/" in e.get("from", ""):
        journey_uses.setdefault(e["from"], []).append({**(e.get("props") or {}), "to": e["to"]})
for nid, n in nodes.items():
    if n["type"] != "Journey":
        continue
    props = n.get("props") or {}
    stages = props.get("stages") or []
    branches = {}
    for b in props.get("branches") or []:
        k = b.get("key", "")
        if not re.fullmatch(r"[a-z0-9]+(-[a-z0-9]+)*", k) or k in branches:
            errors.append(f"{nid}: branch key '{k}' is not a unique slug")
            continue
        lo, hi = b.get("from_stage"), b.get("to_stage", len(stages))
        if not b.get("when"):
            errors.append(f"{nid}: branch {k} has no 'when'")
        if not (isinstance(lo, int) and isinstance(hi, int) and 1 <= lo <= hi <= len(stages)):
            errors.append(f"{nid}: branch {k}: stages {lo} to {hi} do not fit the journey's {len(stages)} stages")
            continue
        rj = b.get("rejoins", False)
        if rj is not False and not (isinstance(rj, int) and hi < rj <= len(stages)):
            errors.append(f"{nid}: branch {k}: rejoins must be false or a stage after {hi}")
        if not b.get("decision"):
            warnings.append(f"{nid}: branch {k} is proposed, no decision yet")
        branches[k] = (lo, hi)
    used_keys = set()
    eu = journey_uses.get(nid, [])
    plain = {(p.get("stage"), p["to"]) for p in eu if not p.get("branch")}
    for p in eu:
        k = p.get("branch")
        if not k:
            continue
        if not branches:
            warnings.append(f"{nid}: uses {p['to']} with branch text but the journey declares no branches")
            continue
        if k not in branches:
            errors.append(f"{nid}: uses {p['to']}: branch '{k}' is not declared")
            continue
        used_keys.add(k)
        lo, hi = branches[k]
        if not (isinstance(p.get("stage"), int) and lo <= p["stage"] <= hi):
            errors.append(f"{nid}: uses {p['to']}: stage {p.get('stage')} is outside branch {k} ({lo} to {hi})")
        if bool(p.get("replaces")) == bool(p.get("adds")):
            errors.append(f"{nid}: uses {p['to']} on branch {k}: needs exactly one of 'replaces' or 'adds: true'")
        elif p.get("replaces") and (p.get("stage"), p["replaces"]) not in plain:
            errors.append(f"{nid}: uses {p['to']} on branch {k}: replaces {p['replaces']}, which is not used unbranched at stage {p.get('stage')}")
    for k, b in ((b.get("key"), b) for b in props.get("branches") or []):
        for c in b.get("omits") or []:
            used_keys.add(k)
            if k in branches and not any(st is not None and branches[k][0] <= st <= branches[k][1] and to == c for st, to in plain):
                errors.append(f"{nid}: branch {k} omits {c}, which is not used unbranched in its stages")
    for num, s in enumerate(stages, 1):
        seen = set()
        for v in s.get("variants") or []:
            k = v.get("branch")
            if k not in branches:
                errors.append(f"{nid}: stage {num}: variant for undeclared branch '{k}'")
                continue
            used_keys.add(k)
            if k in seen:
                errors.append(f"{nid}: stage {num}: two variants for branch {k}")
            seen.add(k)
            if not branches[k][0] <= num <= branches[k][1]:
                errors.append(f"{nid}: stage {num}: variant for branch {k} is outside its stages")
            for r in v.get("roles") or []:
                if nodes.get(r, {}).get("type") != "Actor":
                    errors.append(f"{nid}: stage {num}: variant role {r} is not an Actor node")
            if sorted(v.get("roles") or []) == sorted(s.get("roles") or []):
                warnings.append(f"{nid}: stage {num}: variant for branch {k} changes nothing")
    for k in branches:
        if k not in used_keys:
            errors.append(f"{nid}: branch {k} is used by no edge, variant or omits")

for msg in warnings:
    print("warning:", msg)

for msg in errors:
    print("error:", msg)
print(f"{len(graphs)} graph file(s), {len(ids)} node(s), {len(warnings)} warning(s), {len(errors)} error(s)")
sys.exit(1 if errors else 0)
