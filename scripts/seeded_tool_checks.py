#!/usr/bin/env python3
"""The seeded faults for the checks of validate_tools.py that test the graph (group F, F1 to F22, in
ontologies/_schemas/shapes/tool-checks.ttl).

Those checks were Python in validate_tools.py until wave 9 of the semantic-tooling migration retired them (The
Board, for Governance, 12 December 2026); validate_tools.py now runs them as shapes, over the RDF export of the
graphs and the tool designs' private facts (scripts/tool_facts.py), built in memory and never written. In wave 8 each Python check and its shape
caught every fault below with the same findings. The Python checks' findings for each fault, from their
last run (12 December 2026, on the branch that retired them), are kept in
ontologies/_schemas/shapes/tool-checks.seeded.yaml. This script plants each fault in a copy of the tool designs and graphs
and checks that the shapes still give exactly those findings, so a change to a shape, to the facts or
to the export that loses or adds a finding shows at once.

Usage:
  python3 scripts/seeded_tool_checks.py                    every fault
  python3 scripts/seeded_tool_checks.py --only F1,F4     only the faults for these checks
  python3 scripts/seeded_tool_checks.py --shard 2/4        every fourth fault, starting with the second
  python3 scripts/seeded_tool_checks.py --record           write the findings of faults with none recorded
                                                                  (a new fault only; review them before committing)
Exit status 1 if a fault's findings differ from the recorded ones. Needs PyYAML, Pydantic v2, rdflib and
pySHACL.
"""
from __future__ import annotations

import collections, concurrent.futures, pathlib, shutil, sys, tempfile

import yaml
from pyshacl import validate
from rdflib import RDF, Graph

import export_rdf as ex
import models
import tool_facts as tf
import validate_shapes as vs

ROOT = pathlib.Path(__file__).resolve().parent.parent
CHECKS = ROOT / "ontologies" / "_schemas" / "shapes" / "tool-checks.ttl"
EXPECTED = ROOT / "ontologies" / "_schemas" / "shapes" / "tool-checks.seeded.yaml"
LEVEL = {"Violation": "error", "Warning": "warning"}
HEADER = """\
# The findings the F1 to F22 checks' Python versions in validate_tools.py gave for each seeded fault, in their last
# run (12 December 2026, before wave 9 retired them). Keyed by the fault's check and description, as in
# scripts/seeded_tool_checks.py; each finding is [level, subject, text]. The shapes in tool-checks.ttl gave the same
# findings for every fault. scripts/seeded_tool_checks.py checks that they still do. Do not edit by hand: a new
# fault's findings are added with --record, and reviewed before they are committed.
"""


def prefixes(root: pathlib.Path) -> dict[str, str]:
    return {p.parts[-3]: models.read_yaml(p)["prefix"]
            for p in sorted(root.glob("ontologies/*/knowledge-graph/graph.yaml"))}


def shacl_findings(root: pathlib.Path, shapes: Graph):
    """{(level, subject, text): check code} for every finding of the tool-check shapes over `root`."""
    paths = sorted(root.glob("ontologies/*/knowledge-graph/graph.yaml"))
    raws = [models.read_yaml(p) for p in paths]
    e = ex.Exporter()
    e.run([(r["prefix"], models.load(r)) for r in raws])
    data = e.g
    tools = tf.build({p.parts[-3]: r["prefix"] for p, r in zip(paths, raws)}, root / "ontologies")
    for t in tools:
        data.add(t)
    _, report, _ = validate(data, shacl_graph=shapes, inference="none", advanced=True,
                            allow_warnings=True, allow_infos=True)
    found = {}
    for r in report.subjects(RDF.type, vs.SH.ValidationResult):
        focus = report.value(r, vs.SH.focusNode)
        name = shapes.value(report.value(r, vs.SH.sourceConstraint), vs.SH.name) \
            or shapes.value(report.value(r, vs.SH.sourceShape), vs.SH.name)
        level = LEVEL.get(str(report.value(r, vs.SH.resultSeverity)).rsplit("#", 1)[-1], "?")
        found[(level, tf.subject(tools, focus), str(report.value(r, vs.SH.resultMessage)))] = str(name)
    return found


# Seeded faults -----------------------------------------------------------------------------------------
# Each fault changes a copy of the tool designs (or the assembled files) and names the check it must set
# off. A Tree hands out the files' data by path, so a fault can look for what it needs to change.

class Tree:
    def __init__(self, root: pathlib.Path):
        self.root, self.data, self.dirty = root, {}, set()
        self.graph_nodes = {}
        for g in sorted(root.glob("ontologies/*/knowledge-graph/graph.yaml")):
            for n in models.read_yaml(g)["nodes"]:
                self.graph_nodes[n["id"]] = n

    def get(self, rel: str):
        if rel not in self.data:
            self.data[rel] = models.read_yaml(self.root / rel)
        self.dirty.add(rel)
        return self.data[rel]

    def designs(self):
        return sorted(str(p.relative_to(self.root)) for p in self.root.glob("ontologies/*/tools/operations/*.yaml"))

    def find(self, test):
        """The first (design, operation) for which test(design, operation) holds; the design is marked changed."""
        for rel in self.designs():
            d = models.read_yaml(self.root / rel)
            for i, op in enumerate(d.get("operations") or []):
                if test(d, op):
                    d = self.get(rel)
                    return d, d["operations"][i]
        raise LookupError("no operation fits the fault")

    def find_event(self, test=lambda d, ev: True):
        for rel in self.designs():
            d = models.read_yaml(self.root / rel)
            for i, ev in enumerate(d.get("events") or []):
                if test(d, ev):
                    d = self.get(rel)
                    return d, d["events"][i]
        raise LookupError("no event fits the fault")

    def write(self):
        for rel in self.dirty:
            (self.root / rel).write_text(models.write_yaml(self.data[rel]))


def mode_of(d, op):
    return op.get("mode") or d["mode"]


def command(mode):
    return lambda d, op: op["kind"] == "command" and mode_of(d, op) == mode


AC = "ontologies/business-support/tools/access-capabilities.yaml"
PERMS = "ontologies/business-support/tools/permissions.yaml"
MISSING = "bss:concept/seeded-missing"


def first_design(t):
    return t.get(t.designs()[0])


def drop_permission_everywhere(t, rel, key):
    perm = t.get(PERMS)["permissions"][0]["id"]
    for b in t.get(AC)["access_capabilities"]:
        b["permissions"] = [p for p in b["permissions"] if p != perm]
    if key == "list":
        t.get(PERMS)["permissions"].pop(0)


def other_mode(t, d):
    secondary = set(t.graph_nodes[d["capability"]].get("props", {}).get("mode_secondary") or [])
    return next(m for m in ("deterministic", "human-only", "ai-assisted", "ai-autonomous", "ai-led-human-approved")
                if m != d["mode"] and m not in secondary)


def emitted_elsewhere(t):
    d, ev = t.find_event(lambda d, ev: ev["direction"] == "emits")
    return d, ev


FAULTS = [
    ("F1", "a design whose capability no graph defines",
     lambda t: first_design(t).__setitem__("capability", MISSING.replace("concept", "capability"))),
    ("F1", "a design whose capability is another capability",
     lambda t: (lambda d: d.__setitem__("capability", next(
         c for c in t.graph_nodes if c.startswith(d["capability"].split(":")[0] + ":capability/") and c != d["capability"])))(first_design(t))),
    ("F2", "a design whose mode differs from the graph",
     lambda t: (lambda d: d.__setitem__("mode", other_mode(t, d)))(first_design(t))),
    ("F3", "a design whose provider differs from the graph",
     lambda t: (lambda d: d.__setitem__("provider", "third-party" if d["provider"] == "in-house" else "in-house"))(first_design(t))),
    ("F4", "an input from a node no graph defines",
     lambda t: t.find(lambda d, op: op.get("inputs"))[1]["inputs"][0].__setitem__("from", MISSING)),
    ("F4", "an input from something that is neither an id, open nor an external party",
     lambda t: t.find(lambda d, op: op.get("inputs"))[1]["inputs"][0].__setitem__("from", "somewhere")),
    ("F5", "an output to a node no graph defines",
     lambda t: t.find(lambda d, op: op.get("outputs"))[1]["outputs"][0].__setitem__("to", MISSING)),
    ("F6", "a calling role that is a capability",
     lambda t: (lambda d, op: op["callers"]["roles"].append(d["capability"]))(*t.find(lambda d, op: True))),
    ("F7", "an operation with no calling role",
     lambda t: t.find(lambda d, op: True)[1]["callers"].__setitem__("roles", [])),
    ("F8", "an approver role that is not a role",
     lambda t: t.find(lambda d, op: (op.get("approval") or {}).get("approver_role"))[1]["approval"].__setitem__("approver_role", MISSING)),
    ("F8", "an approval with no approver at all",
     lambda t: t.find(lambda d, op: (op.get("approval") or {}).get("approver_role"))[1]["approval"].pop("approver_role")),
    ("F9", "an operation mode that is neither the capability's nor a secondary one",
     lambda t: (lambda d, op: op.__setitem__("mode", other_mode(t, d)))(*t.find(lambda d, op: op["kind"] == "query"))),
    ("F10", "a query with an approval",
     lambda t: t.find(lambda d, op: op["kind"] == "query" and mode_of(d, op) == "deterministic")[1].__setitem__(
         "approval", {"required": True, "moment": "before_effect", "approver_role": "mgmt:role/chief-executive-officer",
                      "what_is_approved": "Seeded fault."})),
    ("F11", "an AI-led, human-approved command approved after effect",
     lambda t: t.find(command("ai-led-human-approved"))[1]["approval"].__setitem__("moment", "after_effect")),
    ("F12", "an AI-autonomous command with a person present",
     lambda t: t.find(command("ai-autonomous"))[1]["callers"].__setitem__("ai_agent", "with_person")),
    ("F13", "an AI-assisted command run unattended",
     lambda t: t.find(command("ai-assisted"))[1]["callers"].__setitem__("ai_agent", "unattended")),
    ("F14", "a human-only operation an AI agent may call",
     lambda t: t.find(lambda d, op: mode_of(d, op) == "human-only")[1]["callers"].__setitem__("ai_agent", "with_person")),
    ("F15", "an event counterpart no graph defines",
     lambda t: t.find_event()[1].__setitem__("counterpart", MISSING)),
    ("F16", "an event operation of another design",
     lambda t: t.find_event(lambda d, ev: ev.get("operation"))[1].__setitem__("operation", "bss:operation/seeded-other/record-seeded")),
    ("F16", "an emitted event whose operation the design does not list",
     lambda t: (lambda d, ev: ev.__setitem__("operation", ev["operation"].rsplit("/", 1)[0] + "/record-seeded-missing"))(
         *t.find_event(lambda d, ev: ev["direction"] == "emits" and ev.get("operation")))),
    ("F17", "an emitted event nobody consumes",
     lambda t: (lambda d, ev: d["events"].append({**ev, "id": ev["id"].rsplit("/", 1)[0] + "/seeded-fact"}))(*emitted_elsewhere(t))),
    ("F18", "an access capability granting a permission permissions.yaml does not list",
     lambda t: t.get(AC)["access_capabilities"][0]["permissions"].append("bss:permission/seeded/missing")),
    ("F19", "an access capability no role holds",
     lambda t: t.get(AC)["access_capabilities"][0].__setitem__("roles", [])),
    ("F20", "an access capability held by something that is not a role",
     lambda t: t.get(AC)["access_capabilities"][0]["roles"].append(MISSING)),
    ("F21", "a permission an operation names, missing from permissions.yaml",
     lambda t: t.get(PERMS)["permissions"].pop(0)),
    ("F22", "a permission an operation names, in no access capability",
     lambda t: drop_permission_everywhere(t, AC, "bundle")),
]


def copy_tree(tmp: pathlib.Path):
    shutil.copytree(ROOT / "scripts", tmp / "scripts", ignore=shutil.ignore_patterns("__pycache__"))
    shutil.copytree(ROOT / "ontologies" / "_schemas", tmp / "ontologies" / "_schemas")
    for team in sorted(p.parts[-3] for p in models.graph_paths()):
        for sub in ("knowledge-graph", "tools", "knowledge-catalog/contracts"):
            if (ROOT / "ontologies" / team / sub).exists():
                shutil.copytree(ROOT / "ontologies" / team / sub, tmp / "ontologies" / team / sub)


def run_fault(i):
    """The shapes' findings for fault i: {(level, subject, text): check}."""
    code, what, plant = FAULTS[i]
    shapes = Graph().parse(CHECKS, format="turtle")
    with tempfile.TemporaryDirectory() as d:
        tmp = pathlib.Path(d)
        copy_tree(tmp)
        t = Tree(tmp)
        plant(t)
        t.write()
        return shacl_findings(tmp, shapes)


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
    names = sorted({str(n) for n in Graph().parse(CHECKS, format="turtle").objects(None, vs.SH.name)}, key=vs.shape_order)
    print("\nper check (faults with the recorded findings / faults): "
          + ", ".join(f"{n} {caught[n][1]}/{caught[n][0]}" for n in names if n in caught))
    missing = [n for n in names if n not in caught]
    if missing and not shard and not only:
        print("checks with no seeded fault: " + ", ".join(missing))
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
