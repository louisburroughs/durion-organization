#!/usr/bin/env python3
"""Run the SHACL shapes over the RDF export of the knowledge graphs (waves 6 and 8 of the
semantic-tooling migration).

The shapes are in ontologies/_schemas/shapes/: graph-shapes.ttl holds the new rules (S1 to S6, wave 6);
graph-checks.ttl holds the graph checks (A1 to D17), which replaced validate_graphs.py's Python checks in
wave 9 (12 December 2026): validate_graphs.py runs them as errors, and here they show as violations;
tool-checks.ttl holds the checks of validate_tools.py that test the graph (F1 to F22, group F) and
catalog-checks.ttl those of validate_catalog.py (E1 to E9, group E), which replaced the Python checks in
wave 9 on the same day: validate_tools.py and validate_catalog.py run them, and here they show as
violations (F17, a former Python warning, as a warning). For those, the tool designs' private facts
(scripts/tool_facts.py) and the catalogs' facts (scripts/catalog_facts.py) are added to the export in
memory; they are never written. The new rules (S1 to S6) started as warnings (Governance, 11 December
2026) and are violations since 13 December 2026 (The Board, for Governance): validate_graphs.py runs them.
contract-checks.ttl (G1 and G2, a contract's "Related capabilities" table against the graph's typed
edges) are warnings, run by validate_catalog.py over the catalogs' facts. The export is built in memory by
export_rdf.py, so nothing is written. Each finding is printed as `<severity>: <shape> <node id>:
<message>`; the script fails on a shape of severity Violation (groups A to F and S1 to S6).

Usage:
  python3 scripts/validate_shapes.py                       every finding, then a count per shape
  python3 scripts/validate_shapes.py --journey <id>        only findings on that journey and the
                                                           capabilities it uses (the first slice)
Needs PyYAML, Pydantic v2, rdflib and pySHACL.
"""
from __future__ import annotations

import collections, pathlib, sys

import yaml
from pyshacl import validate
from rdflib import RDF, Graph, Namespace

import export_rdf as ex
import models
import catalog_facts as cf
import tool_facts as tf

ROOT = pathlib.Path(__file__).resolve().parent.parent
SHAPES = sorted((ROOT / "ontologies" / "_schemas" / "shapes").glob("*.ttl"))
SH = Namespace("http://www.w3.org/ns/shacl#")


def export(paths=None, tools=False) -> Graph:
    """The RDF export, built in memory; with tools, the tool designs' private facts and the catalogs' facts are
    added to it (in memory only: neither is ever written)."""
    graphs, prefixes = [], {}
    for path in paths or models.graph_paths():
        raw = models.read_yaml(path)
        graphs.append((raw["prefix"], models.load(raw)))
        prefixes[pathlib.Path(path).parts[-3]] = raw["prefix"]
    e = ex.Exporter()
    e.run(graphs)
    if tools:
        for t in tf.build(prefixes):
            e.g.add(t)
        for t in cf.build(prefixes):
            e.g.add(t)
    return e.g


def findings(data: Graph, shapes: Graph):
    _, report, _ = validate(data, shacl_graph=shapes, inference="none", advanced=True,
                            allow_warnings=True, allow_infos=True)
    out = []
    for r in report.subjects(RDF.type, SH.ValidationResult):
        if (None, SH.detail, r) in report:
            continue    # the inner result of an sh:node: its outer result is the finding
        shape = report.value(r, SH.sourceShape)
        name = shapes.value(report.value(r, SH.sourceConstraint), SH.name) or shapes.value(shape, SH.name)
        if name is None:    # a property constraint: find the node shape that holds it
            for s in shapes.subjects(None, shape):
                name = shapes.value(s, SH.name) or name
        severity = str(report.value(r, SH.resultSeverity)).rsplit("#", 1)[-1]
        focus = tf.subject(data, report.value(r, SH.focusNode))
        message = str(report.value(r, SH.resultMessage) or "")
        out.append((str(name or "?"), severity, focus, message))
    return sorted(set(out))


def load_shapes() -> Graph:
    shapes = Graph()
    for path in SHAPES:
        shapes.parse(path, format="turtle")
    return shapes


def shape_order(name: str):
    return (name[0], int(name[1:]) if name[1:].isdigit() else 0)


def main() -> int:
    args = sys.argv[1:]
    journey = args[args.index("--journey") + 1] if "--journey" in args else None
    data = export(tools=True)
    shapes = load_shapes()
    found = findings(data, shapes)
    if journey:
        j = ex.iri(journey)
        scope = {journey} | {ex.to_id(o) for o in data.objects(j, ex.DV.uses)}
        found = [f for f in found if f[2] in scope]
        print(f"scope: {journey} and the {len(scope) - 1} capabilities it uses")
    for name, severity, focus, message in found:
        print(f"{severity.lower()}: {name} {focus}: {message}")
    count = collections.Counter(f[0] for f in found)
    names = sorted({str(n) for n in shapes.objects(None, SH.name)}, key=shape_order)
    print("findings per shape: " + ", ".join(f"{s} {count.get(s, 0)}" for s in names))
    violations = sum(1 for f in found if f[1] == "Violation")
    print(f"{len(found)} finding(s), {violations} violation(s)")
    return 1 if violations else 0


if __name__ == "__main__":
    import check_result
    check_result.install()   # a crash exits 2 (could not run), never 1 (findings)
    sys.exit(main())
