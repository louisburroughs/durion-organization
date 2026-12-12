#!/usr/bin/env python3
"""Run the competency queries over the RDF export of the knowledge graphs (wave 7 of the
semantic-tooling migration).

A competency query tests the graph half of a competency question. Each one is two files beside the
team's questions: `ontologies/<team>/domain-models/competency-queries/<question id>.rq` (a SPARQL
SELECT whose answer is in `?answer`) and `<question id>.expected.yaml` (the sets the answer must and
must not contain, taken from the recorded Answer). The templates and the format are in
`ontologies/_schemas/competency-queries/README.md`.

A run never changes a question's recorded "Answered today" result. It reports, for each question,
whether the query's answer matched its expected sets; a difference goes to the owning agent.

Usage:
  python3 scripts/run_competency_queries.py --check-files   check that every query and expected file
                                                            can run (syntax, ids, pairs); fast, no export.
                                                            Exits 1 on a broken file (Governance: a query
                                                            file that cannot run fails the main check)
  python3 scripts/run_competency_queries.py                 the files check, then run every query and
                                                            print the results; writes the report to
                                                            build/competency-queries/report.md (not
                                                            committed). Exits 1 only on a broken file,
                                                            never on a difference
  python3 scripts/run_competency_queries.py <id> ...         only these questions

Needs PyYAML, Pydantic v2 and rdflib.
"""
from __future__ import annotations

import pathlib, re, sys, time
from typing import Literal as Lit

import yaml
from pydantic import BaseModel, ConfigDict, Field, ValidationError
from rdflib import RDF, RDFS, XSD
from rdflib.plugins.sparql import prepareQuery

import export_rdf as ex
import models

ROOT = pathlib.Path(__file__).resolve().parent.parent
TEMPLATES = ROOT / "ontologies" / "_schemas" / "competency-queries"
REPORT = ROOT / "build" / "competency-queries" / "report.md"
NAMESPACES = {"dv": ex.DV, "dvp": ex.DVP, "rdf": RDF, "rdfs": RDFS, "xsd": XSD}
PLACEHOLDER = re.compile(r"\{\{\s*(\w+)\s*\}\}")


class Expected(BaseModel):
    """One `<question id>.expected.yaml`."""
    model_config = ConfigDict(extra="forbid")
    question: str
    kind: str
    template: Lit["dependency", "impact", "placement", "custom"]
    start: models.NodeId | list[models.NodeId]
    must_contain: list[models.NodeId] = Field(min_length=1)
    must_not_contain: list[models.NodeId] = []
    basis: str = Field(min_length=1)
    note: str | None = None


def query_dirs():
    return sorted(ROOT.glob("ontologies/*/domain-models/competency-queries"))


def question_ids(team_dir: pathlib.Path) -> set[str]:
    path = team_dir / "domain-models" / "competency-questions.md"
    return set(re.findall(r"^## `([^`]+)`", path.read_text(), re.M)) if path.exists() else set()


def node_ids() -> set[str]:
    ids = set()
    for path in models.graph_paths():
        ids |= {n.id for n in models.load(yaml.safe_load(path.read_text())).nodes}
    return ids


def check_templates() -> list[str]:
    """A template, with its placeholders filled by a dummy node, must parse."""
    problems = []
    dummy = f"<{ex.iri('pt:capability/example')}>"
    for path in sorted(TEMPLATES.glob("*.rq")):
        try:
            prepareQuery(PLACEHOLDER.sub(dummy, path.read_text()), initNs=NAMESPACES)
        except Exception as err:        # rdflib raises several kinds
            problems.append(f"{path.relative_to(ROOT)}: does not parse: {err}")
    return problems


def load_pairs(only: set[str]):
    """Each query with its expected file, and every problem that would stop it running."""
    problems, pairs = check_templates(), []
    ids = node_ids()
    for folder in query_dirs():
        team_dir = folder.parent.parent
        known = question_ids(team_dir)
        rqs = {p.stem: p for p in folder.glob("*.rq")}
        exps = {p.name[: -len(".expected.yaml")]: p for p in folder.glob("*.expected.yaml")}
        for stem in sorted(set(rqs) ^ set(exps)):
            missing = "expected file" if stem in rqs else "query"
            problems.append(f"{folder.relative_to(ROOT)}/{stem}: no {missing}")
        for stem in sorted(set(rqs) & set(exps)):
            if only and stem not in only:
                continue
            where = f"{folder.relative_to(ROOT)}/{stem}"
            text = rqs[stem].read_text()
            if PLACEHOLDER.search(text):
                problems.append(f"{where}.rq: a template placeholder is left: {PLACEHOLDER.search(text).group(0)}")
                continue
            try:
                query = prepareQuery(text, initNs=NAMESPACES)
            except Exception as err:
                problems.append(f"{where}.rq: does not parse: {err}")
                continue
            if "answer" not in [str(v) for v in query.algebra.get("PV", [])]:
                problems.append(f"{where}.rq: selects no ?answer")
                continue
            try:
                expected = Expected.model_validate(yaml.safe_load(exps[stem].read_text()))
            except (ValidationError, yaml.YAMLError) as err:
                problems.append(f"{where}.expected.yaml: {err}".replace("\n", " "))
                continue
            if expected.question != stem:
                problems.append(f"{where}.expected.yaml: question is {expected.question}, not {stem}")
            if stem not in known:
                problems.append(f"{where}: no question {stem} in competency-questions.md")
            starts = expected.start if isinstance(expected.start, list) else [expected.start]
            for node in [*starts, *expected.must_contain, *expected.must_not_contain]:
                if node not in ids:
                    problems.append(f"{where}.expected.yaml: no graph node {node}")
            pairs.append((stem, where, query, expected))
    return pairs, problems


def run(pairs):
    data = ex.Exporter()
    data.run([(yaml.safe_load(p.read_text())["prefix"], models.load(yaml.safe_load(p.read_text())))
              for p in models.graph_paths()])
    results = []
    for stem, where, query, expected in pairs:
        t = time.time()
        got = set()
        for row in data.g.query(query):
            value = row.answer if hasattr(row, "answer") else None
            if value is not None and str(value).startswith(ex.BASE + "/"):
                got.add(ex.to_id(value))
        missing = sorted(set(expected.must_contain) - got)
        unwanted = sorted(set(expected.must_not_contain) & got)
        results.append((stem, where, expected, got, missing, unwanted, time.time() - t))
    return results


def report(results) -> str:
    lines = ["# Competency queries: results", "",
             "Generated by `scripts/run_competency_queries.py`; not committed. A run never changes a "
             "question's recorded result: a difference goes to the owning agent.", "",
             "| Question | Kind | Result | Answer rows | Missing | Not wanted |", "| --- | --- | --- | ---: | --- | --- |"]
    for stem, _, expected, got, missing, unwanted, _ in results:
        result = "matches" if not missing and not unwanted else "differs"
        lines.append(f"| `{stem}` | {expected.kind} | {result} | {len(got)} | "
                     f"{', '.join(f'`{m}`' for m in missing) or '-'} | {', '.join(f'`{u}`' for u in unwanted) or '-'} |")
    return "\n".join(lines) + "\n"


def main() -> int:
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    pairs, problems = load_pairs(set(args))
    for problem in problems:
        print(f"error: {problem}")
    if "--check-files" in sys.argv:
        print(f"{len(pairs)} competency queries can run; {len(problems)} problem(s)")
        return 1 if problems else 0
    results = run(pairs)
    for stem, _, expected, got, missing, unwanted, seconds in results:
        state = "matches" if not missing and not unwanted else "differs"
        print(f"{stem}: {state} ({len(got)} answer rows, {seconds:.1f}s)")
        for m in missing:
            print(f"  missing: {m}")
        for u in unwanted:
            print(f"  not wanted: {u}")
    REPORT.parent.mkdir(parents=True, exist_ok=True)
    REPORT.write_text(report(results))
    matched = sum(1 for r in results if not r[4] and not r[5])
    print(f"{matched} of {len(results)} competency queries match their expected sets; report: {REPORT.relative_to(ROOT)}")
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())
