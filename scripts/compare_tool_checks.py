#!/usr/bin/env python3
"""Compare the checks of validate_tools.py that test the graph with the same checks written as SHACL shapes
(wave 8 of the semantic-tooling migration, group F: the parallel run).

The shapes are in ontologies/_schemas/shapes/tool-checks.ttl (F1 to F22). They run over the RDF export of the
graphs together with the tool designs' private facts (scripts/tool_facts.py), built in memory and never
written. Each shape's message is the Python message without what the Python puts in front of it, so a finding
is matched by its level, what it is about and its text. "What it is about" is the tool design, the operation
or the permission named, or, for an event or an access capability, the file and the entry's id. A Python
error is a shape of severity Warning, a Python warning one of severity Info.

Two runs:
- on the real tool designs: every Python message of a group F check has a SHACL finding with the same subject
  and text, and the other way round;
- on the seeded faults (--seeded): a copy of the designs with one deliberate fault each, one or more per
  check. Each fault must be caught by its check in both, and the two must report the same findings.

Messages of the checks that stay in Python (format, prose, contracts, error codes, `realization` and the
action in an operation's id; P3, 12 December 2026) are counted and listed for a seeded fault, not compared.
Every message about a file the models refuse stays in Python too.

Usage:
  python3 scripts/compare_tool_checks.py              the real tool designs
  python3 scripts/compare_tool_checks.py --seeded     the seeded faults too
  python3 scripts/compare_tool_checks.py --seeded --only F4,F21
  python3 scripts/compare_tool_checks.py --seeded --shard 2/2   every second fault, starting with the second,
                                                                so N jobs share the faults; the real designs
                                                                are compared in shard 1 only
Exit status 1 if any finding differs or a seeded fault is missed. Needs PyYAML, Pydantic v2, rdflib and
pySHACL.
"""
from __future__ import annotations

import collections, concurrent.futures, pathlib, re, shutil, subprocess, sys, tempfile

import yaml
from pyshacl import validate
from rdflib import RDF, Graph

import export_rdf as ex
import models
import tool_facts as tf
import validate_shapes as vs

ROOT = pathlib.Path(__file__).resolve().parent.parent
CHECKS = ROOT / "ontologies" / "_schemas" / "shapes" / "tool-checks.ttl"
LEVEL = {"Warning": "error", "Info": "warning"}
LINE = re.compile(r"^(ontologies/([a-z-]+)/tools/(operations/)?([a-z0-9-]+)\.yaml): (.*)$")

# The group F messages, as validate_tools.py writes them after the subject.
MOVED = [re.compile(p) for p in (
    r"^capability .* is not this team's graph node for ", r"^mode .* differs from the graph \(",
    r"^provider .* differs from the graph \(", r"^input from .* is not a graph node, an external party or open$",
    r"^output to .* is not a graph node, an external party or open$", r"^caller .* is not a role in a graph$",
    r"^no calling role$", r"^approver .* is not a role in a graph$",
    r"^mode .* is neither the capability's mode nor one of its secondary modes$", r"^a query has no approval$",
    r"^an AI-led, human-approved command needs approval before effect$",
    r"^an AI-autonomous command is unattended with review after effect$",
    r"^an AI-assisted command is never unattended$", r"^a human-only capability allows no AI agent$",
    r"^counterpart .* is not a graph node$", r"^operation is not one of this file's$", r"^no tool design (emits|consumes) it$",
    r"^permission .* is not in permissions\.yaml$", r"^no role holds it$", r"^\S+ is not a role in a graph$",
    r"^permission .* is missing \(run scripts/generate_tools\.py\)$", r"^permission .* is in no access capability$",
)]


def prefixes(root: pathlib.Path) -> dict[str, str]:
    return {p.parts[-3]: models.read_yaml(p)["prefix"]
            for p in sorted(root.glob("ontologies/*/knowledge-graph/graph.yaml"))}


# The Python side ---------------------------------------------------------------------------------------

def subject(team_prefix, kind, name, text):
    """(subject, text) of one message, as the shapes report it."""
    if kind == "operations/":
        fid = f"{team_prefix}:tools/operations/{name}"
        m = re.match(r"^([a-z]+:operation/[a-z0-9-]+/[a-z0-9-]+): (.*)$", text)
        if m:
            return m.group(1), m.group(2)
        m = re.match(r"^event (\S+): (.*)$", text)
        if m:
            return f"{fid}#{m.group(1)}", m.group(2)
        return fid, text
    m = re.match(r"^permission (\S+) is (missing|in no access capability)", text)
    if m:
        return m.group(1), text
    m = re.match(r"^(\S+): (.*)$", text)
    if m and name == "access-capabilities":
        return f"{team_prefix}:tools/access-capabilities#{m.group(1)}", m.group(2)
    return f"{team_prefix}:tools/{name}", text


def python_findings(root: pathlib.Path):
    """(level, subject, text) for every group F message of validate_tools.py run in `root`, and the other
    messages, which stay in Python."""
    out = subprocess.run([sys.executable, str(root / "scripts" / "validate_tools.py")],
                         capture_output=True, text=True, cwd=root).stdout
    pre = prefixes(root)
    lines = []
    for line in out.splitlines():
        level, msg = ("warning", line[len("warning: "):]) if line.startswith("warning: ") else ("error", line)
        m = LINE.match(msg)
        if m:
            lines.append((level, m))
    refused = {m.group(1) for _, m in lines if m.group(5).startswith(("model: ", "does not parse"))}
    found, python_only = set(), []
    for level, m in lines:
        path, team, kind, name, text = m.groups()
        subj, rest = subject(pre.get(team, "?"), kind or "", name, text)
        if path in refused or not any(p.match(rest) for p in MOVED):
            python_only.append(f"{level}: {m.group(0)}")
        else:
            found.add((level, subj, rest))
    return found, python_only


# The SHACL side ----------------------------------------------------------------------------------------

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


def compare(py, sh):
    shs = set(sh)
    return py & shs, py - shs, shs - py


def report_differences(py_only, sh_only, sh):
    for f in sorted(py_only):
        print(f"    Python only: {f[0]}: {f[1]}: {f[2]}")
    for f in sorted(sh_only):
        print(f"    SHACL only ({sh[f]}): {f[0]}: {f[1]}: {f[2]}")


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
    code, what, plant = FAULTS[i]
    shapes = Graph().parse(CHECKS, format="turtle")
    with tempfile.TemporaryDirectory() as d:
        tmp = pathlib.Path(d)
        copy_tree(tmp)
        t = Tree(tmp)
        plant(t)
        t.write()
        py, python_only = python_findings(tmp)
        sh = shacl_findings(tmp, shapes)
    return code, what, py, python_only, sh


def main() -> int:
    shapes = Graph().parse(CHECKS, format="turtle")
    names = sorted({str(n) for n in shapes.objects(None, vs.SH.name)}, key=vs.shape_order)
    shard = None
    if "--shard" in sys.argv:
        k, n = (int(x) for x in sys.argv[sys.argv.index("--shard") + 1].split("/"))
        if not 1 <= k <= n:
            print(f"--shard {k}/{n}: K must be between 1 and N")
            return 1
        shard = (k, n)
    if shard and shard[0] != 1:
        print(f"shard {shard[0]}/{shard[1]}: the real tool designs are compared in shard 1")
        return run_seeded(names, shard)
    py, python_only = python_findings(ROOT)
    sh = shacl_findings(ROOT, shapes)
    same, py_only, sh_only = compare(py, sh)
    print(f"real tool designs: {len(py)} Python finding(s), {len(sh)} SHACL finding(s), {len(same)} the same, "
          f"{len(py_only)} Python only, {len(sh_only)} SHACL only; {len(python_only)} message(s) of checks that "
          f"stay in Python")
    report_differences(py_only, sh_only, sh)
    fails = bool(py_only or sh_only)
    if "--seeded" not in sys.argv[1:]:
        return 1 if fails else 0
    return 1 if run_seeded(names, shard) or fails else 0


def run_seeded(names, shard) -> int:
    fails = False
    only = sys.argv[sys.argv.index("--only") + 1].split(",") if "--only" in sys.argv else None
    faults = [i for i, f in enumerate(FAULTS) if only is None or f[0] in only]
    if shard:
        faults = faults[shard[0] - 1::shard[1]]
    print(f"\nseeded faults: {len(faults)}" + (f" (shard {shard[0]}/{shard[1]})" if shard else ""))
    caught = collections.defaultdict(lambda: [0, 0])
    with concurrent.futures.ProcessPoolExecutor() as pool:
        results = list(pool.map(run_fault, faults))
    for code, what, py, python_only, sh in results:
        same, py_only, sh_only = compare(py, sh)
        py_has = any(sh.get(f) == code for f in same)
        sh_has = any(v == code for v in sh.values())
        ok = py_has and sh_has and not py_only and not sh_only
        caught[code][0] += 1
        caught[code][1] += ok
        codes = sorted({sh[f] for f in same}, key=vs.shape_order)
        print(f"  {code} {what}: {'ok' if ok else 'DIFFERENT'}; {len(same)} finding(s) the same "
              f"({', '.join(codes) or 'none'})")
        if not ok:
            if not py_has:
                print(f"    {code} found by Python: no")
            if not sh_has:
                print(f"    {code} found by SHACL: no")
            report_differences(py_only, sh_only, sh)
            fails = True
    missing = [n for n in names if n not in caught]
    print("\nper check (faults caught by both with the same findings / faults): "
          + ", ".join(f"{n} {caught[n][1]}/{caught[n][0]}" for n in names if n in caught))
    if missing and not only and not shard:
        print("checks with no seeded fault: " + ", ".join(missing))
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
