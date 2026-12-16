---
id: tech:catalog/contract/decision-input-to-standards
status: accepted
steward: tech:role/reference-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/decision-input-to-standards
graph_nodes: [tech:capability/decision-input-to-standards]
sources:
  - tech:catalog/capability/decision-input-to-standards
  - tech:catalog/specification/decision-input-to-standards
  - tech:catalog/contract/standards-proposal-drafting
  - tech:catalog/capability/technical-risk-reporting
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 2)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 3)
---

# Decision input to standards: capability contract

Promises Technical standards that the recorded architecture decisions flagged as recurring or significant reach it as input for drafting, and promises every team that the input proposes no standard, binds nobody and changes no recorded decision. Written for `tech:journey/technical-standard-proposal`, stage 1; the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Recorded architecture decisions | Architecture decisions in a decision record, each linked to the business decision it implements or marked "no business decision" with a reason | Architecture decision practice (ADRs), the Technical Team's own records | no (the record may name who decided; the input does not need it) | always |
| Shared Product Team decision records | Architecture decisions a Product Team has chosen to share | The Product Team (Product engineering), on the context-map row "Architecture decision records the team chooses to share" (steward survey, Architecture & Standards 2) | no | conditional: only when shared |
| *Proposed.* What makes a decision recurring or significant | The criterion for flagging a decision as input | Open: none recorded (entry, open question 1) | no | Open |
| *Proposed.* The Reference architect's review | That the input passed on since the last review has been looked at | Reference architect (`tech:role/reference-architect`) | no | afterwards, never before input is passed on |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Input to standards | Which recorded decisions are flagged, and why, each marked linked or unlinked (*Proposed:* shape beyond the mark; entry, open question 3) | Technical standards (Standards proposer), on the row "decisions: Decisions inform standards" | no |

## Preconditions

1. For input to be passed on: each decision it rests on is in a decision record (scenario "A decision that is not recorded is not passed on"; graph description "recorded decisions").
2. *Proposed.* For a decision to be flagged as recurring or significant: Open (entry, open question 1). Nothing is flagged on an assumed criterion.
3. For a Product Team's recorded decisions to be read: the team has shared them (scenario "A Product Team's records are read only when the team shares them"; steward survey, Architecture & Standards 2).
4. For input to be read or reviewed: it has been passed on (guarantee 1).

## Guarantees

1. Flagged recorded decisions reach Technical standards as input, and the Standards proposer can see which recorded decisions each input rests on ("Flagged recorded decisions reach Technical standards as input").
2. Input proposes no standard to Standards, binds no team, and changes no recorded architecture decision ("Input to standards proposes nothing and binds no team"; Technical domain map, Decisions from review "Who approves technical standards?"; scope decision "Architecture & platform services").
3. *Proposed.* Input is passed on without waiting for a person, and every input passed on since the last review is in the Reference architect's next review ("Input is passed on without waiting for a person and reviewed afterwards"; graph mode and mode reason, candidate).
4. Nothing is passed on as a recorded decision that is not in a decision record ("A decision that is not recorded is not passed on").
5. A decision marked "no business decision" may be passed on, and the input marks it as unlinked with the reason ("A decision with no business decision may still go, marked as unlinked"; steward survey, Architecture & Standards 3).
6. No Product Team record is read unless the team has shared it ("A Product Team's records are read only when the team shares them"; steward survey, Architecture & Standards 2).

Not promised, because nothing recorded supports it: that a standard is drafted from any input; when input is passed on; what follows when the review finds input wrong (entry, open question 4).

## Error behaviour

New codes are reported in the run notes; the others exist in a team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A decision put forward as input is not in a decision record | `tech.not-found.recorded-decision-not-found` | Nothing is passed on for it (guarantee 4) | Has the decision recorded first, with the ADR method |
| *Proposed.* Input is asked for or reviewed and none exists | `tech.not-found.decision-input-not-found` | Nothing is returned | Checks which input is meant |
| Input is to be treated as a proposed standard, sent to Standards, or applied to a team | `tech.declined.decision-input-is-not-a-proposal` | Nothing is proposed and nothing binds (guarantee 2) | Takes it to Standards proposal drafting |
| *Proposed.* A decision is to be flagged and no criterion for recurring or significant is set | `tech.undecided.decision-input-criteria-not-defined` | Nothing is flagged on an assumed criterion | Stops and raises the open question (entry, open question 1) |
| A Product Team's recorded decision is put forward and the team has not shared it | `tech.not-found.recorded-decision-not-found` | None of that team's records is read (guarantee 6) | The Product Team decides whether to share it |
| *Proposed.* The review afterwards finds input wrong and no rule says what follows | `tech.undecided.decision-input-found-wrong-at-review` | The input stays as passed on; nothing is withdrawn on an assumption | Stops and raises the open question (entry, open question 4) |

## Rules enforced

- "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map; no catalog entry): guarantee 2, `tech.declined.decision-input-is-not-a-proposal`.
- No catalog policy or invariant. Guarantee 3 rests on a `@proposed` scenario and the graph's candidate mode.

## Related capabilities

Edges to other capabilities of `tech:journey/technical-standard-proposal`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| *Proposed.* Decision input to standards | precedes | Standards proposal drafting (`tech:capability/standards-proposal-drafting`) | Stage 1 before stage 2; recorded decisions reach Technical standards on the row "decisions: Decisions inform standards" and are an input of drafting "when the draft starts from them" (`tech:catalog/contract/standards-proposal-drafting`, Inputs). Not `requires`: a draft may start from a proven pattern instead |

No edge to Pattern catalog curation (same stage): no source shows either giving the other anything.

## Links

- Capability entry: [`../capabilities/decision-input-to-standards.md`](../capabilities/decision-input-to-standards.md)
- Specification: [`../specifications/decision-input-to-standards.feature`](../specifications/decision-input-to-standards.feature)
- Rules: none in a catalog.
- Decisions: Technical domain map, Decisions from review, "Who approves technical standards?"
- Cross-domain contracts it relies on: none yet. The row "decisions" is inside Architecture & Standards (shared kernel). The row "Architecture decision records the team chooses to share" carries a Product Team's shared records (Architecture & Standards 2); no cross-domain contract is written for it.

## Open questions

1. What makes a decision recurring or significant (entry, open question 1): precondition 2.
2. Decided: whose records are read (Architecture & Standards 2). The row is in both context maps; how a Product Team shares, and its cross-domain contract, are not recorded.
3. What the input holds (entry, open question 3).
4. What follows a review that finds input wrong (entry, open question 4).
5. Guarantee 3 rests on a `@proposed` scenario.
