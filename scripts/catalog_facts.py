"""The knowledge catalogs' facts as an RDF graph of their own, for the group E shapes only (wave 8 of the
semantic-tooling migration).

The group E shapes (ontologies/_schemas/shapes/catalog-checks.ttl) are validate_catalog.py's checks that
test the graph, written as SHACL. They need some facts of the catalog entries next to the graph. As the
migration plan says for group E, the facts go in a named graph of their own, <BASE>/catalog. They are built
the way group F's tool facts are (scripts/tool_facts.py):

- Only the facts a group E or G shape reads: each catalog file's id (from its path, as validate_catalog.py
  works it out), its kind and its team; the `graph_nodes` it names; a specification's or a capability
  contract's capability; a contract's kind; the policies and invariants a capability contract lists under
  "Rules enforced"; and, for group G (contract-checks.ttl, 13 December 2026), the rows of its "Related
  capabilities" table as (from, edge type, to), with two lookups built from them (each capability's
  contract, and a `listed_<type>` triple per row). No prose, and no status, steward, sources, links or error
  codes: the checks on those stay in validate_catalog.py.
- Their own terms, in their own namespace, <BASE>/vocab/catalog#.
- Built in memory and never written: not part of build/rdf/knowledge-graph.ttl, the competency queries or
  the graph tool's loader. Only validate_catalog.py (which runs the group E shapes as its checks since
  wave 9, 12 December 2026), validate_shapes.py and seeded_catalog_checks.py call it.
- No graph.yaml changes.

The front matter is read as validate_catalog.py reads it: through the models in catalog_models.py, or as
written where a model refuses it (validate_catalog.py reports the refusal and goes on with the data as
written). A file whose front matter does not parse, or that is in no known catalog folder, is left out, as
validate_catalog.py checks nothing further in it.

Needs PyYAML, Pydantic v2 and rdflib.
"""
from __future__ import annotations

import glob, os, pathlib, re

import yaml
from pydantic import ValidationError
from rdflib import RDF, BNode, Graph, Literal, Namespace, URIRef

import catalog_models as cm
import export_rdf as ex

ROOT = pathlib.Path(__file__).resolve().parent.parent
DVC = Namespace(f"{ex.BASE}/vocab/catalog#")
NAME = URIRef(f"{ex.BASE}/catalog")    # the named graph
SKIP = {"README.md", "index.md", "log.md"}
RULES = re.compile(r"`([a-z]+):catalog/(policy|invariant)/([a-z0-9-]+)`")


TYPED = ("requires", "precedes", "triggers", "parallel_with")
CAP_ID = re.compile(r"[a-z]+:capability/[a-z0-9-]+")
SKIP_TYPES = re.compile(r"^(relates_to|edge|\(none.*\))$", re.I)


def related_rows(text: str, own: str, labels: dict[str, str]):
    """The rows of a capability contract's "Related capabilities" table, as (from, type, to) ids, and the rows
    that cannot be read, as (row text, reason). A cell is read from the capability ids it names (several ids
    make several rows); else from a capability's current label, the contract's own title or "this
    capability", each meaning that capability. A row whose type carries a note in brackets (proposed, to be
    removed, to confirm) is a proposal, not a statement of the graph, and is left out; so are relates_to
    rows, which are not typed edges, and rows that say there is none."""
    sec = re.search(r"^## Related capabilities\n(.*?)(?=^## |\Z)", text, re.S | re.M)
    title = re.search(r"^# (.+?): capability contract", text, re.M)
    own_names = {"this capability", "this"} | ({title.group(1).strip().lower()} if title else set())
    rows, unreadable = [], []
    for line in (sec.group(1) if sec else "").splitlines():
        if not line.startswith("|"):
            continue
        cells = [c.strip() for c in line.strip().strip("|").split("|")]
        if len(cells) < 3 or cells[1].lower() == "edge" or set(cells[0]) <= set("- :"):    # header, rule
            continue
        typ_cell = cells[1].replace("`", "").strip()
        typ = typ_cell.split()[0] if typ_cell else ""
        if not typ_cell or SKIP_TYPES.match(typ_cell) or (typ in TYPED and "(" in typ_cell):
            continue
        if typ not in TYPED:
            unreadable.append((line.strip(), f"edge type {typ_cell!r} is not one of {', '.join(TYPED)}"))
            continue

        def resolve(cell):
            ids = CAP_ID.findall(cell)
            if ids:
                return ids
            name = cell.replace("`", "").strip().lower()
            if name in own_names:
                return [own]
            return [labels[name]] if name in labels else []
        a, b = resolve(cells[0]), resolve(cells[2])
        if not a or not b:
            unreadable.append((line.strip(), "a capability it names is not a capability id or label"))
            continue
        rows.extend((x, typ, y) for x in a for y in b)
    return rows, unreadable


def capability_labels(ont: pathlib.Path) -> dict[str, str]:
    """Each capability's label, in lower case, mapped to its id, over every graph under `ont`."""
    out = {}
    for path in sorted(glob.glob(str(ont / "*" / "knowledge-graph" / "graph.yaml"))):
        for n in (yaml.load(open(path), Loader=getattr(yaml, "CSafeLoader", yaml.SafeLoader)) or {}).get("nodes") or []:
            if n.get("type") == "Capability" and n.get("label"):
                out[str(n["label"]).strip().lower()] = n["id"]
    return out


def ref(x):
    """An id-shaped value as the IRI of that id; anything else as text."""
    return ex.iri(x) if isinstance(x, str) and ex.ID.match(x) else Literal(str(x))


def meta_of(kind: str, text: str):
    """The front matter as validate_catalog.py reads it; None where it reads none."""
    if kind == "state-model":
        try:
            return cm.raw_front_matter(text)
        except yaml.YAMLError:
            return None
    if kind == "specification":
        raw = cm.header_fields(text)
    else:
        try:
            raw = cm.raw_front_matter(text)
        except yaml.YAMLError:
            return None
        if raw is None:
            return None
    try:
        return cm.dump(cm.load(kind, text))
    except ValidationError:
        return raw


def file_id(path: str, prefix: str):
    """(kind, id) of a catalog file, as validate_catalog.py works them out from its path; None if it checks
    nothing in it."""
    name = os.path.basename(path)
    slug = name.rsplit(".", 1)[0]
    if name.endswith(".feature"):
        return "specification", f"{prefix}:catalog/specification/{slug}"
    if not name.endswith(".md"):
        return None
    kind = cm.kind_of(path)
    if kind is None:
        return None
    return kind, (f"{prefix}:catalog/{kind}" if kind in ("glossary", "errors") else f"{prefix}:catalog/{kind}/{slug}")


def build(prefixes: dict[str, str], ont: pathlib.Path = ROOT / "ontologies") -> Graph:
    """The catalog facts. `prefixes` maps a team folder to its graph prefix."""
    g = Graph(identifier=NAME)
    g.bind("dvc", DVC)
    labels = capability_labels(ont)
    for team, prefix in sorted(prefixes.items()):
        t = ex.iri(f"{prefix}:team")
        for path in sorted(glob.glob(str(ont / team / "knowledge-catalog" / "**" / "*"), recursive=True)):
            if os.path.isdir(path) or os.path.basename(path) in SKIP:
                continue
            found = file_id(path, prefix)
            if found is None:
                continue
            kind, fid = found
            text = open(path).read()
            meta = meta_of(kind, text)
            if meta is None:
                continue
            e = ex.iri(fid)
            g.add((e, RDF.type, DVC.Entry))
            g.add((e, DVC.kind, Literal(kind)))
            g.add((e, DVC.team, t))
            nodes = meta.get("graph_nodes")
            for n in (nodes or []) if isinstance(nodes, list) else []:
                g.add((e, DVC.graphNode, ref(str(n))))
            if kind == "specification" and meta.get("capability") is not None:
                g.add((e, DVC.capability, ref(str(meta["capability"]))))
            if kind == "contract":
                ck = meta.get("contract_kind")
                if ck is not None:
                    g.add((e, DVC.contractKind, Literal(str(ck))))
                if ck == "capability":
                    if meta.get("capability") is not None:
                        g.add((e, DVC.capability, ref(str(meta["capability"]))))
                    sec = re.search(r"## Rules enforced\n(.*?)(?=\n## )", text, re.S)
                    for rp, rkind, rslug in RULES.findall(sec.group(1) if sec else ""):
                        g.add((e, DVC.enforces, ex.iri(f"{rp}:{rkind}/{rslug}")))
                    own = str(meta.get("capability"))
                    if ex.ID.match(own):
                        # the reverse link and the listed_* triples below are lookups for the group G shapes,
                        # which rdflib answers far faster than the joins they stand for
                        g.add((ex.iri(own), DVC.capabilityContract, e))
                    for a, typ, b in sorted(set(related_rows(text, own, labels)[0])):
                        r = BNode()
                        g.add((e, DVC.related, r))
                        g.add((r, DVC.fromCapability, ex.iri(a)))
                        g.add((r, DVC.edgeType, ex.DV[typ]))
                        g.add((r, DVC.toCapability, ex.iri(b)))
                        g.add((ex.iri(a), DVC[f"listed_{typ}"], ex.iri(b)))
    return g
