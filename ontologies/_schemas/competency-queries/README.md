---
id: tech:schema/competency-queries
status: draft
owner: Technical Team (Knowledge Engineering)
version: 0.3.0
sources:
  - ontologies/technical/domain-models/reviews/semantic-tooling.md
---

# Competency queries

A **competency question** is a question the ontology must be able to answer (guide 6; how-to step 20). A **competency query** is the same question written as a SPARQL query (a query language for graphs), so a script can ask the graph and compare the result with the answer already recorded. It covers only the questions the graph alone can answer: kinds *dependency*, *impact* and *placement*. Questions of kind *exception* and *hand-over* are answered from contract text and stay read by an agent.

This format is a Technical Team proposal (wave 7 of the semantic-tooling migration, `ontologies/technical/domain-models/reviews/semantic-tooling.md`), not an approved standard. Knowledge Engineering writes the templates and reviews each query; the domain agent that owns a question writes its query and expected answer (The Board, M1 (a), 11 December 2026).

## Where the files live

Beside the questions, in each team's `domain-models/competency-queries/`:

- `<question id>.rq`: the query.
- `<question id>.expected.yaml`: the expected answer.

The question in `competency-questions.md` gets one pointer line and nothing else:

```markdown
- **Query:** [competency-queries/<id>.rq](competency-queries/<id>.rq)
```

## The templates

Start from one of the four templates in this folder. Each returns one node per row in the variable `?answer`. The variable `?via` holds a label for the edge that found the node. The runner reads `?via` only where the expected file asks for a label (see below), so spell the labels exactly as in the last column.

| Template | Asks | Follows | Fill in | `?via` labels |
| --- | --- | --- | --- | --- |
| [`dependency.rq`](dependency.rq) | What must come before a capability | its outgoing `requires`; incoming `precedes`; optionally incoming `triggers` | `{{start}}`: the capability | `requires`, `precedes`, `triggered by` |
| [`reverse-dependency.rq`](reverse-dependency.rq) | What depends on a capability | incoming `requires`; its outgoing `precedes`; optionally its outgoing `triggers`; optionally kept where a journey `uses` it | `{{start}}`: the capability; `{{journey}}`: the journey | `required by`, `comes before`, `triggers` |
| [`impact.rq`](impact.rq) | What a rule change touches in a journey | incoming `governed_by`, optionally through a slot (`is_a`), kept where the journey `uses` it; optionally the governed nodes' documents (`documented_by`) and the terms that relate to the rule (`relates_to` from a `Concept`) | `{{start}}`: the rule; `{{journey}}`: the journey | `governed_by`, `is_a slot`, `documented_by`, `term` |
| [`placement.rq`](placement.rq) | Where a capability sits and who is accountable | `part_of` up to the domain; `owned_by`; optionally contributing roles (`relates_to`) and the roles a journey stage lists | `{{start}}`: the capability; with stage roles, `{{journey}}` and `{{stage}}` (a number) | `part_of`, `owned_by`, `contributes`, `stage role` |

A custom query sets its own labels; give them in the expected file's `note`.

To fill one in:

1. Copy the template to `<question id>.rq`.
2. Replace each placeholder with the node's full IRI in angle brackets. A node id `<prefix>:<rest>` becomes `<https://ontology.durion.invalid/<prefix>/<rest>>`, so `pt:journey/member-hiring` becomes `<https://ontology.durion.invalid/pt/journey/member-hiring>`. `{{start}}` sits inside `VALUES ?start { }`, so a question that starts from several nodes lists their IRIs there, separated by spaces, and keeps the template; the expected file's `start` is then a list of the same node ids. `{{stage}}` is a plain number.
3. Remove each optional block the question does not need, with its marker comments. No `{{...}}` may be left.

**Avoid a weak match.** The runner checks only that the result contains `must_contain`, so the longer the result, the less a match proves. Keep each query as narrow as the question: a bounded path rather than `+`, a journey or domain filter where the question names one. Where the recorded answer gives a closed list ("governed by it: ..."), say in the `note` how many rows the query returned on the pilot, so a later rise shows. List in `must_not_contain` only nodes the query could reach; a node it never follows is excluded whatever the graph says, so the check proves nothing.

The data is the RDF export of all four graphs together (`scripts/export_rdf.py`). The runner declares the prefixes `dv:`, `dvp:`, `rdf:`, `rdfs:` and `xsd:`, so a query needs no `PREFIX` lines. An edge's props, such as a journey stage, are on its qualified edge node: `?e dv:from ?a ; dv:edgeType dv:uses ; dv:to ?b ; dvp:stage 2`.

If no template fits, write your own query and say why in one line in the expected file's `note` (`template: custom`). Use plain SPARQL 1.1. Prefer `UNION` of simple patterns to `FILTER NOT EXISTS`, which is slow on large patterns.

## The expected answer

A YAML file:

```yaml
question: pt-hiring-01          # the question id
kind: dependency                # the question's kind
template: dependency            # dependency, reverse-dependency, impact or placement; or custom
start: pt:capability/member-selection-and-hiring   # node id, not IRI (or a list of ids)
must_contain:                   # what the result must include
  - pt:capability/consensus-decision-making         # by any path
  - mgmt:capability/hiring-procedures
  - {node: bss:capability/preliminary-candidate-screening, via: precedes}   # with exactly this label
must_not_contain:               # optional: what the result must not include
  - {node: bss:capability/preliminary-candidate-screening, via: requires}
basis: Answer recorded 4 December 2026   # one line: where the sets come from
note: Optional free text. With template custom, say here in one line why no template fits.
```

- Take the sets from the question's recorded **Answer**, and say so with its date in `basis`.
- `must_contain` lists only what the answer names. The result may hold more; that is not a failure.
- Use `must_not_contain` only where the recorded answer says something is *not* part of the answer.
- Write ids, not IRIs. The runner turns each result IRI back into its id and compares the sets.
- **An entry is a node id or a pair.** A plain node id means the node must (or must not) appear, by any path. A mapping `{node: <id>, via: <label>}` means the node must (or must not) appear with exactly that `?via` label; the labels are in the templates table. Use a pair where the answer turns on *how* a node is reached, for example a capability that comes before another but is not a precondition of it (above: screening comes before selection, by `precedes`, and is not required, by `requires`).
- A query whose expected file uses a pair must select `?via`. If it does not, the files check (`--check-files`) fails.

## What a result means

The runner (`scripts/run_competency_queries.py`) writes a report: for each question, whether the result matched its expected sets.

- **It never changes the recorded result.** "Answered today" is the outcome of a reading test on a known date. A query does not overwrite it. A difference goes to the owning agent, who decides whether the graph, the expected answer or the recorded result is wrong, and records any change with a date.
- **A match on the graph is not a full answer.** Many "partly" results come from the contract side, which a query does not see.
- **It never blocks a release and never fails CI.** The report is information for the owning agents and for the pre-release report.
