#!/usr/bin/env python3
"""The seeded faults for the graph checks (groups A to D, A1 to D17, in
ontologies/_schemas/shapes/graph-checks.ttl) and the new rules (S1 to S6, in graph-shapes.ttl).

The graph checks were Python in scripts/validate_graphs.py until wave 9 of the semantic-tooling migration
retired them (The Board, for Governance, 12 December 2026); validate_graphs.py now runs them as shapes. In
wave 8 each Python check and its shape caught every fault below with the same findings, five runs in a row
on main. The Python checks' findings for each fault, from their last run, are kept in
ontologies/_schemas/shapes/graph-checks.seeded.yaml. This script plants each fault in a copy of the
graphs and checks that the shapes still give exactly those findings, so a change to a shape that loses or
adds a finding shows at once.

The S1 to S6 faults are wave 6's (11 December 2026), when those shapes were warnings. They had no Python
version: their findings were recorded from the shapes themselves on 13 December 2026, when The Board made
S1 to S6 errors (Management domain map, Decisions from review), and reviewed by hand before commit.

A fault is a copy of the graphs with one deliberate error. A fault often sets off other checks too (a stage
out of order also leaves capabilities in the wrong stage); those findings must match as well.

Usage:
  python3 scripts/seeded_graph_checks.py                    every fault (a few minutes on four cores)
  python3 scripts/seeded_graph_checks.py --only B3,C7       only the faults for these checks
  python3 scripts/seeded_graph_checks.py --shard 2/4        every fourth fault, starting with the second
  python3 scripts/seeded_graph_checks.py --record           write the findings of faults with none recorded
                                                            (a new fault only; review them before committing)
Exit status 1 if a fault's findings differ from the recorded ones. Needs PyYAML, Pydantic v2, rdflib and
pySHACL.
"""
from __future__ import annotations

import collections, concurrent.futures, copy, pathlib, sys, tempfile

import yaml
from rdflib import Graph

import export_rdf as ex
import models
import validate_shapes as vs

ROOT = pathlib.Path(__file__).resolve().parent.parent
SHAPES_DIR = ROOT / "ontologies" / "_schemas" / "shapes"
CHECKS = [SHAPES_DIR / "graph-checks.ttl", SHAPES_DIR / "graph-shapes.ttl"]
EXPECTED = ROOT / "ontologies" / "_schemas" / "shapes" / "graph-checks.seeded.yaml"
LEVEL = {"Violation": "error", "Warning": "warning"}
HEADER = """\
# The findings the graph checks' Python versions gave for each seeded fault, in their last run (against main
# at 40d10f24, 12 December 2026, before wave 9 retired them), and, for the new rules S1 to S6, the shapes' own
# findings, recorded on 13 December 2026 when they became errors; a fault of A to D that also breaks one of
# the new rules (B2, C10) has that S finding too, added the same day. Keyed by the fault's check and description,
# as in scripts/seeded_graph_checks.py; each finding is [level, node, text]. The shapes in graph-checks.ttl
# and graph-shapes.ttl give these findings. scripts/seeded_graph_checks.py checks that they still do. Do not
# edit by hand: a new fault's findings are added with --record, and reviewed before they are committed.
"""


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


CAP = "pt:capability/responsibility-allocation"
ONE_USE = "pt:capability/support-demand-planning"   # used by one journey only, one that follows no shape


def edge_of(g, frm, typ, to=None):
    return next(e for d in g.values() for e in d["edges"]
                if e["from"] == frm and e["type"] == typ and (to is None or e["to"] == to))


def load_shapes():
    shapes = Graph()
    for path in CHECKS:
        shapes.parse(path, format="turtle")
    return shapes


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
    ("S1", "a capability with no subdomain",
     lambda g: drop_edge(g, edge_of(g, CAP, "part_of"))),
    ("S1", "a capability in two subdomains",
     lambda g: g["pt"]["edges"].append({"from": CAP, "type": "part_of", "to": "pt:subdomain/project-management"})),
    ("S2", "a capability with no owner",
     lambda g: drop_edge(g, edge_of(g, CAP, "owned_by"))),
    ("S2", "a capability owned by a role of another team",
     lambda g: edge_of(g, CAP, "owned_by").__setitem__("to", "mgmt:role/chief-executive-officer")),
    ("S3", "a capability with no provider",
     lambda g: node(g, CAP)["props"].pop("provider")),
    ("S4", "a capability no journey uses",
     lambda g: drop_edge(g, uses(g, "pt:journey/support-service-review", ONE_USE))),
    ("S5", "a capability with no specification",
     lambda g: drop_edge(g, edge_of(g, CAP, "documented_by", "pt:specification/responsibility-allocation"))),
    ("S5", "a capability with two capability contracts",
     lambda g: g["pt"]["edges"].append({"from": CAP, "type": "documented_by", "to": "pt:contract/member-exchange"})),
    ("S6", "a uses edge with no stage",
     lambda g: uses(g, "pt:journey/tmlu-agreement", CAP)["props"].pop("stage")),
    ("S6", "a uses edge at stage 99",
     lambda g: uses(g, "pt:journey/tmlu-agreement", CAP)["props"].__setitem__("stage", 99)),
]


def run_fault(i):
    """The shapes' findings for fault i: {(level, node, text): check}."""
    code, what, plant = FAULTS[i]
    shapes = load_shapes()
    data = {}
    for p in models.graph_paths():
        raw = models.read_yaml(p)
        data[raw["prefix"]] = raw
    plant(data)
    graphs = []
    with tempfile.TemporaryDirectory() as d:
        for prefix, raw in data.items():
            # Write and read back, so the shapes see exactly what a file would hold.
            path = pathlib.Path(d) / f"{prefix}.yaml"
            path.write_text(models.write_yaml(raw))
            graphs.append((prefix, models.load(models.read_yaml(path))))
    e = ex.Exporter()
    e.run(graphs)
    return {(LEVEL.get(sev, sev.lower()), focus, msg): name for name, sev, focus, msg in vs.findings(e.g, shapes)}


def key(i):
    return f"{FAULTS[i][0]} {FAULTS[i][1]}"


def main() -> int:
    args = sys.argv[1:]
    expected = yaml.safe_load(EXPECTED.read_text()) if EXPECTED.exists() else {}
    only = args[args.index("--only") + 1].split(",") if "--only" in args else None
    faults = [i for i, f in enumerate(FAULTS) if only is None or f[0] in only]
    shard = None
    if "--shard" in args:
        k, n = (int(x) for x in args[args.index("--shard") + 1].split("/"))
        if not 1 <= k <= n:
            print(f"--shard {k}/{n}: K must be between 1 and N")
            return 1
        shard = (k, n)
        faults = faults[k - 1::n]
    if "--record" in args:
        faults = [i for i in faults if key(i) not in expected]
    print(f"seeded faults: {len(faults)}" + (f" (shard {shard[0]}/{shard[1]})" if shard else ""))
    with concurrent.futures.ProcessPoolExecutor() as pool:
        results = list(pool.map(run_fault, faults))
    if "--record" in args:
        for i, found in zip(faults, results):
            expected[key(i)] = sorted([list(f) for f in found])
            print(f"  recorded {key(i)}: {len(found)} finding(s)")
        EXPECTED.write_text(HEADER + yaml.safe_dump(expected, sort_keys=False, allow_unicode=True, width=200))
        return 0
    fails = 0
    caught = collections.defaultdict(lambda: [0, 0])
    for i, found in zip(faults, results):
        code, what, _ = FAULTS[i]
        want = {tuple(f) for f in expected.get(key(i), [])}
        got = set(found)
        ok = bool(want) and got == want and code in found.values()
        caught[code][0] += 1
        caught[code][1] += ok
        codes = sorted(set(found.values()), key=vs.shape_order)
        print(f"  {code} {what}: {'ok' if ok else 'DIFFERENT'}; {len(got)} finding(s) ({', '.join(codes) or 'none'})")
        if not ok:
            if not want:
                print("    no findings recorded for this fault")
            if code not in found.values():
                print(f"    {code} did not catch it")
            for f in sorted(want - got):
                print(f"    recorded, not found: {f[0]}: {f[1]}: {f[2]}")
            for f in sorted(got - want):
                print(f"    found, not recorded ({found[f]}): {f[0]}: {f[1]}: {f[2]}")
            fails += 1
    names = sorted({str(n) for n in load_shapes().objects(None, vs.SH.name)}, key=vs.shape_order)
    print("\nper check (faults with the recorded findings / faults): "
          + ", ".join(f"{n} {caught[n][1]}/{caught[n][0]}" for n in names if n in caught))
    missing = [n for n in names if n not in caught]
    if missing and not shard and not only:
        print("checks with no seeded fault: " + ", ".join(missing))
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
