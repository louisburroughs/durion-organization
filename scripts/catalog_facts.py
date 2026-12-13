"""The knowledge catalogs' facts as an RDF graph of their own, for the group E shapes only (wave 8 of the
semantic-tooling migration).

The group E shapes (ontologies/_schemas/shapes/catalog-checks.ttl) are validate_catalog.py's checks that
test the graph, written as SHACL. They need some facts of the catalog entries next to the graph. As the
migration plan says for group E, the facts go in a named graph of their own, <BASE>/catalog. They are built
the way group F's tool facts are (scripts/tool_facts.py):

- Only the facts a group E shape reads: each catalog file's id (from its path, as validate_catalog.py
  works it out), its kind and its team; the `graph_nodes` it names; a specification's or a capability
  contract's capability; a contract's kind; and the policies and invariants a capability contract lists under
  "Rules enforced". No prose, and no status, steward, sources, links or error codes: the checks on those
  stay in validate_catalog.py.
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
from rdflib import RDF, Graph, Literal, Namespace, URIRef

import catalog_models as cm
import export_rdf as ex

ROOT = pathlib.Path(__file__).resolve().parent.parent
DVC = Namespace(f"{ex.BASE}/vocab/catalog#")
NAME = URIRef(f"{ex.BASE}/catalog")    # the named graph
SKIP = {"README.md", "index.md", "log.md"}
RULES = re.compile(r"`([a-z]+):catalog/(policy|invariant)/([a-z0-9-]+)`")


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
    return g
