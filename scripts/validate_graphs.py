#!/usr/bin/env python3
"""Validate every ontologies/*/knowledge-graph/*.yaml.

Two steps:
1. The format, in Python. Each file is loaded through the Pydantic models in scripts/models.py: a value of
   the wrong type or outside its listed values (an unknown deviation kind among them) is an error, and a
   props key no model names is a warning. Where the models reject a file, the JSON Schema adds its own
   messages.
2. The graph's meaning, as SHACL shapes (ontologies/_schemas/shapes/graph-checks.ttl, A1 to D17) over the
   RDF export, built in memory: node ids use their file's prefix and are unique, every edge points at a
   node defined in some graph, abstract journeys and their slots are well formed, every concrete journey
   matches its shape or lists the difference in props.deviations, and a journey's branches, branched
   uses edges and stage variants agree (see "Abstract and concrete journeys" and "Branches" in
   _schemas/README.md). These checks were Python until wave 9 of the semantic-tooling migration retired
   them (The Board, for Governance, 12 December 2026): a shape of severity Violation is an error, one of
   severity Warning a warning. With them run the new rules (graph-shapes.ttl, S1 to S6: a capability's
   subdomain, owner, mode and provider, a journey that uses it, its specification and contract, and the
   stages of uses edges), errors since 13 December 2026 (The Board, for Governance). The shapes run only
   when every file loads, because the export is built from the loaded models.

Each message is `error: <node or file>: <text>` or `warning: ...`; the script fails on any error.
Usage: python3 scripts/validate_graphs.py   (needs PyYAML, Pydantic v2, rdflib and pySHACL; uses jsonschema
if installed)
"""
import json, pathlib, sys

from pydantic import ValidationError
from rdflib import Graph

import export_rdf as ex
import models
import validate_shapes as vs
import check_result

check_result.install()   # a crash exits 2 (could not run), never 1 (findings)

ROOT = pathlib.Path(__file__).resolve().parent.parent
root = ROOT / "ontologies"
CHECKS = [root / "_schemas" / "shapes" / "graph-checks.ttl", root / "_schemas" / "shapes" / "graph-shapes.ttl"]
schema = json.loads((root / "_schemas/knowledge-graph.schema.json").read_text())
try:
    import jsonschema
except ImportError:
    jsonschema = None
    print("note: jsonschema not installed; the models' messages only")

errors, warnings, graphs, node_count = [], [], [], 0
for path in models.graph_paths():
    rel = pathlib.Path(path).relative_to(ROOT)
    data = models.read_yaml(path) or {}
    node_count += len(data.get("nodes") or [])
    try:
        model = models.load(data)
        warnings.extend(f"{rel}: {msg}" for msg in models.unlisted_keys(model))
        graphs.append((data.get("prefix"), model))
    except ValidationError as err:
        errors.extend(f"{rel}: {msg}" for msg in models.validation_messages(err))
        # The JSON Schema is generated from the same models (generate_schema.py --check), so a file the models
        # accept passes it too (The Board, 12 December 2026). It runs only when the models reject a file, to
        # add its own messages.
        if jsonschema:
            for e in jsonschema.Draft202012Validator(schema).iter_errors(data):
                errors.append(f"{rel}: {'/'.join(map(str, e.path))}: {e.message}")

if errors:
    print("note: a graph file does not load through the models, so the graph checks (shapes) did not run")
else:
    e = ex.Exporter()
    e.run(graphs)
    shapes = Graph()
    for path in CHECKS:
        shapes.parse(path, format="turtle")
    for name, severity, focus, message in vs.findings(e.g, shapes):
        (errors if severity == "Violation" else warnings).append(f"{focus}: {message}")

for msg in warnings:
    print("warning:", msg)
for msg in errors:
    print("error:", msg)
print(f"{len(models.graph_paths())} graph file(s), {node_count} node(s), "
      f"{len(warnings)} warning(s), {len(errors)} error(s)")
sys.exit(1 if errors else 0)
