#!/usr/bin/env python3
"""Check every team's knowledge catalog against the graphs, the RAG manifests and itself.

Errors: front matter that does not parse or lacks id, status or steward; an id that does not
match the file's path; an unknown status or rule kind; an accepted entry with no steward; a
graph node, catalog id or RAG id that does not exist; a relative link that does not resolve;
a capability entry without its specification (its own, or that of the slot it fills); a contract for a capability with no entry; an
external constraint or invariant with no source; an error code used but not defined; a rule a
capability contract enforces with no governed_by edge in the graph; a graph
node whose `sources` name a catalog entry that does not exist.
Front matter and specification headers are read through the models in catalog_models.py
(wave 3 of the semantic-tooling migration); what a model refuses is reported as an error.
Prints a coverage summary. Usage: python3 scripts/validate_catalog.py   (needs PyYAML and Pydantic)
"""
import glob, os, pathlib, re, sys
import yaml
from pydantic import ValidationError

import catalog_models as cm

ROOT = pathlib.Path(__file__).resolve().parent.parent
ONT = ROOT / "ontologies"
KINDS = {"capabilities": "capability", "policies": "policy", "invariants": "invariant",
         "state-models": "state-model", "contracts": "contract", "specifications": "specification"}
STATUSES = {"draft", "proposed", "accepted", "retired"}
RULE_KINDS = {"external-constraint", "invariant", "application-policy", "configurable-policy"}
CLASSES = "not-ready|declined|not-permitted|not-found|withdrawn|provider-unavailable|undecided"
SKIP = {"README.md", "index.md", "log.md"}
errors = []


def err(path, msg):
    errors.append(f"{pathlib.Path(path).relative_to(ROOT)}: {msg}")


def front_matter(path, text, kind):
    """The file's front matter (a specification's header) read through its model. Where the model
    refuses it, each reason is an error and the data as read is checked further."""
    if kind != "specification":
        try:
            raw = cm.raw_front_matter(text)
        except yaml.YAMLError as e:
            err(path, f"front matter does not parse: {e}")
            return None
        if raw is None:
            err(path, "no front matter")
            return None
    else:
        raw = cm.header_fields(text)
    try:
        return cm.dump(cm.load(kind, text))
    except ValidationError as e:
        for m in cm.messages(e):
            err(path, f"front matter: {m}")
        return raw


graph_ids, graph_sources, prefixes, caps = set(), [], {}, 0
graph_edges = set()
for g in sorted(glob.glob(str(ONT / "*/knowledge-graph/graph.yaml"))):
    data = yaml.safe_load(open(g))
    prefixes[pathlib.Path(g).parts[-3]] = data["prefix"]
    graph_edges |= {(e["from"], e["type"], e["to"]) for e in data["edges"]}
    for n in data["nodes"]:
        graph_ids.add(n["id"])
        caps += n["type"] == "Capability" and not (n.get("props") or {}).get("abstract")
        if n["type"] in ("Rule", "Document", "Concept") and not n.get("sources"):
            err(g, f"node {n['id']} ({n['type']}) has no sources")
        for s in n.get("sources") or []:
            graph_sources.append((g, n["id"], s))

rag_ids = set()
for m in glob.glob(str(ONT / "*/rag/manifest.yaml")):
    for s in (yaml.safe_load(open(m)) or {}).get("sources") or []:
        rag_ids.add(s["id"])

entries, files = {}, {}          # catalog id -> path ; path -> (kind, meta)
count = {}
for team, p in prefixes.items():
    cat = ONT / team / "knowledge-catalog"
    for path in sorted(glob.glob(str(cat / "**/*"), recursive=True)):
        name = os.path.basename(path)
        if os.path.isdir(path) or name in SKIP:
            continue
        folder = pathlib.Path(path).parent.name
        slug = name.rsplit(".", 1)[0]
        text = open(path).read()
        if name.endswith(".feature"):
            kind, want = "specification", f"{p}:catalog/specification/{slug}"
            meta = front_matter(path, text, kind)
            if meta.get("capability") not in graph_ids:
                err(path, f"capability {meta.get('capability')} is not a graph node")
        elif name.endswith(".md"):
            kind = cm.kind_of(path)
            if kind is None:
                err(path, "file is in no known catalog folder")
                continue
            want = f"{p}:catalog/{kind}" if kind in ("glossary", "errors") else f"{p}:catalog/{kind}/{slug}"
            meta = front_matter(path, text, kind) if kind != "state-model" else cm.raw_front_matter(text)
            if meta is None:
                continue
        else:
            err(path, "unexpected file type")
            continue
        count[kind] = count.get(kind, 0) + 1
        if meta.get("id") != want:
            err(path, f"id is {meta.get('id')!r}, expected {want!r}")
        if meta.get("status") not in STATUSES:
            err(path, f"unknown status {meta.get('status')!r}")
        if not meta.get("steward"):
            err(path, "no steward (use TBD until one is named)")
        if meta.get("status") == "accepted" and str(meta.get("steward")).strip() in ("", "TBD", "None"):
            err(path, "accepted entry has no named steward")
        entries[want] = path
        files[path] = (kind, meta, text, p, slug)

for path, (kind, meta, text, p, slug) in files.items():
    here = os.path.dirname(path)
    for n in meta.get("graph_nodes") or [] if isinstance(meta.get("graph_nodes"), list) else []:
        if n not in graph_ids:
            err(path, f"graph_nodes names {n}, which is not a graph node")
    srcs = meta.get("sources") if isinstance(meta.get("sources"), list) else []
    for s in srcs:
        s = cm.source_text(s)
        tok = s.split()[0] if s.split() else ""
        if re.match(r"^[a-z]+:rag/", tok) and tok not in rag_ids:
            err(path, f"source {tok} is not in a RAG manifest")
        if re.match(r"^[a-z]+:catalog/", tok) and tok not in entries:
            err(path, f"source {tok} is not a catalog entry")
        if tok.startswith("ontologies/") and not (ROOT / tok).exists():
            err(path, f"source path {tok} does not exist")
    for link in re.findall(r"\]\(([^)#\s]+)(?:#[^)]*)?\)", text):
        if not re.match(r"^[a-z]+:", link) and not os.path.exists(os.path.join(here, link)):
            err(path, f"link {link} does not resolve")
    cat = pathlib.Path(path).parents[1] if kind != "glossary" else pathlib.Path(here)
    if kind == "capability":
        if f"{p}:capability/{slug}" not in graph_ids:
            err(path, f"no graph node {p}:capability/{slug}")
        slot_specs = [ONT / "management" / "knowledge-catalog" / "specifications" / f"{t.split('/')[-1]}.feature"
                      for f, ty, t in graph_edges if f == f"{p}:capability/{slug}" and ty == "is_a"]
        # a capability that fills a slot needs only its own entry: the slot's specification covers it
        if not (cat / "specifications" / f"{slug}.feature").exists() and not any(x.exists() for x in slot_specs):
            err(path, "capability entry has no specification")
    if kind in ("policy", "invariant"):
        rk = meta.get("rule_kind")
        if rk not in RULE_KINDS:
            err(path, f"unknown rule_kind {rk!r}")
        if rk in ("external-constraint", "invariant") and not srcs:
            err(path, f"{rk} cites no source")
    if kind == "contract":
        ck = meta.get("contract_kind")
        if ck not in ("capability", "cross-domain"):
            err(path, f"unknown contract_kind {ck!r}")
        if ck == "capability":
            c = meta.get("capability")
            if c not in graph_ids:
                err(path, f"capability {c} is not a graph node")
            elif f"{c.split(':')[0]}:catalog/capability/{c.split('/')[-1]}" not in entries:
                err(path, f"contract for {c}, which has no capability entry")
            sec = re.search(r"## Rules enforced\n(.*?)(?=\n## )", text, re.S)
            for rp, rkind, rslug in re.findall(r"`([a-z]+):catalog/(policy|invariant)/([a-z0-9-]+)`", sec.group(1) if sec else ""):
                rule = f"{rp}:{rkind}/{rslug}"
                if rule in graph_ids and (c, "governed_by", rule) not in graph_edges:
                    err(path, f"enforces {rule}, but the graph has no governed_by edge from {c}")

defined = {}
for path, (kind, meta, text, p, slug) in files.items():
    if kind == "errors":
        for code in re.findall(r"^\| `([^`]+)` \|", text, re.M):
            if not re.match(rf"^{p}\.({CLASSES})\.[a-z0-9-]+$", code):
                err(path, f"error code {code} does not follow <prefix>.<class>.<condition>")
            if code in defined:
                err(path, f"error code {code} is defined twice")
            defined[code] = path
for path, (kind, meta, text, p, slug) in files.items():
    if kind == "contract":
        for code in set(re.findall(rf"`((?:{'|'.join(prefixes.values())})\.(?:{CLASSES})\.[a-z0-9-]+)`", text)):
            if code not in defined:
                err(path, f"error code {code} is not defined in an errors.md")

for g, nid, s in graph_sources:
    if re.match(r"^[a-z]+:catalog/", s) and s not in entries:
        err(g, f"node {nid} names source {s}, which is not a catalog entry")
    if re.match(r"^[a-z]+:rag/", s) and s not in rag_ids:
        err(g, f"node {nid} names source {s}, which is not in a RAG manifest")

for msg in errors:
    print("error:", msg)
accepted = sum(1 for k, m, *_ in files.values() if m.get("status") == "accepted")
print(f"{len(files)} catalog file(s): " + ", ".join(f"{v} {k}" for k, v in sorted(count.items()))
      + f"; {accepted} accepted; {len(defined)} error code(s)")
slots = len(glob.glob(str(ONT / "*/knowledge-catalog/capabilities/common-*.md")))  # slots (abstract capabilities) are not candidates
print(f"coverage: {count.get('capability', 0) - slots} of {caps} capabilities have a catalog entry, "
      f"{count.get('specification', 0) - slots} a specification, "
      f"{sum(1 for k, m, *_ in files.values() if k == 'contract' and m.get('contract_kind') == 'capability') - slots} a contract"
      + (f"; {slots} slot(s) of common journey shapes are written once" if slots else ""))
print(f"{len(errors)} error(s)")
sys.exit(1 if errors else 0)
