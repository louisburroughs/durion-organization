#!/usr/bin/env python3
"""Compare the graph checks of validate_graphs.py with the same checks written as SHACL shapes
(wave 8 of the semantic-tooling migration: the parallel run).

The shapes are in ontologies/_schemas/shapes/graph-checks.ttl (A1 to D17). Each shape's message is
the Python message without the node id in front, so a finding is matched by its level, its node and its
text. A Python error is a shape of severity Warning, a Python warning one of severity Info.

Two runs:
- on the real graphs: every Python message has a SHACL finding with the same node and text, and the
  other way round;
- on the seeded faults (--seeded): a copy of the graphs with one deliberate fault each, one or more per
  check. Each fault must be caught by its check in both, and the two must report the same findings
  (a fault often sets off other checks too: those must match as well).

A message the shapes cannot see (a file that does not load through the models, or one the JSON Schema
rejects) stays in Python ("What stays in Python" in the migration plan); it is listed, not counted as a
difference.

Usage:
  python3 scripts/compare_checks.py              the real graphs
  python3 scripts/compare_checks.py --seeded     the seeded faults too (about ten minutes on four cores)
  python3 scripts/compare_checks.py --seeded --only B3,C7    only the faults for these checks
  python3 scripts/compare_checks.py --seeded --shard 2/4     every fourth fault, starting with the second,
                                                             so N jobs share the faults; the real graphs
                                                             are compared in shard 1 only
Exit status 1 if any finding differs or a seeded fault is missed. Needs PyYAML, Pydantic v2, rdflib and
pySHACL.
"""
from __future__ import annotations

import collections, concurrent.futures, copy, pathlib, re, shutil, subprocess, sys, tempfile

import yaml
from pydantic import ValidationError
from pyshacl import validate
from rdflib import RDF, Graph

import export_rdf as ex
import models
import validate_shapes as vs

ROOT = pathlib.Path(__file__).resolve().parent.parent
CHECKS = ROOT / "ontologies" / "_schemas" / "shapes" / "graph-checks.ttl"
NODE = re.compile(r"^([a-z][a-z0-9-]*:[a-z0-9][a-z0-9/_-]*): (.*)$")
FILE = re.compile(r"^(ontologies/[^:]+\.yaml): (.*)$")
LEVEL = {"Warning": "error", "Info": "warning"}


# The Python side ---------------------------------------------------------------------------------------

def python_findings(root: pathlib.Path):
    """(level, node, text) for every message of validate_graphs.py run in `root`, and the messages
    about a file's format, which stay in Python."""
    out = subprocess.run([sys.executable, str(root / "scripts" / "validate_graphs.py")],
                         capture_output=True, text=True, cwd=root).stdout
    found, format_only = set(), []
    if "graph file(s)" not in out:
        format_only.append("validate_graphs.py stopped before its summary line (it failed on the data)")
    for line in out.splitlines():
        level, _, msg = line.partition(": ")
        if level not in ("error", "warning"):
            continue
        m = FILE.match(msg)
        if m:
            text = m.group(2)
            if text.startswith("node ") and "does not use prefix" in text:
                found.add((level, text.split()[1], text))
            elif text.startswith("duplicate node id "):
                found.add((level, text.split()[3], "duplicate node id"))
            elif text.startswith("edge "):
                found.add((level, text.split()[1], text))
            else:
                format_only.append(line)
            continue
        m = NODE.match(msg)
        if m:
            found.add((level, m.group(1), m.group(2)))
        else:
            format_only.append(line)
    return found, format_only


# The SHACL side ----------------------------------------------------------------------------------------

def shacl_findings(raws, shapes: Graph):
    """(level, node, text) and the check's code for every finding of the graph-checks shapes, given each
    graph file's data; None if a graph does not load through the models (then only Python can see it)."""
    graphs = []
    for raw in raws:
        try:
            graphs.append((raw["prefix"], models.load(raw)))
        except ValidationError:
            return None
    e = ex.Exporter()
    e.run(graphs)
    found = {}
    for name, severity, focus, message in vs.findings(e.g, shapes):
        found[(LEVEL.get(severity, severity.lower()), focus, message)] = name
    return found


def code_of(finding, shacl):
    return shacl.get(finding, "?")


def compare(py, sh):
    """Matched, Python only and SHACL only."""
    shs = set(sh)
    return py & shs, py - shs, shs - py


# Seeded faults -----------------------------------------------------------------------------------------
# Each fault changes a copy of the graphs, keyed by prefix, and names the checks it must set off.

SHAPE = "mgmt:journey/common-member-hiring"
PT = "pt:journey/member-hiring"
BR = "pt:journey/product-purchase-to-payment"
DEV = {"reason": "Seeded fault.", "decision": "Seeded fault."}


def node(g, nid):
    return next(n for d in g.values() for n in d["nodes"] if n["id"] == nid)


def stages(g, nid):
    return node(g, nid)["props"]["stages"]


def uses(g, nid, to, stage=None):
    return next(e for d in g.values() for e in d["edges"]
                if e["from"] == nid and e["type"] == "uses" and e["to"] == to
                and (stage is None or (e.get("props") or {}).get("stage") == stage))


def drop_edge(g, e):
    for d in g.values():
        if e in d["edges"]:
            d["edges"].remove(e)


def first(g, prefix, typ):
    return next(n["id"] for n in g[prefix]["nodes"] if n["type"] == typ)


def branched(g):
    return next(e for e in g["pt"]["edges"] if e["from"] == BR and (e.get("props") or {}).get("branch"))


def variant(g):
    return stages(g, BR)[3]["variants"][0]


FAULTS = [
    ("A1", "a node whose id uses another file's prefix",
     lambda g: g["pt"]["nodes"].append({"id": "mgmt:concept/seeded-fault", "type": "Concept", "label": "Seeded"})),
    ("A2", "a node defined twice",
     lambda g: g["pt"]["nodes"].append(copy.deepcopy(node(g, "pt:capability/responsibility-allocation")))),
    ("A3", "an edge to a node no graph defines",
     lambda g: g["pt"]["edges"].append({"from": "pt:capability/responsibility-allocation", "type": "relates_to", "to": "pt:concept/seeded-missing"})),
    ("A3", "an edge from a node no graph defines",
     lambda g: g["pt"]["edges"].append({"from": "pt:concept/seeded-missing", "type": "relates_to", "to": "pt:capability/responsibility-allocation"})),
    ("B1", "a slot part_of a subdomain",
     lambda g: g["mgmt"]["edges"].append({"from": "mgmt:capability/common-need-identification", "type": "part_of", "to": first(g, "mgmt", "Subdomain")})),
    ("B1", "a slot with an owner",
     lambda g: g["mgmt"]["edges"].append({"from": "mgmt:capability/common-need-identification", "type": "owned_by", "to": first(g, "mgmt", "Actor")})),
    ("B2", "a slot no capability fills",
     lambda g: g["mgmt"]["nodes"].append({"id": "mgmt:capability/common-seeded-slot", "type": "Capability", "label": "Seeded slot", "props": {"abstract": True}})),
    ("B3", "a stage of an abstract journey with no key",
     lambda g: g["mgmt"]["nodes"].append({"id": "mgmt:journey/common-seeded", "type": "Journey", "label": "Seeded",
                                           "props": {"abstract": True, "stages": [{"name": "A", "key": "a"}, {"name": "B"}]}})),
    ("B3", "two stages of the shape with one key",
     lambda g: stages(g, SHAPE)[7].__setitem__("key", "employment")),
    ("B4", "a stage of the shape with a role",
     lambda g: stages(g, SHAPE)[0].__setitem__("roles", [first(g, "mgmt", "Actor")])),
    ("B5", "a shape with a home domain",
     lambda g: g["mgmt"]["edges"].append({"from": SHAPE, "type": "relates_to", "to": first(g, "mgmt", "Domain"), "props": {"home": True}})),
    ("B6", "a shape that is_a another journey",
     lambda g: g["mgmt"]["edges"].append({"from": SHAPE, "type": "is_a", "to": BR})),
    ("C1", "a stage `of` key in a journey that follows no shape",
     lambda g: stages(g, BR)[0].__setitem__("of", "need")),
    ("C2", "a journey that is_a two journeys",
     lambda g: g["pt"]["edges"].append({"from": PT, "type": "is_a", "to": BR})),
    ("C2", "a journey that is_a a journey that is not abstract",
     lambda g: next(e for e in g["pt"]["edges"] if e["from"] == PT and e["type"] == "is_a").__setitem__("to", BR)),
    ("C3", "a deviation with an empty reason",
     lambda g: node(g, PT)["props"]["deviations"][0].__setitem__("reason", "")),
    ("C4", "a deviation with an empty decision",
     lambda g: node(g, PT)["props"]["deviations"][0].__setitem__("decision", "")),
    ("C5", "a stage of the shape that appears twice",
     lambda g: stages(g, PT)[1].__setitem__("of", "need")),
    ("C6", "a stage of the shape that is missing",
     lambda g: (stages(g, PT)[7].__setitem__("of", "employment"),
                node(g, PT)["props"]["deviations"].append({"kind": "move-stage", "stage": "employment", **DEV}))),
    ("C7", "two stages in the wrong order",
     lambda g: (stages(g, PT)[6].__setitem__("of", "close"), stages(g, PT)[7].__setitem__("of", "employment"))),
    ("C8", "a stage with no `of` and no add-stage deviation",
     lambda g: stages(g, PT)[7].pop("of")),
    ("C9", "a stage whose `of` is not a stage of the shape",
     lambda g: stages(g, PT)[7].__setitem__("of", "seeded")),
    ("C10", "a slot nothing of the team fills",
     lambda g: drop_edge(g, uses(g, PT, "pt:capability/membership-need-identification"))),
    ("C11", "a slot-unfilled deviation for a slot that is filled",
     lambda g: node(g, PT)["props"]["deviations"].append({"kind": "slot-unfilled", "stage": "need", "capability": "mgmt:capability/common-need-identification", **DEV})),
    ("C12", "a capability of the shape left out",
     lambda g: drop_edge(g, uses(g, PT, "mgmt:capability/hiring-procedures"))),
    ("C13", "a capability added with no deviation",
     lambda g: g["pt"]["edges"].append({"from": PT, "type": "uses", "to": "pt:capability/budget-tracking-and-variance", "props": {"stage": 1}})),
    ("C14", "an add-capability deviation for a capability not used",
     lambda g: node(g, PT)["props"]["deviations"].append({"kind": "add-capability", "stage": "need", "capability": "pt:capability/budget-tracking-and-variance", **DEV})),
    ("C14", "a deviation recorded twice",
     lambda g: node(g, PT)["props"]["deviations"].append(copy.deepcopy(node(g, PT)["props"]["deviations"][0]))),
    ("C14", "an omit-stage deviation for a stage that is present",
     lambda g: node(g, PT)["props"]["deviations"].append({"kind": "omit-stage", "stage": "need", **DEV})),
    ("C14", "an add-stage deviation for a stage that is not added",
     lambda g: node(g, PT)["props"]["deviations"].append({"kind": "add-stage", "stage": "need", "name": "Seeded", **DEV})),
    ("D1", "a branch key that is not a slug",
     lambda g: node(g, BR)["props"]["branches"][0].__setitem__("key", "Above Limit")),
    ("D1", "two branches with one key",
     lambda g: node(g, BR)["props"]["branches"].append(copy.deepcopy(node(g, BR)["props"]["branches"][0]))),
    ("D2", "a branch with an empty `when`",
     lambda g: node(g, BR)["props"]["branches"][0].__setitem__("when", "")),
    ("D3", "a branch whose stages do not fit",
     lambda g: node(g, BR)["props"]["branches"][0].__setitem__("from_stage", 9)),
    ("D4", "a branch that rejoins before its end",
     lambda g: node(g, BR)["props"]["branches"][0].__setitem__("rejoins", 2)),
    ("D5", "a branch with an empty decision",
     lambda g: node(g, BR)["props"]["branches"][0].__setitem__("decision", "")),
    ("D6", "a branched edge in a journey with no branches",
     lambda g: g["pt"]["edges"].append({"from": PT, "type": "uses", "to": "bss:capability/application-intake", "props": {"stage": 4, "branch": "seeded", "adds": True}})),
    ("D7", "a branched edge naming an undeclared branch",
     lambda g: g["pt"]["edges"].append({"from": BR, "type": "uses", "to": "pt:capability/product-purchasing", "props": {"stage": 4, "branch": "seeded", "adds": True}})),
    ("D8", "a branched edge outside its branch's stages",
     lambda g: branched(g)["props"].__setitem__("stage", 2)),
    ("D9", "a branched edge with neither `replaces` nor `adds`",
     lambda g: branched(g)["props"].pop("adds")),
    ("D9", "a branched edge with both `replaces` and `adds`",
     lambda g: branched(g)["props"].__setitem__("replaces", "pt:capability/product-purchasing")),
    ("D10", "a branched edge replacing what is not used at its stage",
     lambda g: (branched(g)["props"].pop("adds"), branched(g)["props"].__setitem__("replaces", "pt:capability/budget-tracking-and-variance"))),
    ("D11", "a branch omitting what is not used in its stages",
     lambda g: node(g, BR)["props"]["branches"][0].__setitem__("omits", ["mgmt:capability/team-spend-reporting"])),
    ("D12", "a variant for an undeclared branch",
     lambda g: stages(g, BR)[3]["variants"].append({"branch": "seeded", "roles": ["mgmt:role/chief-executive-officer"]})),
    ("D13", "two variants for one branch",
     lambda g: stages(g, BR)[3]["variants"].append(copy.deepcopy(variant(g)))),
    ("D14", "a variant outside its branch's stages",
     lambda g: stages(g, BR)[2].__setitem__("variants", [copy.deepcopy(variant(g))])),
    ("D15", "a variant role that is not an Actor",
     lambda g: variant(g)["roles"].append("pt:capability/product-purchasing")),
    ("D16", "a variant that changes nothing",
     lambda g: variant(g).__setitem__("roles", list(stages(g, BR)[3]["roles"]))),
    ("D17", "a branch nothing uses",
     lambda g: node(g, BR)["props"]["branches"].append({"key": "seeded-branch", "when": "seeded", "from_stage": 1, "rejoins": False, "decision": "Seeded fault."})),
]


def copy_tree(tmp: pathlib.Path):
    shutil.copytree(ROOT / "scripts", tmp / "scripts", ignore=shutil.ignore_patterns("__pycache__"))
    shutil.copytree(ROOT / "ontologies" / "_schemas", tmp / "ontologies" / "_schemas")
    for path in models.graph_paths():
        rel = path.relative_to(ROOT)
        (tmp / rel).parent.mkdir(parents=True, exist_ok=True)
        shutil.copy(path, tmp / rel)


def run_fault(i):
    code, what, plant = FAULTS[i]
    shapes = Graph().parse(CHECKS, format="turtle")
    with tempfile.TemporaryDirectory() as d:
        tmp = pathlib.Path(d)
        copy_tree(tmp)
        paths = sorted(tmp.glob("ontologies/*/knowledge-graph/*.yaml"))
        g = {}
        for p in paths:
            raw = models.read_yaml(p)
            g[raw["prefix"]] = (p, raw)
        data = {k: v[1] for k, v in g.items()}
        plant(data)
        for k, (p, _) in g.items():
            # Read back what was written, so SHACL sees exactly the file that Python checks.
            p.write_text(models.write_yaml(data[k]))
        py, format_only = python_findings(tmp)
        sh = shacl_findings([models.read_yaml(p) for p in paths], shapes)
    return code, what, py, format_only, sh


def report_differences(py_only, sh_only, sh):
    for f in sorted(py_only):
        print(f"    Python only: {f[0]}: {f[1]}: {f[2]}")
    for f in sorted(sh_only):
        print(f"    SHACL only ({sh[f]}): {f[0]}: {f[1]}: {f[2]}")


def main() -> int:
    shapes = Graph().parse(CHECKS, format="turtle")
    names = sorted({str(n) for n in shapes.objects(None, vs.SH.name)}, key=vs.shape_order)
    fails = 0
    shard = None
    if "--shard" in sys.argv:
        k, n = (int(x) for x in sys.argv[sys.argv.index("--shard") + 1].split("/"))
        if not 1 <= k <= n:
            print(f"--shard {k}/{n}: K must be between 1 and N")
            return 1
        shard = (k, n)

    if shard and shard[0] != 1:
        print(f"shard {shard[0]}/{shard[1]}: the real graphs are compared in shard 1")
        return run_seeded(shapes, names, shard)
    py, format_only = python_findings(ROOT)
    sh = shacl_findings([models.read_yaml(p) for p in models.graph_paths()], shapes)
    if sh is None:
        print("real graphs: a graph does not load through the models; nothing to compare")
        return 1
    same, py_only, sh_only = compare(py, sh)
    print(f"real graphs: {len(py)} Python finding(s), {len(sh)} SHACL finding(s), {len(same)} the same, "
          f"{len(py_only)} Python only, {len(sh_only)} SHACL only; {len(format_only)} message(s) about a file's format")
    report_differences(py_only, sh_only, sh)
    fails += bool(py_only or sh_only)

    if "--seeded" not in sys.argv[1:]:
        return 1 if fails else 0
    return 1 if run_seeded(shapes, names, shard) or fails else 0


def run_seeded(shapes, names, shard) -> int:
    fails = 0
    only = sys.argv[sys.argv.index("--only") + 1].split(",") if "--only" in sys.argv else None
    faults = [i for i, f in enumerate(FAULTS) if only is None or f[0] in only]
    if shard:
        faults = faults[shard[0] - 1::shard[1]]
    print(f"\nseeded faults: {len(faults)}" + (f" (shard {shard[0]}/{shard[1]})" if shard else ""))
    caught = collections.defaultdict(lambda: [0, 0])
    with concurrent.futures.ProcessPoolExecutor() as pool:
        results = list(pool.map(run_fault, faults))
    for code, what, py, format_only, sh in results:
        if sh is None:
            print(f"  {code} {what}: the graph does not load through the models (stays in Python)")
            fails += 1
            continue
        same, py_only, sh_only = compare(py, sh)
        py_has = any(sh.get(f) == code for f in same)
        sh_has = any(v == code for v in sh.values())
        ok = py_has and sh_has and not py_only and not sh_only
        caught[code][0] += 1
        caught[code][1] += ok
        codes = sorted({sh[f] for f in same}, key=vs.shape_order)
        print(f"  {code} {what}: {'ok' if ok else 'DIFFERENT'}; {len(same)} finding(s) the same "
              f"({', '.join(codes) or 'none'})" + (f"; {len(format_only)} about the format" if format_only else ""))
        if not ok:
            for line in format_only:
                print(f"    {line}")
            if not py_has:
                print(f"    {code} found by Python: no")
            if not sh_has:
                print(f"    {code} found by SHACL: no")
            report_differences(py_only, sh_only, sh)
            fails += 1
    missing = [n for n in names if n not in caught]
    print("\nper check (faults caught by both with the same findings / faults): "
          + ", ".join(f"{n} {caught[n][1]}/{caught[n][0]}" for n in names if n in caught))
    if missing and not shard:
        print("checks with no seeded fault: " + ", ".join(missing))
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
