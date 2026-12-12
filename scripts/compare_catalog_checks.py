#!/usr/bin/env python3
"""Compare the checks of validate_catalog.py that test the graph with the same checks written as SHACL shapes
(wave 8 of the semantic-tooling migration, group E: the parallel run).

The shapes are in ontologies/_schemas/shapes/catalog-checks.ttl (E1 to E9). They run over the RDF export of
the graphs together with the catalogs' facts (scripts/catalog_facts.py), built in memory and never written.
Each shape's message is the Python message, so a finding is matched by its level, what it is about (the
catalog file's id, worked out from its path as validate_catalog.py does, or the graph node) and its text.
A Python error is a shape of severity Warning.

Two runs:
- on the real catalogs: every Python message of a group E check has a SHACL finding with the same subject and
  text, and the other way round;
- on the seeded faults (--seeded): a copy of the catalogs and graphs with one deliberate fault each, one or more
  per check. Each fault must be caught by its check in both, and the two must report the same findings.

Messages of the checks that stay in Python (front matter, ids, statuses, stewards, sources, links, rule and
contract kinds, error codes, a graph node's RAG sources) are counted, not compared.

Usage:
  python3 scripts/compare_catalog_checks.py              the real catalogs
  python3 scripts/compare_catalog_checks.py --seeded     the seeded faults too
  python3 scripts/compare_catalog_checks.py --seeded --only E4,E7
  python3 scripts/compare_catalog_checks.py --seeded --shard 2/2   every second fault, starting with the second;
                                                                   the real catalogs are compared in shard 1 only
Exit status 1 if any finding differs or a seeded fault is missed. Needs PyYAML, Pydantic v2, rdflib and
pySHACL.
"""
from __future__ import annotations

import collections, concurrent.futures, pathlib, re, shutil, subprocess, sys, tempfile

from pyshacl import validate
from rdflib import RDF, Graph

import catalog_facts as cf
import export_rdf as ex
import models
import validate_shapes as vs

ROOT = pathlib.Path(__file__).resolve().parent.parent
CHECKS = ROOT / "ontologies" / "_schemas" / "shapes" / "catalog-checks.ttl"
LEVEL = {"Warning": "error", "Info": "warning"}
CATALOG_LINE = re.compile(r"^(ontologies/([a-z-]+)/knowledge-catalog/.+): (.*)$")
GRAPH_LINE = re.compile(r"^ontologies/[a-z-]+/knowledge-graph/graph\.yaml: (node (\S+) .*)$")

# The group E messages, as validate_catalog.py writes them after the file's path.
MOVED = [re.compile(p) for p in (
    r"^capability .* is not a graph node$", r"^graph_nodes names .*, which is not a graph node$",
    r"^no graph node \S+$", r"^capability entry has no specification$",
    r"^contract for .*, which has no capability entry$", r"^enforces .*, but the graph has no governed_by edge from ",
)]
MOVED_GRAPH = [re.compile(p) for p in (
    r"^node \S+ names source \S+, which is not a catalog entry$", r"^node \S+ \(\w+\) has no sources$",
)]


def prefixes(root: pathlib.Path) -> dict[str, str]:
    return {p.parts[-3]: models.read_yaml(p)["prefix"]
            for p in sorted(root.glob("ontologies/*/knowledge-graph/graph.yaml"))}


# The Python side ---------------------------------------------------------------------------------------

def python_findings(root: pathlib.Path):
    """(level, subject, text) for every group E message of validate_catalog.py run in `root`, and the other
    messages, which stay in Python."""
    out = subprocess.run([sys.executable, str(root / "scripts" / "validate_catalog.py")],
                         capture_output=True, text=True, cwd=root).stdout
    pre = prefixes(root)
    found, python_only = set(), []
    for line in out.splitlines():
        if not line.startswith("error: "):
            continue
        msg = line[len("error: "):]
        m = GRAPH_LINE.match(msg)
        if m and any(p.match(m.group(1)) for p in MOVED_GRAPH):
            found.add(("error", m.group(2), m.group(1)))
            continue
        m = CATALOG_LINE.match(msg)
        if m and any(p.match(m.group(3)) for p in MOVED):
            fid = cf.file_id(str(root / m.group(1)), pre.get(m.group(2), "?"))
            if fid:
                found.add(("error", fid[1], m.group(3)))
                continue
        python_only.append(line)
    return found, python_only


# The SHACL side ----------------------------------------------------------------------------------------

def shacl_findings(root: pathlib.Path, shapes: Graph):
    """{(level, subject, text): check code} for every finding of the catalog-check shapes over `root`."""
    paths = sorted(root.glob("ontologies/*/knowledge-graph/graph.yaml"))
    raws = [models.read_yaml(p) for p in paths]
    e = ex.Exporter()
    e.run([(r["prefix"], models.load(r)) for r in raws])
    data = e.g
    for t in cf.build({p.parts[-3]: r["prefix"] for p, r in zip(paths, raws)}, root / "ontologies"):
        data.add(t)
    _, report, _ = validate(data, shacl_graph=shapes, inference="none", advanced=True,
                            allow_warnings=True, allow_infos=True)
    found = {}
    for r in report.subjects(RDF.type, vs.SH.ValidationResult):
        name = shapes.value(report.value(r, vs.SH.sourceConstraint), vs.SH.name) \
            or shapes.value(report.value(r, vs.SH.sourceShape), vs.SH.name)
        level = LEVEL.get(str(report.value(r, vs.SH.resultSeverity)).rsplit("#", 1)[-1], "?")
        found[(level, ex.to_id(report.value(r, vs.SH.focusNode)), str(report.value(r, vs.SH.resultMessage)))] = str(name)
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
# Each fault changes a copy of the catalogs or the graphs and names the check it must set off.

class Tree:
    def __init__(self, root: pathlib.Path):
        self.root = root
        self.graphs = {}

    def path(self, rel):
        return self.root / rel

    def edit(self, rel, old, new, count=1):
        text = self.path(rel).read_text()
        if old not in text:
            raise LookupError(f"{rel}: {old!r} not found")
        self.path(rel).write_text(text.replace(old, new, count))

    def delete(self, rel):
        self.path(rel).unlink()

    def graph(self, team):
        if team not in self.graphs:
            self.graphs[team] = models.read_yaml(self.path(f"ontologies/{team}/knowledge-graph/graph.yaml"))
        return self.graphs[team]

    def write(self):
        for team, data in self.graphs.items():
            self.path(f"ontologies/{team}/knowledge-graph/graph.yaml").write_text(models.write_yaml(data))

    def files(self, pattern):
        return sorted(str(p.relative_to(self.root)) for p in self.root.glob(pattern))


PT = "ontologies/product-team/knowledge-catalog"
MISSING = "pt:capability/seeded-missing"


def own_spec_entry(t):
    """A Product Team capability entry with its own specification and no slot."""
    fillers = {e["from"] for e in t.graph("product-team")["edges"] if e["type"] == "is_a"}
    for rel in t.files(f"{PT}/capabilities/*.md"):
        slug = pathlib.Path(rel).stem
        if f"pt:capability/{slug}" not in fillers and t.path(f"{PT}/specifications/{slug}.feature").exists():
            return slug
    raise LookupError("no capability entry with its own specification")


def enforced_rule(t):
    """(team, capability, rule) for a capability contract whose enforced rule has its governed_by edge."""
    for team in ("product-team", "business-support", "management", "technical"):
        g = t.graph(team)
        edges = {(e["from"], e["type"], e["to"]) for e in g["edges"]}
        for rel in t.files(f"ontologies/{team}/knowledge-catalog/contracts/*.md"):
            text = t.path(rel).read_text()
            cap = re.search(r"^capability: *(\S+)", text, re.M)
            sec = re.search(r"## Rules enforced\n(.*?)(?=\n## )", text, re.S)
            if not cap or not sec:
                continue
            for rp, kind, slug in cf.RULES.findall(sec.group(1)):
                if (cap.group(1), "governed_by", f"{rp}:{kind}/{slug}") in edges:
                    return team, cap.group(1), f"{rp}:{kind}/{slug}"
    raise LookupError("no enforced rule with its edge")


def drop_governed_by(t):
    team, cap, rule = enforced_rule(t)
    g = t.graph(team)
    g["edges"] = [e for e in g["edges"] if (e["from"], e["type"], e["to"]) != (cap, "governed_by", rule)]


def first_rule(t, team="product-team"):
    return next(n for n in t.graph(team)["nodes"] if n["type"] == "Rule" and n.get("sources"))


def spec_capability(t):
    rel = t.files(f"{PT}/specifications/*.feature")[0]
    t.edit(rel, f"# capability: pt:capability/{pathlib.Path(rel).stem}", f"# capability: {MISSING}")


def contract_capability(t):
    rel = t.files(f"{PT}/contracts/*.md")[0]
    slug = pathlib.Path(rel).stem
    t.edit(rel, f"\ncapability: pt:capability/{slug}\n", f"\ncapability: {MISSING}\n")


def orphan_entry(t):
    rel = t.files(f"{PT}/capabilities/*.md")[0]
    slug = pathlib.Path(rel).stem
    text = t.path(rel).read_text().replace(f"pt:catalog/capability/{slug}", "pt:catalog/capability/seeded-orphan")
    t.path(f"{PT}/capabilities/seeded-orphan.md").write_text(text)


FAULTS = [
    ("E1", "a specification whose capability is not a graph node", spec_capability),
    ("E2", "an entry naming a graph node that does not exist",
     lambda t: (lambda rel: t.edit(rel, f"graph_nodes: [pt:capability/{pathlib.Path(rel).stem}]",
                                   f"graph_nodes: [pt:capability/{pathlib.Path(rel).stem}, {MISSING}]"))(
         t.files(f"{PT}/capabilities/*.md")[0])),
    ("E3", "a capability entry with no graph node", orphan_entry),
    ("E4", "a capability entry whose specification is gone",
     lambda t: t.delete(f"{PT}/specifications/{own_spec_entry(t)}.feature")),
    ("E4", "a slot's specification gone, so the capabilities that fill it have none",
     lambda t: t.delete("ontologies/management/knowledge-catalog/specifications/common-need-identification.feature")),
    ("E5", "a capability contract whose capability is not a graph node", contract_capability),
    ("E6", "a contract whose capability entry is gone",
     lambda t: t.delete(f"{PT}/capabilities/{pathlib.Path(t.files(f'{PT}/contracts/*.md')[0]).stem}.md")),
    ("E7", "an enforced rule whose governed_by edge is gone", drop_governed_by),
    ("E8", "a graph node naming a catalog entry that does not exist",
     lambda t: first_rule(t)["sources"].append("pt:catalog/policy/seeded-missing")),
    ("E9", "a rule with no sources",
     lambda t: first_rule(t).pop("sources")),
]


def copy_tree(tmp: pathlib.Path):
    """Copy what a fault may change (scripts, schemas, each team's graph and catalog); link everything else, so
    the catalogs' links and source paths resolve in the copy as they do in the repository."""
    shutil.copytree(ROOT / "scripts", tmp / "scripts", ignore=shutil.ignore_patterns("__pycache__"))
    for top in ROOT.iterdir():
        if top.name not in ("scripts", "ontologies", ".git", "build"):
            (tmp / top.name).symlink_to(top)
    teams = {p.parts[-3] for p in models.graph_paths()}
    for team in teams:
        (tmp / "ontologies" / team).mkdir(parents=True)
    for item in (ROOT / "ontologies").iterdir():
        if item.name == "_schemas":
            shutil.copytree(item, tmp / "ontologies" / "_schemas")
        elif item.name not in teams and not (tmp / "ontologies" / item.name).exists():
            (tmp / "ontologies" / item.name).symlink_to(item)
    for team in sorted(teams):
        for item in (ROOT / "ontologies" / team).iterdir():
            if item.name in ("knowledge-graph", "knowledge-catalog"):
                shutil.copytree(item, tmp / "ontologies" / team / item.name)
            else:
                (tmp / "ontologies" / team / item.name).symlink_to(item)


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
              f"({', '.join(codes) or 'none'}); {len(python_only)} message(s) of checks that stay in Python")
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
        print(f"shard {shard[0]}/{shard[1]}: the real catalogs are compared in shard 1")
        return run_seeded(names, shard)
    py, python_only = python_findings(ROOT)
    sh = shacl_findings(ROOT, shapes)
    same, py_only, sh_only = compare(py, sh)
    print(f"real catalogs: {len(py)} Python finding(s), {len(sh)} SHACL finding(s), {len(same)} the same, "
          f"{len(py_only)} Python only, {len(sh_only)} SHACL only; {len(python_only)} message(s) of checks that "
          f"stay in Python")
    report_differences(py_only, sh_only, sh)
    fails = bool(py_only or sh_only)
    if "--seeded" not in sys.argv[1:]:
        return 1 if fails else 0
    return 1 if run_seeded(names, shard) or fails else 0


if __name__ == "__main__":
    sys.exit(main())
