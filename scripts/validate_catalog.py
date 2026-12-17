#!/usr/bin/env python3
"""Check every team's knowledge catalog against the graphs, the RAG manifests and itself.

Errors: front matter that does not parse or lacks id, status or steward; an id that does not
match the file's path; an unknown status or rule kind; an accepted entry with no steward; a
catalog id or RAG id that does not exist; a relative link that does not resolve; an external
constraint or invariant with no source; an error code used but not defined or not well formed.
Front matter and specification headers are read through the models in catalog_models.py
(wave 3 of the semantic-tooling migration); what a model refuses is reported as an error.

The checks that test the graph (E1 to E9: a graph node a specification, an entry or a contract names
that does not exist; a capability entry with no graph node or no specification; a contract for a
capability with no entry; a rule a contract enforces with no governed_by edge; a graph node whose
sources name no catalog entry, or that has no sources) are SHACL shapes, in
ontologies/_schemas/shapes/catalog-checks.ttl. They were Python here until wave 9 of the
semantic-tooling migration retired them (The Board, for Governance, 12 December 2026). This script
runs them as errors over the RDF export of the graphs and the catalogs' facts (scripts/catalog_facts.py),
both built in memory and never written; scripts/seeded_catalog_checks.py checks that they still catch
every seeded fault.

Warnings (printed, do not fail): a capability contract's "Related capabilities" table against the graph's
typed edges (group G, ontologies/_schemas/shapes/contract-checks.ttl, added 13 December 2026 as a new
check: a row the graph does not have, G1; an edge neither capability's contract lists, G2), and a row of
that table that cannot be read.
Prints a coverage summary. Usage: python3 scripts/validate_catalog.py
(needs PyYAML, Pydantic v2, rdflib and pySHACL)
"""
import glob, os, pathlib, re, sys
import yaml
from pydantic import ValidationError
from rdflib import Graph

import catalog_facts as cf
import catalog_models as cm
import export_rdf as ex
import models
import validate_shapes as vs
import check_result

check_result.install()   # a crash exits 2 (could not run), never 1 (findings)

ROOT = pathlib.Path(__file__).resolve().parent.parent
ONT = ROOT / "ontologies"
CHECKS = [ONT / "_schemas" / "shapes" / "catalog-checks.ttl", ONT / "_schemas" / "shapes" / "contract-checks.ttl"]
KINDS = {"capabilities": "capability", "policies": "policy", "invariants": "invariant",
         "state-models": "state-model", "contracts": "contract", "specifications": "specification"}
STATUSES = {"draft", "proposed", "accepted", "deprecated", "retired"}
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


graph_sources, prefixes, caps = [], {}, 0
for g in sorted(glob.glob(str(ONT / "*/knowledge-graph/graph.yaml"))):
    data = yaml.safe_load(open(g))
    prefixes[pathlib.Path(g).parts[-3]] = data["prefix"]
    for n in data["nodes"]:
        caps += n["type"] == "Capability" and not (n.get("props") or {}).get("abstract")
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
    srcs = meta.get("sources") if isinstance(meta.get("sources"), list) else []
    for s in srcs:
        s = str(s)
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
    if re.match(r"^[a-z]+:rag/", s) and s not in rag_ids:
        err(g, f"node {nid} names source {s}, which is not in a RAG manifest")

# a "Related capabilities" row that cannot be read is a warning: group G (contract-checks.ttl) cannot check it
labels = cf.capability_labels(ONT)
warnings = []
for path, (kind, meta, text, p, slug) in files.items():
    if kind == "contract" and meta.get("contract_kind") == "capability":
        for row, reason in cf.related_rows(text, str(meta.get("capability")), labels)[1]:
            warnings.append(f"{pathlib.Path(path).relative_to(ROOT)}: Related capabilities row cannot be read ({reason}): {row}")


def graph_checks():
    """The checks that test the graph (E1 to E9, errors; G1 and G2, warnings), as shapes over the export and
    the catalogs' facts. A graph
    file the models refuse is reported by validate_graphs.py; then the shapes cannot run, and that is said."""
    graphs = []
    for g in models.graph_paths():
        try:
            graphs.append((models.read_yaml(g)["prefix"], models.load(models.read_yaml(g))))
        except Exception as e:      # noqa: BLE001 - any refusal: validate_graphs.py names it
            errors.append(f"{g.relative_to(ROOT)}: does not load ({type(e).__name__}), so the graph checks "
                          f"of the catalog did not run; see validate_graphs.py")
            return
    e = ex.Exporter()
    e.run(graphs)
    for t in cf.build(prefixes, ONT):
        e.g.add(t)
    shapes = Graph()
    for path in CHECKS:
        shapes.parse(path, format="turtle")
    for name, severity, focus, message in vs.findings(e.g, shapes):
        (errors if severity == "Violation" else warnings).append(f"{focus}: {message} ({name})")


graph_checks()
for msg in warnings:
    print("warning:", msg)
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
print(f"{len(warnings)} warning(s), {len(errors)} error(s)")
sys.exit(1 if errors else 0)
