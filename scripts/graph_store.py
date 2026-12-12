#!/usr/bin/env python3
"""Load the RDF export into an Oxigraph store and check that nothing was lost (the graph tool, the
semantic-tooling migration's side step).

The graph tool is for looking at the graph and trying out SPARQL queries; no check depends on it (The Board,
12 December 2026: Oxigraph, loaded from the RDF export, locally or in CI). The store is a copy: nothing in it
goes back to graph.yaml. It loads only the published export, `build/rdf/knowledge-graph.ttl`; the private
facts of the tool designs and the catalogs (tool_facts.py, catalog_facts.py) are never loaded.

The script writes the export (as export_rdf.py does), loads it into a store in `build/oxigraph/` (not
committed; replaced on each run), and compares the store's counts with the export's: every triple, then the
resources of each node type, the definition records, the qualified edge nodes and the plain triples of each
edge type, each counted in the store with SPARQL and in the export with rdflib. It fails if any count differs.

Usage:
  python3 scripts/graph_store.py             build the store in build/oxigraph/ and compare the counts
  python3 scripts/graph_store.py --memory    the same with an in-memory store (CI); nothing is written but
                                             the export
To browse the store, with the Oxigraph command-line tool (`oxigraph-cli`; not needed for this script, and its
version should be a 0.5 release, as pyoxigraph's is):
  oxigraph serve-read-only --location build/oxigraph     then open http://localhost:7878 (a SPARQL query page)
Needs PyYAML, Pydantic v2, rdflib and pyoxigraph.
"""
from __future__ import annotations

import pathlib, shutil, sys

import pyoxigraph as ox
from rdflib import RDF

import export_rdf as ex
import models

ROOT = pathlib.Path(__file__).resolve().parent.parent
STORE = ROOT / "build" / "oxigraph"


def store_count(store: ox.Store, where: str) -> int:
    rows = list(store.query(f"SELECT (COUNT(*) AS ?n) WHERE {{ {where} }}"))
    return int(rows[0]["n"].value)


def main() -> int:
    graphs = []
    for path in models.graph_paths():
        raw = models.read_yaml(path)
        graphs.append((raw["prefix"], models.load(raw)))
    e = ex.Exporter()
    e.run(graphs)
    ex.OUT.parent.mkdir(parents=True, exist_ok=True)
    e.g.serialize(ex.OUT, format="turtle")
    g = e.g
    print(f"wrote {ex.OUT.relative_to(ROOT)}: {len(g)} triples")

    if "--memory" in sys.argv[1:]:
        store = ox.Store()
    else:
        shutil.rmtree(STORE, ignore_errors=True)
        STORE.parent.mkdir(parents=True, exist_ok=True)
        store = ox.Store(str(STORE))
    store.bulk_load(path=str(ex.OUT), format=ox.RdfFormat.TURTLE)
    where = "the store in memory" if "--memory" in sys.argv[1:] else STORE.relative_to(ROOT)
    print(f"loaded {ex.OUT.relative_to(ROOT)} into {where}")

    dv = str(ex.DV)
    checks = [("triples", len(store), len(g))]
    for t in ex.NODE_TYPES:
        checks.append((f"{t} resources", store_count(store, f"?s a <{dv}{t}>"),
                       sum(1 for _ in g.subjects(RDF.type, ex.DV[t]))))
    checks.append(("definition records", store_count(store, f"?s a <{dv}Definition>"),
                   sum(1 for _ in g.subjects(RDF.type, ex.DV.Definition))))
    checks.append(("qualified edge nodes", store_count(store, f"?s a <{dv}Edge>"),
                   sum(1 for _ in g.subjects(RDF.type, ex.DV.Edge))))
    for t in ex.EDGE_TYPES:
        checks.append((f"{t} triples", store_count(store, f"?s <{dv}{t}> ?o"),
                       sum(1 for _ in g.subject_objects(ex.DV[t]))))
    fails = 0
    for name, got, want in checks:
        if got != want:
            print(f"{name}: {got} in the store, {want} in the export: DIFFERENT")
            fails += 1
    print(f"{len(checks)} counts compared, {fails} different")
    if not fails:
        nodes = sum(len(gr.nodes) for _, gr in graphs)
        print(f"the store holds the export: {len(store)} triples, {nodes} nodes")
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
