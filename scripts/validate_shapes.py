#!/usr/bin/env python3
"""Run the SHACL shapes over the RDF export of the knowledge graphs (wave 6 of the semantic-tooling
migration).

The shapes are in ontologies/_schemas/shapes/graph-shapes.ttl: new rules only (S1 to S6), all warnings
for now (Governance, 11 December 2026). The export is built in memory by export_rdf.py, so nothing is
written. Each finding is printed as `warning: S<n> <node id>: <message>`; the script fails only on a
shape of severity Violation, and there is none yet.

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

ROOT = pathlib.Path(__file__).resolve().parent.parent
SHAPES = ROOT / "ontologies" / "_schemas" / "shapes" / "graph-shapes.ttl"
SH = Namespace("http://www.w3.org/ns/shacl#")


def export() -> Graph:
    graphs = []
    for path in models.graph_paths():
        raw = yaml.safe_load(path.read_text())
        graphs.append((raw["prefix"], models.load(raw)))
    e = ex.Exporter()
    e.run(graphs)
    return e.g


def findings(data: Graph, shapes: Graph):
    _, report, _ = validate(data, shacl_graph=shapes, inference="none", advanced=True, allow_warnings=True)
    out = []
    for r in report.subjects(RDF.type, SH.ValidationResult):
        shape = report.value(r, SH.sourceShape)
        name = shapes.value(shape, SH.name)
        if name is None:    # a property or SPARQL constraint: find the node shape that holds it
            for s in shapes.subjects(None, shape):
                name = shapes.value(s, SH.name) or name
        severity = str(report.value(r, SH.resultSeverity)).rsplit("#", 1)[-1]
        focus = ex.to_id(report.value(r, SH.focusNode))
        message = str(report.value(r, SH.resultMessage) or "")
        out.append((str(name or "?"), severity, focus, message))
    return sorted(set(out))


def main() -> int:
    args = sys.argv[1:]
    journey = args[args.index("--journey") + 1] if "--journey" in args else None
    data = export()
    shapes = Graph().parse(SHAPES, format="turtle")
    found = findings(data, shapes)
    if journey:
        j = ex.iri(journey)
        scope = {journey} | {ex.to_id(o) for o in data.objects(j, ex.DV.uses)}
        found = [f for f in found if f[2] in scope]
        print(f"scope: {journey} and the {len(scope) - 1} capabilities it uses")
    for name, severity, focus, message in found:
        print(f"{severity.lower()}: {name} {focus}: {message}")
    count = collections.Counter(f[0] for f in found)
    print("findings per shape: " + ", ".join(f"{s} {count.get(s, 0)}" for s in ("S1", "S2", "S3", "S4", "S5", "S6")))
    violations = sum(1 for f in found if f[1] == "Violation")
    print(f"{len(found)} finding(s), {violations} violation(s)")
    return 1 if violations else 0


if __name__ == "__main__":
    sys.exit(main())
