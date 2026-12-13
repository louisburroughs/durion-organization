#!/usr/bin/env python3
"""The seeded faults for the checks of validate_catalog.py that test the graph (group E, E1 to E9, in
ontologies/_schemas/shapes/catalog-checks.ttl).

Those checks were Python in validate_catalog.py until wave 9 of the semantic-tooling migration retired them (The
Board, for Governance, 12 December 2026); validate_catalog.py now runs them as shapes, over the RDF export of the
graphs and the catalogs' facts (scripts/catalog_facts.py), built in memory and never written. In wave 8 each Python check and its shape
caught every fault below with the same findings. The Python checks' findings for each fault, from their
last run (12 December 2026, on the branch that retired them), are kept in
ontologies/_schemas/shapes/catalog-checks.seeded.yaml. This script plants each fault in a copy of the catalogs and graphs
and checks that the shapes still give exactly those findings, so a change to a shape, to the facts or
to the export that loses or adds a finding shows at once.

Usage:
  python3 scripts/seeded_catalog_checks.py                    every fault
  python3 scripts/seeded_catalog_checks.py --only E1,E4     only the faults for these checks
  python3 scripts/seeded_catalog_checks.py --shard 2/4        every fourth fault, starting with the second
  python3 scripts/seeded_catalog_checks.py --record           write the findings of faults with none recorded
                                                                     (a new fault only; review them before committing)
Exit status 1 if a fault's findings differ from the recorded ones. Needs PyYAML, Pydantic v2, rdflib and
pySHACL.
"""
from __future__ import annotations

import collections, concurrent.futures, pathlib, re, shutil, sys, tempfile

import yaml
from pyshacl import validate
from rdflib import RDF, Graph

import catalog_facts as cf
import export_rdf as ex
import models
import validate_shapes as vs

ROOT = pathlib.Path(__file__).resolve().parent.parent
CHECKS = ROOT / "ontologies" / "_schemas" / "shapes" / "catalog-checks.ttl"
EXPECTED = ROOT / "ontologies" / "_schemas" / "shapes" / "catalog-checks.seeded.yaml"
LEVEL = {"Violation": "error", "Warning": "warning"}
HEADER = """\
# The findings the E1 to E9 checks' Python versions in validate_catalog.py gave for each seeded fault, in their last
# run (12 December 2026, before wave 9 retired them). Keyed by the fault's check and description, as in
# scripts/seeded_catalog_checks.py; each finding is [level, subject, text]. The shapes in catalog-checks.ttl gave the same
# findings for every fault. scripts/seeded_catalog_checks.py checks that they still do. Do not edit by hand: a new
# fault's findings are added with --record, and reviewed before they are committed.
"""


def prefixes(root: pathlib.Path) -> dict[str, str]:
    return {p.parts[-3]: models.read_yaml(p)["prefix"]
            for p in sorted(root.glob("ontologies/*/knowledge-graph/graph.yaml"))}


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
