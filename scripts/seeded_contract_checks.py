#!/usr/bin/env python3
"""The seeded faults for group G (G1 and G2, in ontologies/_schemas/shapes/contract-checks.ttl): a capability
contract's "Related capabilities" table against the graph's typed edges between capabilities.

Group G is a new check (13 December 2026), so its shapes are warnings, and today's catalogs already give some
(rows the graph does not have, edges no contract lists; they are for the owning domain agents). A fault is
therefore recorded as the findings it adds and removes compared with an unchanged copy, in
ontologies/_schemas/shapes/contract-checks.seeded.yaml. This script plants each fault in a copy of the
catalogs and graphs (with the helpers of scripts/seeded_catalog_checks.py) and checks that the shapes still
add and remove exactly those findings.

Usage:
  python3 scripts/seeded_contract_checks.py            every fault
  python3 scripts/seeded_contract_checks.py --record   write the findings of faults with none recorded
                                                       (a new fault only; review them before committing)
Exit status 1 if a fault's findings differ from the recorded ones. Needs PyYAML, Pydantic v2, rdflib and
pySHACL.
"""
from __future__ import annotations

import concurrent.futures, pathlib, sys, tempfile

import yaml
from rdflib import Graph

import seeded_catalog_checks as sc

ROOT = sc.ROOT
CHECKS = ROOT / "ontologies" / "_schemas" / "shapes" / "contract-checks.ttl"
EXPECTED = ROOT / "ontologies" / "_schemas" / "shapes" / "contract-checks.seeded.yaml"
HEADER = """\
# The findings each seeded fault of group G (contract-checks.ttl) adds to and removes from those of an
# unchanged copy of the catalogs and graphs, recorded from the shapes on 13 December 2026, when group G was
# added, and reviewed by hand. Keyed by the fault's check and description, as in
# scripts/seeded_contract_checks.py; each finding is [level, subject, text]. Do not edit by hand: a new
# fault's findings are added with --record, and reviewed before they are committed.
"""
CONTRACT = "ontologies/product-team/knowledge-catalog/contracts/responsibility-allocation.md"
CAP = "pt:capability/responsibility-allocation"
TABLE_HEAD = "| This capability | Edge | Other capability | Why |\n| --- | --- | --- | --- |\n"


def add_row(t, row):
    t.edit(CONTRACT, TABLE_HEAD, TABLE_HEAD + row + "\n")


def add_edge(t, frm, typ, to):
    t.graph("product-team")["edges"].append({"from": frm, "type": typ, "to": to})


FAULTS = [
    ("G1", "a row, by id, that the graph does not have",
     lambda t: add_row(t, f"| `{CAP}` | requires | `pt:capability/member-exchange` | Seeded fault. |")),
    ("G1", "a row, by label and title, that the graph does not have",
     lambda t: add_row(t, "| Responsibility allocation | precedes | Member exchange | Seeded fault. |")),
    ("G1", "a row naming two capabilities in one cell, one of them not an edge",
     lambda t: add_row(t, f"| This capability | precedes | `bss:capability/budget-planning-advice` and "
                          f"`pt:capability/member-exchange` | Seeded fault. |")),
    ("G2", "an edge no contract lists",
     lambda t: add_edge(t, CAP, "requires", "pt:capability/member-exchange")),
    ("G2", "an edge whose only listing is a proposal",
     lambda t: (add_edge(t, CAP, "triggers", "pt:capability/member-exchange"),
                add_row(t, f"| `{CAP}` | triggers (proposed) | `pt:capability/member-exchange` | Seeded fault. |"))),
]


def findings(plant=None):
    """{(level, subject, text): check} of the group G shapes over a copy, with the fault planted if given."""
    shapes = Graph().parse(CHECKS, format="turtle")
    with tempfile.TemporaryDirectory() as d:
        tmp = pathlib.Path(d)
        sc.copy_tree(tmp)
        t = sc.Tree(tmp)
        if plant:
            plant(t)
        t.write()
        return sc.shacl_findings(tmp, shapes)


def run_fault(i):
    return findings(FAULTS[i][2])


def key(i):
    return f"{FAULTS[i][0]} {FAULTS[i][1]}"


def main() -> int:
    args = sys.argv[1:]
    expected = yaml.safe_load(EXPECTED.read_text()) if EXPECTED.exists() else {}
    faults = list(range(len(FAULTS)))
    if "--record" in args:
        faults = [i for i in faults if key(i) not in expected]
    print(f"seeded faults: {len(faults)}")
    with concurrent.futures.ProcessPoolExecutor() as pool:
        base_job = pool.submit(findings)
        results = list(pool.map(run_fault, faults))
        base = base_job.result()
    print(f"unchanged copy: {len(base)} finding(s)")
    if "--record" in args:
        for i, found in zip(faults, results):
            expected[key(i)] = {"added": sorted([list(f) for f in set(found) - set(base)]),
                                "removed": sorted([list(f) for f in set(base) - set(found)])}
            print(f"  recorded {key(i)}: {len(expected[key(i)]['added'])} added, "
                  f"{len(expected[key(i)]['removed'])} removed")
        EXPECTED.write_text(HEADER + yaml.safe_dump(expected, sort_keys=False, allow_unicode=True, width=200))
        return 0
    fails = 0
    for i, found in zip(faults, results):
        code = FAULTS[i][0]
        want = expected.get(key(i)) or {}
        added, removed = set(found) - set(base), set(base) - set(found)
        want_added = {tuple(f) for f in want.get("added") or []}
        want_removed = {tuple(f) for f in want.get("removed") or []}
        ok = bool(want) and added == want_added and removed == want_removed \
            and any(found[f] == code for f in added)
        print(f"  {key(i)}: {'ok' if ok else 'DIFFERENT'}; {len(added)} added, {len(removed)} removed")
        if not ok:
            for f in sorted(want_added - added):
                print(f"    recorded as added, not found: {f[0]}: {f[1]}: {f[2]}")
            for f in sorted(added - want_added):
                print(f"    added, not recorded ({found[f]}): {f[0]}: {f[1]}: {f[2]}")
            for f in sorted(want_removed ^ removed):
                print(f"    removed differs: {f[0]}: {f[1]}: {f[2]}")
            fails += 1
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
