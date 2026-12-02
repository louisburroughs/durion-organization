#!/usr/bin/env python3
"""Validate every ontologies/*/knowledge-graph/*.yaml against the shared schema.

Checks the JSON Schema, that node ids use the file's prefix and are unique,
and that every edge points at a node defined in some graph.
Usage: python3 scripts/validate_graphs.py   (needs PyYAML; uses jsonschema if installed)
"""
import glob, json, pathlib, sys
import yaml

root = pathlib.Path(__file__).resolve().parent.parent / "ontologies"
schema = json.loads((root / "_schemas/knowledge-graph.schema.json").read_text())
try:
    import jsonschema
except ImportError:
    jsonschema = None
    print("note: jsonschema not installed; checking structure and references only")

errors, ids, graphs = [], {}, []
for path in sorted(glob.glob(str(root / "*/knowledge-graph/*.yaml"))):
    rel = pathlib.Path(path).relative_to(root.parent)
    data = yaml.safe_load(open(path)) or {}
    if jsonschema:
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

for msg in errors:
    print("error:", msg)
print(f"{len(graphs)} graph file(s), {len(ids)} node(s), {len(errors)} error(s)")
sys.exit(1 if errors else 0)
