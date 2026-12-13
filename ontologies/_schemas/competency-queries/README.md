---
id: tech:schema/competency-queries
status: draft
owner: Technical Team (Knowledge Engineering)
version: 0.9.0
date: 2026-12-13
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
| [`dependency.rq`](dependency.rq) | What must come before a capability | its outgoing `requires`; incoming `precedes`; optionally: incoming `triggers`; `parallel_with` either way; the same edges on the slot it fills (`is_a`); onward, incoming `requires`, outgoing `precedes` and outgoing `triggers`; `requires` one step further; the accountable role (`owned_by`); contributing roles (`relates_to` from an `Actor`); the rules the start is `governed_by`; the journeys that `uses` the start; and a journey filter that keeps only rows whose start and answer the journey both `uses` | `{{start}}`: the capability; with the journey filter, `{{journey}}` | `requires`, `precedes`, `triggered by`, `parallel with`, `slot requires`, `slot precedes`, `required by`, `comes before`, `triggers`, `requires two steps`, `owned_by`, `contributes`, `governs`, `used by journey` |
| [`reverse-dependency.rq`](reverse-dependency.rq) | What depends on a capability | incoming `requires`; its outgoing `precedes`; optionally its outgoing `triggers`, the journeys that `uses` the start, and a filter that keeps rows a journey `uses` | `{{start}}`: the capability; `{{journey}}`: the journey | `required by`, `comes before`, `triggers`, `used by journey` |
| [`impact.rq`](impact.rq) | What a rule change touches in a journey | incoming `governed_by`, optionally through a slot (`is_a`), kept where the journey `uses` it, or only at given stages; optionally the governed nodes' documents (`documented_by`), also for the governed nodes a journey uses at given stages; the terms that relate to the rule (`relates_to` from a `Concept`); the journeys that use a governed node; and the capabilities that `requires` a governed node | `{{start}}`: the rule; `{{journey}}`: the journey; with the stage or stage-documents block, `{{stage}}` | `governed_by`, `is_a slot`, `documented_by`, `term`, `used by journey`, `requires governed` |
| [`placement.rq`](placement.rq) | Where a capability sits, who is accountable, and which rules govern it | `part_of` up to the domain; `owned_by`; optionally contributing roles (`relates_to`), the roles journey stages list, the rules the start (or its slot) is `governed_by`, when the start is a slot, the capabilities that fill it (incoming `is_a`), and the subdomains the start `relates_to` | `{{start}}`: the capability or slot; with stage roles, `{{journey}}` and `{{stage}}` | `part_of`, `owned_by`, `contributes`, `stage role`, `governs`, `slot governs`, `fills slot`, `relates to` |

The dependency template's onward blocks are the reverse-dependency template's edges, with the same labels, so one query can ask what comes before a capability and what follows it. Use `reverse-dependency` when the question asks only what follows. A custom query sets its own labels; give them in the expected file's `note`.

In dependency, the journey filter drops the rows of the owner, contributors, rules and used-by-journey blocks (no journey uses a role, a rule or a journey), so keep it with none of them. In reverse-dependency, the same holds for the used-by-journey block. In impact, the documents, terms and used-by-journey blocks find nodes no journey uses, so keep them only without the journey and stage blocks. To get the documents of the nodes used at given stages, use the stage-documents block instead: it applies the stage filter to the governed node, not to the document, and leaves the `governed_by` rows unfiltered.

**Labels in a custom query.** A `?via` label contains no commas: a comma breaks the YAML flow mapping (`{node: ..., via: ...}`) that an expected file uses for a pair. A label built from the start's id with `STRAFTER` on a path (for example `STRAFTER(STR(?start), "/capability/")`) is empty when a start is of another kind (a policy, an invariant, a journey), and an empty label can still match a plain-id entry; check each start's kind, or write the label by hand.

**Adopted in version 0.9.0** (13 December 2026, The Board's request to finish the runner changes left for later):

- The "no link" form of the expected file. `must_contain` may be empty when `must_not_contain` is filled, so an answer of "there is no such link" can be tested on its own. A file with both lists empty is refused: it tests nothing.
- The check on `kind`. The runner refuses a `kind` other than `dependency`, `impact` or `placement`. The five files that had the question's own wording ("change impact", "dependency and boundary") now give the nearest of the three and quote the wording in the `note`.
- A warning for a journey filter that cannot match. `--check-files` warns when a query keeps only the rows a journey uses (`<journey> dv:uses ?start`) and that journey uses none of the starts, directly or through the slot a start fills. Such a filter drops every row without anyone noticing. It is a warning, not an error, because the question may be about a journey change still to be made.

**Adopted in version 0.8.0** (12 December 2026, The Board's request after batch 4):

- The `?start` column. Every template selects `?start` beside `?answer` and `?via`, and a pair in the expected file may name the start that must reach the node (`{node: ..., via: ..., start: ...}`). A query with several starts can now tell them apart with a template, so it no longer needs to be custom for that reason alone. The custom queries written before this version keep working unchanged; their owners may move them to a template.

**Adopted in version 0.7.0** (12 December 2026, batch 4 review):

- "relates to" in placement: some questions ask which other team's subdomains a capability reaches. It sits in placement, not dependency, because `relates_to` says where a capability reaches, not what it waits for.
- The no-commas rule and the `STRAFTER` note above: both caused faults in this batch.

**Not adopted in version 0.7.0:**

- Declined: a standard "tagged" form that puts the start's name in every template's labels. It would add a third label scheme to migrate away from once the `?start` column exists.
- Later: the `?start` column. It needs a runner change and a new `start:` key in the expected format's pairs. The Board has not asked for it in this batch, so it is put to The Board in the batch write-up. Until then, a query that must tell its starts apart stays custom. (Adopted in version 0.8.0.)

**Adopted in version 0.6.0** (12 December 2026, batch 3 review):

- "fills slot" in placement: a question that starts from a slot can list its fillers with one fixed label. The filler ids already show which slot each one fills.
- "contributes" in dependency: some dependency questions also ask for the contributing roles. The label is the one placement already uses.
- "used by journey" in dependency and reverse-dependency: some questions ask which journeys use the start. The label is the one impact already uses.
- "governs" in dependency: some questions ask for a capability's preconditions and its rules together. The label is the one placement already uses.
- "requires governed" in impact: some questions ask what rests on a node the rule governs.
- "stage documents" in impact: the documents of governed nodes used at given stages. The stage block cannot return them, because no journey uses a document.

**Not adopted** (12 December 2026):

- Declined: a block in impact that returns a team's fillers of the slots the rule governs. The slot block already returns them, labelled `is_a slot`.
- Declined: a `triggers` block in impact. What a governed capability sets off is a reverse-dependency question; ask it from that capability.
- Declined: the start's name inside a label (for example "required by (backup)"). Labels must be fixed for the templates to stay shared. Use the `?start` column when it comes, and a custom query until then.
- Later, needs a runner change: `--check-files` warns when a journey filter names a journey that does not use the start, because such a filter can drop every row without anyone noticing. (Adopted in version 0.9.0.)
- Declined: a block that follows `triggers` one step back from the start and then its preconditions. One question needs it, and a custom query serves it.
- Declined: a rules-only mode for placement, or a separate "rules of a capability" template. Pairs with the label `governs` already pick out the rules from the other rows.
- Later, needs a runner change: a `?start` column, which would say which start a row came from when a query has several. Until then, a match with several starts proves only that one of them reaches each node, so say so in the `note`. (Adopted in version 0.8.0.)
- Later, needs a runner change: an empty `must_contain` when `must_not_contain` is filled, so an answer of "no such edge" can be tested on its own. (Adopted in version 0.9.0.)
- Not done here: an "answered on" date for each question. It belongs to the format of `competency-questions.md`, not to these templates.

To fill one in:

1. Copy the template to `<question id>.rq`.
2. Replace each placeholder with the node's full IRI in angle brackets. A node id `<prefix>:<rest>` becomes `<https://ontology.durion.invalid/<prefix>/<rest>>`, so `pt:journey/member-hiring` becomes `<https://ontology.durion.invalid/pt/journey/member-hiring>`. `{{start}}` sits inside `VALUES ?start { }`, so a question that starts from several nodes lists their IRIs there, separated by spaces, and keeps the template; the expected file's `start` is then a list of the same node ids, and a pair can say which start must reach a node (below). `{{stage}}` sits inside `VALUES ?stageNo { }` and takes one stage number or several, separated by spaces (`5`, or `6 7`).
3. Remove each optional block the question does not need, from its `OPTIONAL BLOCK` line to its `END OPTIONAL BLOCK` line. No `{{...}}` may be left. In impact, keep at most one of the journey and stage blocks.

**Avoid a weak match.** The runner checks only that the result contains `must_contain`, so the longer the result, the less a match proves. Keep each query as narrow as the question: a bounded path rather than `+`, a journey or domain filter where the question names one. Where the recorded answer gives a closed list ("governed by it: ..."), say in the `note` how many rows the query returned on the pilot, so a later rise shows. List in `must_not_contain` only nodes the query could reach; a node it never follows is excluded whatever the graph says, so the check proves nothing.

The data is the RDF export of all four graphs together (`scripts/export_rdf.py`). The runner declares the prefixes `dv:`, `dvp:`, `rdf:`, `rdfs:` and `xsd:`, so a query needs no `PREFIX` lines. An edge's props, such as a journey stage, are on its qualified edge node: `?e dv:from ?a ; dv:edgeType dv:uses ; dv:to ?b ; dvp:stage 2`.

If no template fits, write your own query and say why in one line in the expected file's `note` (`template: custom`). Use plain SPARQL 1.1. Prefer `UNION` of simple patterns to `FILTER NOT EXISTS`, which is slow on large patterns.

## The expected answer

A YAML file:

```yaml
question: pt-hiring-01          # the question id
kind: dependency                # dependency, impact or placement (see below)
template: dependency            # dependency, reverse-dependency, impact or placement; or custom
start: pt:capability/member-selection-and-hiring   # node id, not IRI (or a list of ids)
must_contain:                   # what the result must include (may be empty if must_not_contain is not)
  - pt:capability/consensus-decision-making         # by any path
  - mgmt:capability/hiring-procedures
  - {node: bss:capability/preliminary-candidate-screening, via: precedes}   # with exactly this label
  # with several starts: {node: <id>, via: <label>, start: <one of the start ids>}
must_not_contain:               # optional: what the result must not include
  - {node: bss:capability/preliminary-candidate-screening, via: requires}
basis: Answer recorded 4 December 2026   # one line: where the sets come from
note: Optional free text. With template custom, say here in one line why no template fits.
```

- **`kind` is one of three words:** `dependency`, `impact` or `placement`, the kinds a query can test. If the question's own **Kind** line says something else (for example "change impact" or "dependency and boundary"), write the nearest of the three in `kind` and quote the question's wording in the `note`. The runner refuses any other word (since version 0.9.0).
- Take the sets from the question's recorded **Answer**, and say so with its date in `basis`.
- `must_contain` lists only what the answer names. The result may hold more; that is not a failure.
- Use `must_not_contain` only where the recorded answer says something is *not* part of the answer. Where the whole answer is "there is no such link", leave `must_contain` empty (`must_contain: []`) and list the link in `must_not_contain`.
- **A recorded gap stays in `must_contain`.** Where the answer names a node and its Gap says the graph does not reach it (a missing edge), keep the node in `must_contain`: the run shows it as missing, which is the gap, and the difference disappears when the edge is added. Say so in the `note`.
- **The one exception: questions about what a traversal misses.** Where the question itself asks which nodes a traversal would miss (for example "which capabilities would a `governed_by` check miss?"), the recorded answer is about the graph, and the missed nodes are what the query must *not* return. Put them in `must_not_contain`. Everywhere else, the rule above holds.
- Write ids, not IRIs. The runner turns each result IRI back into its id and compares the sets.
- **An entry is a node id or a pair.** A plain node id means the node must (or must not) appear, by any path. A mapping `{node: <id>, via: <label>}` means the node must (or must not) appear with exactly that `?via` label; the labels are in the templates table. Use a pair where the answer turns on *how* a node is reached, for example a capability that comes before another but is not a precondition of it (above: screening comes before selection, by `precedes`, and is not required, by `requires`).
- Pairs work the same way in `must_contain` and in `must_not_contain`.
- **A pair can name the start.** Where a query has several starts, `{node: <id>, via: <label>, start: <id>}` means the node must (or must not) be reached from exactly that start; `{node: <id>, start: <id>}`, from that start by any link. The start must be one of the ids in `start`. Without `start:`, a pair matches a row from any start, as before.
- A query whose expected file names a `via` must select `?via`, and one whose expected file names a `start` must select `?start`. The templates select both. If a query does not, the files check (`--check-files`) fails; it also fails when a pair's `start` is not in the file's `start`.

## What a result means

The runner (`scripts/run_competency_queries.py`) writes a report: for each question, whether the result matched its expected sets.

- **It never changes the recorded result.** "Answered today" is the outcome of a reading test on a known date. A query does not overwrite it. A difference goes to the owning agent, who decides whether the graph, the expected answer or the recorded result is wrong, and records any change with a date.
- **A match on the graph is not a full answer.** Many "partly" results come from the contract side, which a query does not see.
- **It never blocks a release and never fails CI.** The report is information for the owning agents and for the pre-release report.
