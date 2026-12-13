#!/usr/bin/env python3
"""Run the competency queries over the RDF export of the knowledge graphs (wave 7 of the
semantic-tooling migration).

A competency query tests the graph half of a competency question. Each one is two files beside the
team's questions: `ontologies/<team>/domain-models/competency-queries/<question id>.rq` (a SPARQL
SELECT whose answer is in `?answer`) and `<question id>.expected.yaml` (the sets the answer must and
must not contain, taken from the recorded Answer). A query may also select `?via` (how a node was
reached) and `?start` (which start reached it); an expected pair may name either or both. The templates and the format are in
`ontologies/_schemas/competency-queries/README.md`.

A run never changes a question's recorded "Answered today" result. It reports, for each question,
whether the query's answer matched its expected sets; a difference goes to the owning agent.

Usage:
  python3 scripts/run_competency_queries.py --check-files   check that every query and expected file
                                                            can run (syntax, ids, pairs); fast, no export.
                                                            Exits 1 on a broken file (Governance: a query
                                                            file that cannot run fails the main check);
                                                            warns when a journey filter names a journey
                                                            that uses none of the starts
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
from pydantic import BaseModel, ConfigDict, Field, ValidationError, model_validator
from rdflib import RDF, RDFS, XSD
from rdflib.plugins.sparql import prepareQuery

import export_rdf as ex
import models

ROOT = pathlib.Path(__file__).resolve().parent.parent
TEMPLATES = ROOT / "ontologies" / "_schemas" / "competency-queries"
REPORT = ROOT / "build" / "competency-queries" / "report.md"
NAMESPACES = {"dv": ex.DV, "dvp": ex.DVP, "rdf": RDF, "rdfs": RDFS, "xsd": XSD}
PLACEHOLDER = re.compile(r"\{\{\s*(\w+)\s*\}\}")


class ViaEntry(BaseModel):
    """A node that must (or must not) appear with exactly this `?via` label, reached from exactly this
    `?start`, or both. A query with several starts selects `?start` so that `start:` can say which one
    reached the node."""
    model_config = ConfigDict(extra="forbid")
    node: models.NodeId
    via: str | None = Field(default=None, min_length=1)
    start: models.NodeId | None = None

    @model_validator(mode="after")
    def via_or_start(self):
        if self.via is None and self.start is None:
            raise ValueError("a pair names `via`, `start` or both; a node alone is written as its id")
        return self


Entry = models.NodeId | ViaEntry


class Expected(BaseModel):
    """One `<question id>.expected.yaml`. An entry of `must_contain` or `must_not_contain` is a node id
    (the node, by any path) or `{node, via}` (the node with exactly that `?via` label). Either list may be
    empty, not both: `must_not_contain` alone tests an answer of "no such link"."""
    model_config = ConfigDict(extra="forbid")
    question: str
    kind: Lit["dependency", "impact", "placement"]
    template: Lit["dependency", "reverse-dependency", "impact", "placement", "custom"]
    start: models.NodeId | list[models.NodeId]
    must_contain: list[Entry] = []
    must_not_contain: list[Entry] = []
    basis: str = Field(min_length=1)
    note: str | None = None

    @model_validator(mode="after")
    def something_to_test(self):
        if not self.must_contain and not self.must_not_contain:
            raise ValueError("`must_contain` and `must_not_contain` are both empty: there is nothing to test")
        return self

    def pairs(self) -> list[ViaEntry]:
        return [e for e in [*self.must_contain, *self.must_not_contain] if isinstance(e, ViaEntry)]

    def starts(self) -> list[str]:
        return self.start if isinstance(self.start, list) else [self.start]


def node_of(entry) -> str:
    return entry.node if isinstance(entry, ViaEntry) else entry


def label(entry) -> str:
    if not isinstance(entry, ViaEntry):
        return entry
    parts = [f"via {entry.via}"] * (entry.via is not None) + [f"from {entry.start}"] * (entry.start is not None)
    return f"{entry.node} ({', '.join(parts)})"


def found(entry, nodes: set[str], rows: set[tuple[str, str | None, str | None]]) -> bool:
    """A plain id matches any row with that answer; a pair matches a row whose `?via` and `?start` equal
    the ones it names (a part it leaves out matches anything)."""
    if not isinstance(entry, ViaEntry):
        return entry in nodes
    return any(node == entry.node and (entry.via is None or via == entry.via)
               and (entry.start is None or start == entry.start) for node, via, start in rows)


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


def journey_uses() -> dict[str, set[str]]:
    """Each journey's id and the ids of the nodes it `uses`, with the slots those nodes fill (`is_a`)."""
    uses, fills = {}, {}
    for path in models.graph_paths():
        for e in models.load(yaml.safe_load(path.read_text())).edges:
            if e.type == "uses":
                uses.setdefault(e.from_, set()).add(e.to)
            elif e.type == "is_a":
                fills.setdefault(e.from_, set()).add(e.to)
    return {j: used | {s for n in used for s in fills.get(n, ())} for j, used in uses.items()}


JOURNEY_FILTER = re.compile(r"<(" + re.escape(ex.BASE) + r"/[a-z]+/journey/[^>]+)>\s+dv:uses\s+\?start\b")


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
    """Each query with its expected file, every problem that would stop it running, and warnings."""
    problems, warnings, pairs = check_templates(), [], []
    ids, journeys = node_ids(), journey_uses()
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
            selected = [str(v) for v in query.algebra.get("PV", [])]
            if "answer" not in selected:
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
            starts = expected.starts()
            if any(e.via is not None for e in expected.pairs()) and "via" not in selected:
                problems.append(f"{where}.rq: the expected file names a via label, but the query selects no ?via")
            if any(e.start is not None for e in expected.pairs()):
                if "start" not in selected:
                    problems.append(f"{where}.rq: the expected file names a start, but the query selects no ?start")
                for e in expected.pairs():
                    if e.start is not None and e.start not in starts:
                        problems.append(f"{where}.expected.yaml: {e.node} names start {e.start}, which is not in `start`")
            for iri in JOURNEY_FILTER.findall(text):
                journey = ex.to_id(iri)
                if not any(s in journeys.get(journey, ()) for s in starts):
                    warnings.append(f"{where}.rq: the journey filter names {journey}, which uses none of the starts, "
                                    "so the filter drops every row")
            for node in [*starts, *map(node_of, expected.must_contain), *map(node_of, expected.must_not_contain)]:
                if node not in ids:
                    problems.append(f"{where}.expected.yaml: no graph node {node}")
            pairs.append((stem, where, query, expected))
    return pairs, problems, warnings


def run(pairs):
    data = ex.Exporter()
    data.run([(yaml.safe_load(p.read_text())["prefix"], models.load(yaml.safe_load(p.read_text())))
              for p in models.graph_paths()])
    results = []
    for stem, where, query, expected in pairs:
        t = time.time()
        got, got_rows = set(), set()
        for row in data.g.query(query):
            value = row.answer if hasattr(row, "answer") else None
            if value is not None and str(value).startswith(ex.BASE + "/"):
                got.add(ex.to_id(value))
                via = row.via if "via" in row.labels else None
                start = row.start if "start" in row.labels else None
                got_rows.add((ex.to_id(value), None if via is None else str(via),
                              ex.to_id(start) if start is not None and str(start).startswith(ex.BASE + "/") else None))
        missing = sorted(label(e) for e in expected.must_contain if not found(e, got, got_rows))
        unwanted = sorted(label(e) for e in expected.must_not_contain if found(e, got, got_rows))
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
    pairs, problems, warnings = load_pairs(set(args))
    for warning in warnings:
        print(f"warning: {warning}")
    for problem in problems:
        print(f"error: {problem}")
    if "--check-files" in sys.argv:
        print(f"{len(pairs)} competency queries can run; {len(warnings)} warning(s), {len(problems)} problem(s)")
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
