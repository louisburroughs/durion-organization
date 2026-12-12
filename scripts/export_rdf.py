#!/usr/bin/env python3
"""Export the four knowledge graphs to RDF (Turtle), and prove nothing was lost (wave 5 of the
semantic-tooling migration).

The export is generated, never committed and never edited: graph.yaml stays the only authored
source. It follows "The RDF mapping" and "How journey structure survives the qualified-edge
mapping" in ontologies/technical/domain-models/reviews/semantic-tooling.md:

- every node is a resource typed with its node type (`dv:Capability` ...), with its label,
  description, sources and props; a props key that holds an id (as the models in models.py type
  it) points at that node, other values are typed literals, lists of plain values keep their order;
- every node also has a definition record: which graph file defines it, and where;
- every edge is a plain triple; an edge with props is also a qualified edge node with `dv:from`,
  `dv:edgeType`, `dv:to` and one `dvp:<key>` per prop, named by a hash of the edge;
- a journey's stages, branches, variants and deviations are nodes of their own
  (`<journey>#stage-3`, `#stage-need`, `#branch-<key>`, `#deviation-1`, `#stage-3-variant-<key>`);
  a `uses` edge's stage also links to its stage node (`dvp:atStage`), and a concrete stage's `of`
  and a deviation's stage link to the abstract journey's stage. Stages, branches, variants and
  deviations carry their place in their list (`dvp:order`), so two that share a key, and so an IRI,
  show as one node with two orders (the wave 8 shapes count them).

The base IRI is a placeholder under .invalid, a top-level domain reserved never to resolve, as
decision 4 asked; it changes in one line (BASE).

Usage:
  python3 scripts/export_rdf.py            write build/rdf/knowledge-graph.ttl, then read it back and
                                           check the counts and the reverse check (edges rebuilt from
                                           the RDF equal the YAML edges, props included)
Needs PyYAML, Pydantic v2 and rdflib.
"""
from __future__ import annotations

import collections, hashlib, json, pathlib, re, sys

import yaml
from pydantic import BaseModel
from rdflib import RDF, RDFS, XSD, BNode, Graph, Literal, Namespace, URIRef
from rdflib.collection import Collection

import models

ROOT = pathlib.Path(__file__).resolve().parent.parent
OUT = ROOT / "build" / "rdf" / "knowledge-graph.ttl"
BASE = "https://ontology.durion.invalid"   # placeholder (decision 4): never resolves
DV = Namespace(f"{BASE}/vocab#")            # classes and edge properties
DVP = Namespace(f"{BASE}/vocab/prop#")      # props
ID = re.compile(r"^([a-z][a-z0-9-]*):([a-z0-9][a-z0-9/_-]*)$")
NODE_ID_PATTERN = "^[a-z][a-z0-9-]*:[a-z0-9][a-z0-9/_-]*$"   # models.NodeId
NODE_TYPES = [m.model_fields["type"].annotation.__args__[0] for m in models.NODE_MODELS]
EDGE_TYPES = [m.model_fields["type"].annotation.__args__[0] for m in models.EDGE_MODELS]
# props whose value is a key of something inside the same journey, not text
LIST_ITEMS = {"stages": "stage", "branches": "branch", "deviations": "deviation", "variants": "variant"}


def iri(node_id: str) -> URIRef:
    prefix, rest = ID.match(node_id).groups()
    return URIRef(f"{BASE}/{prefix}/{rest}")


def holds_id(model: type[BaseModel], field: str) -> bool:
    """Whether the models type this field as a node id (or a list of them)."""
    f = model.model_fields.get(field)
    return f is not None and NODE_ID_PATTERN in repr(f)


def literal(v):
    if isinstance(v, bool):
        return Literal(v, datatype=XSD.boolean)
    if isinstance(v, int):
        return Literal(v, datatype=XSD.integer)
    return Literal(v)


class Exporter:
    def __init__(self):
        self.g = Graph()
        self.g.bind("dv", DV)
        self.g.bind("dvp", DVP)
        self.g.bind("rdfs", RDFS)
        self.warnings, self.qualified, self.extra_qualified = [], 0, 0
        self.stage_iri = {}     # (journey id, stage number) -> IRI
        self.stage_by_key = {}  # (journey id, key) -> IRI
        self.shape_of = {}      # concrete journey id -> abstract journey id (is_a)

    # vocabulary ----------------------------------------------------------------------------------
    def vocabulary(self):
        for t in NODE_TYPES:
            self.g.add((DV[t], RDF.type, RDFS.Class))
        for t in EDGE_TYPES:
            self.g.add((DV[t], RDF.type, RDF.Property))
        self.g.add((DV.Edge, RDF.type, RDFS.Class))
        self.g.add((DV.Definition, RDF.type, RDFS.Class))

    # props ---------------------------------------------------------------------------------------
    def value(self, model, key, v, owner_iri, journey):
        """RDF objects for one prop value."""
        if isinstance(v, list):
            items = [self.value(model, key, x, owner_iri, journey)[0] for x in v]
            head = BNode()
            Collection(self.g, head, items)
            return [head]
        if model is not None and holds_id(model, key) and isinstance(v, str) and ID.match(v):
            return [iri(v)]
        return [literal(v)]

    def props(self, subject, m: BaseModel, journey=None):
        if m is None:
            return
        for key in m.model_fields_set | set(m.model_extra or {}):
            v = getattr(m, key)
            if v is None:
                continue
            if key in LIST_ITEMS and journey is not None:
                continue    # written by journey_structure
            if key not in type(m).model_fields:
                self.warnings.append(f"{subject}: props key {key!r} is not listed; written as a literal")
            for o in self.value(type(m), key, v, subject, journey):
                self.g.add((subject, DVP[key], o))

    # journeys ------------------------------------------------------------------------------------
    def plan_stages(self, n):
        p = n.props
        if n.type != "Journey" or p is None or not p.stages:
            return
        j = iri(n.id)
        for i, s in enumerate(p.stages, 1):
            s_iri = URIRef(f"{j}#stage-{s.key}") if s.key else URIRef(f"{j}#stage-{i}")
            self.stage_iri[(n.id, i)] = s_iri
            if s.key:
                self.stage_by_key[(n.id, s.key)] = s_iri

    def journey_structure(self, n):
        p, j = n.props, iri(n.id)
        shape = self.shape_of.get(n.id)
        for i, s in enumerate(p.stages or [], 1):
            s_iri = self.stage_iri[(n.id, i)]
            self.g.add((j, DVP.stage, s_iri))
            self.g.add((s_iri, RDF.type, DV.Stage))
            self.g.add((s_iri, DVP.order, literal(i)))
            for key in s.model_fields_set:
                v = getattr(s, key)
                if key == "variants":
                    for vi, var in enumerate(v, 1):
                        v_iri = URIRef(f"{s_iri}-variant-{var.branch}")
                        self.g.add((s_iri, DVP.variant, v_iri))
                        self.g.add((v_iri, RDF.type, DV.Variant))
                        self.g.add((v_iri, DVP.order, literal(vi)))   # two variants for one branch show as two orders
                        self.g.add((v_iri, DVP.branch, URIRef(f"{j}#branch-{var.branch}")))
                        for r in var.roles:
                            self.g.add((v_iri, DVP.roles, iri(r)))
                elif key == "roles":
                    for r in v:
                        self.g.add((s_iri, DVP.roles, iri(r)))
                elif key == "of" and shape and (shape, v) in self.stage_by_key:
                    self.g.add((s_iri, DVP.of, self.stage_by_key[(shape, v)]))
                else:
                    self.g.add((s_iri, DVP[key], literal(v)))
        for bi, b in enumerate(p.branches or [], 1):
            b_iri = URIRef(f"{j}#branch-{b.key}")
            self.g.add((j, DVP.branch, b_iri))
            self.g.add((b_iri, RDF.type, DV.Branch))
            self.g.add((b_iri, DVP.order, literal(bi)))   # two branches with one key show as two orders
            for key in b.model_fields_set:
                v = getattr(b, key)
                for x in (v if key == "omits" else [v]):
                    self.g.add((b_iri, DVP[key], iri(x) if key == "omits" else literal(x)))
        for i, d in enumerate(p.deviations or [], 1):
            d_iri = URIRef(f"{j}#deviation-{i}")
            self.g.add((j, DVP.deviation, d_iri))
            self.g.add((d_iri, RDF.type, DV.Deviation))
            self.g.add((d_iri, DVP.order, literal(i)))
            for key in d.model_fields_set:
                v = getattr(d, key)
                if key == "stage" and shape and (shape, v) in self.stage_by_key:
                    self.g.add((d_iri, DVP.stage, self.stage_by_key[(shape, v)]))
                elif key == "capability":
                    self.g.add((d_iri, DVP.capability, iri(v)))
                else:
                    self.g.add((d_iri, DVP[key], literal(v)))

    # nodes and edges -----------------------------------------------------------------------------
    def node(self, n, prefix, index):
        s = iri(n.id)
        self.g.add((s, RDF.type, DV[n.type]))
        self.g.add((s, RDFS.label, Literal(n.label)))
        if n.description is not None:
            self.g.add((s, DV.description, Literal(n.description)))
        for src in n.sources or []:
            self.g.add((s, DV.source, iri(src) if ID.match(src) else Literal(src)))
        d = URIRef(f"{BASE}/{prefix}/graph#definition-{index}")
        self.g.add((d, RDF.type, DV.Definition))
        self.g.add((d, DV.defines, s))
        self.g.add((d, DV.inGraph, URIRef(f"{BASE}/{prefix}/graph")))
        self.g.add((d, DV.order, literal(index)))
        self.props(s, n.props, journey=n.id if n.type == "Journey" else None)
        if n.type == "Journey" and n.props is not None:
            self.journey_structure(n)

    def edge(self, e, prefix, shared):
        s, o = iri(e.from_), iri(e.to)
        self.g.add((s, DV[e.type], o))
        has = e.props is not None and bool(e.props.model_fields_set)
        if not has and (e.from_, e.type, e.to) not in shared:
            return
        if not has:
            self.extra_qualified += 1
        self.qualified += 1
        raw = json.dumps([e.from_, e.type, e.to, models_dump(e.props)], sort_keys=True)
        q = URIRef(f"{BASE}/{prefix}/edge/{hashlib.sha256(raw.encode()).hexdigest()[:20]}")
        self.g.add((q, RDF.type, DV.Edge))
        self.g.add((q, DV["from"], s))
        self.g.add((q, DV.edgeType, DV[e.type]))
        self.g.add((q, DV.to, o))
        if not has:
            return
        p = e.props
        for key in p.model_fields_set | set(p.model_extra or {}):
            v = getattr(p, key)
            if e.type == "uses" and key == "stage":
                self.g.add((q, DVP.stage, literal(v)))
                if (e.from_, v) in self.stage_iri:
                    self.g.add((q, DVP.atStage, self.stage_iri[(e.from_, v)]))
            elif e.type == "uses" and key == "branch":
                self.g.add((q, DVP.branch, URIRef(f"{iri(e.from_)}#branch-{v}")))
            else:
                if key not in type(p).model_fields:
                    self.warnings.append(f"edge {e.from_} -{e.type}-> {e.to}: props key {key!r} is not listed")
                for obj in self.value(type(p), key, v, q, None):
                    self.g.add((q, DVP[key], obj))

    def run(self, graphs):
        self.vocabulary()
        for prefix, g in graphs:
            for team_kind in sorted({(prefix, ID.match(n.id).group(2).split("/")[0]) for n in g.nodes}):
                p, kind = team_kind
                if "/" in ID.match(f"{p}:{kind}").group(2) or kind == "team":
                    continue
                self.g.bind(f"{p}-{kind}", f"{BASE}/{p}/{kind}/")
            for e in g.edges:
                if e.type == "is_a":
                    self.shape_of[e.from_] = e.to
        for _, g in graphs:
            for n in g.nodes:
                self.plan_stages(n)
        prop_triples = collections.Counter()
        no_prop = collections.Counter()
        for _, g in graphs:
            for e in g.edges:
                if e.props is not None and e.props.model_fields_set:
                    prop_triples[(e.from_, e.type, e.to)] += 1
                else:
                    no_prop[(e.from_, e.type, e.to)] += 1
        shared = {t for t in no_prop if t in prop_triples or no_prop[t] > 1}
        for prefix, g in graphs:
            for i, n in enumerate(g.nodes, 1):
                self.node(n, prefix, i)
            for e in g.edges:
                self.edge(e, prefix, shared)


def models_dump(m):
    return None if m is None else m.model_dump(by_alias=True, exclude_unset=True)


# reverse check -----------------------------------------------------------------------------------

def to_id(u) -> str:
    rest = str(u)[len(BASE) + 1:]
    prefix, _, path = rest.partition("/")
    return f"{prefix}:{path}"


def py(g, o):
    if isinstance(o, BNode):
        return [py(g, x) for x in Collection(g, o)]
    if isinstance(o, URIRef):
        return to_id(o)
    return o.toPython()


def rebuild_edges(g: Graph):
    """The edges as the RDF holds them: one per qualified node, plus one per plain triple that no
    qualified node stands for."""
    edges, covered = [], collections.Counter()
    for q in g.subjects(RDF.type, DV.Edge):
        s, t, o = g.value(q, DV["from"]), g.value(q, DV.edgeType), g.value(q, DV.to)
        typ = str(t)[len(str(DV)):]
        props = {}
        for p, v in g.predicate_objects(q):
            if not str(p).startswith(str(DVP)):
                continue
            key = str(p)[len(str(DVP)):]
            if key == "atStage":
                continue
            if typ == "uses" and key == "branch":
                props[key] = str(v).rsplit("#branch-", 1)[1]
            else:
                props[key] = py(g, v)
        e = {"from": to_id(s), "type": typ, "to": to_id(o)}
        if props:
            e["props"] = props
        edges.append(e)
        covered[(e["from"], typ, e["to"])] += 1
    for t in EDGE_TYPES:
        for s, o in g.subject_objects(DV[t]):
            if isinstance(s, URIRef) and str(s).startswith(BASE) and (to_id(s), t, to_id(o)) not in covered:
                edges.append({"from": to_id(s), "type": t, "to": to_id(o)})
    return edges


def key(e):
    return json.dumps(e, sort_keys=True)


def main() -> int:
    graphs, raw_edges = [], []
    for path in models.graph_paths():
        raw = yaml.safe_load(path.read_text())
        graphs.append((raw["prefix"], models.load(raw)))
        raw_edges += raw["edges"]
    ex = Exporter()
    ex.run(graphs)
    OUT.parent.mkdir(parents=True, exist_ok=True)
    ex.g.serialize(OUT, format="turtle")
    print(f"wrote {OUT.relative_to(ROOT)}: {len(ex.g)} triples")

    g = Graph().parse(OUT, format="turtle")
    n_nodes = sum(len(gr.nodes) for _, gr in graphs)
    typed = sum(1 for t in NODE_TYPES for _ in g.subjects(RDF.type, DV[t]))
    definitions = sum(1 for _ in g.subjects(RDF.type, DV.Definition))
    qualified = sum(1 for _ in g.subjects(RDF.type, DV.Edge))
    with_props = sum(1 for e in raw_edges if e.get("props"))
    distinct = len({(e["from"], e["type"], e["to"]) for e in raw_edges})
    plain = sum(1 for t in EDGE_TYPES for _ in g.subject_objects(DV[t]))
    rebuilt = rebuild_edges(g)
    a, b = collections.Counter(map(key, raw_edges)), collections.Counter(map(key, rebuilt))
    ok = [
        ("typed resources", typed, n_nodes),
        ("definition records", definitions, n_nodes),
        ("qualified edge nodes", qualified, with_props + ex.extra_qualified),
        ("plain edge triples", plain, distinct),
    ]
    fails = 0
    for name, got, want in ok:
        print(f"{name}: {got} (expected {want}) {'ok' if got == want else 'DIFFERENT'}")
        fails += got != want
    print(f"edges with props: {with_props}; qualified nodes for edges without props that share a triple: "
          f"{ex.extra_qualified}")
    print(f"edges in the YAML: {len(raw_edges)}; distinct source-type-target triples: {distinct} "
          f"({len(raw_edges) - distinct} edges share a triple with another edge and differ in their props)")
    missing, extra = a - b, b - a
    print(f"reverse check: {len(rebuilt)} edges rebuilt from the RDF; "
          + ("equal to the YAML edges, props included" if not missing and not extra else
             f"DIFFERENT: {sum(missing.values())} missing, {sum(extra.values())} extra"))
    for k in list(missing)[:5]:
        print("  missing:", k)
    for k in list(extra)[:5]:
        print("  extra:", k)
    for w in ex.warnings:
        print("warning:", w)
    print(f"{len(ex.warnings)} props key(s) not listed")
    return 1 if fails or missing or extra else 0


if __name__ == "__main__":
    sys.exit(main())
