---
id: tech:catalog/contract/business-decision-traceability
status: accepted
steward: tech:role/reference-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/business-decision-traceability
graph_nodes: [tech:capability/business-decision-traceability]
sources:
  - tech:catalog/capability/business-decision-traceability
  - tech:catalog/specification/business-decision-traceability
  - tech:catalog/capability/adr-method-and-templates
  - tech:catalog/capability/decision-input-to-standards
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - pt:catalog/contract/architecture-and-framework-selection
  - tech:catalog/policy/engineering-principles-ai
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - guidelines/product-ontology/03-knowledge-authority.md
  - guidelines/product-ontology/README.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 2)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 3)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 10)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-49)
---

# Business decision traceability: capability contract

Promises that a recorded architecture decision held in Architecture decision practice (ADRs) carries a link that resolves to the recorded business decision it implements, made without waiting for a person and reviewed afterwards by sample; and promises every team that a link changes, approves or rejects neither decision and binds nobody. Written for `tech:journey/architecture-decision-recording`, stage 3; the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A recorded architecture decision | An architecture decision in an architecture decision record, naming the business decision it implements where it implements one, or the reason it implements none | Architecture decision practice (ADRs), the Technical Team's own records only (steward survey, Architecture & Standards 2) | no (the record may name who decided; the link does not need it) | always |
| The recorded business decision | The business decision the architecture decision carries out, in any record with a stable id: a domain map's Decisions from review row, a team decision record or a DDR (steward survey, Architecture & Standards 1) | Where it is recorded (a domain map, a team's decision records, a product's `decisions/`) | no | where the architecture decision implements one |
| *Proposed.* The Reference architect's review | That a sample of the links made since the last review has been looked at | Reference architect (`tech:role/reference-architect`) | no | afterwards, never before a link is made |
| The reason for a "no business decision" mark | Why the architecture decision implements no recorded business decision | Reference architect (`tech:role/reference-architect`), who always writes it from what the recording team tells it (The Board, R-49, third open register) | no | when the decision implements no business decision |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Decision link | That an architecture decision record implements a named, recorded business decision, and that the link resolves | Held in Architecture decision practice (ADRs); *Proposed:* readable in Technical standards (same domain, shared kernel) | no |
| Not-linked report | Which architecture decision records carry no link that resolves | *Proposed:* Reference architect; Specification practice coach (`tech:role/specification-practice-coach`) | no |
| "No business decision" mark | That an architecture decision implements no recorded business decision, with the reason; the decision may go to standards marked as unlinked | Held in Architecture decision practice (ADRs); readable by Decision input to standards (same domain, shared kernel) | no |

## Preconditions

1. For a link to be made: the architecture decision is in an architecture decision record of the Technical Team held in Architecture decision practice (ADRs) (scenario "A recorded architecture decision is linked to the business decision it implements"; graph description "each recorded architecture decision").
2. For a link to be kept: the business decision it points to is recorded with a stable id, in a domain map's Decisions from review row, a team decision record or a DDR, and can be found (scenarios "A link may point to any recorded decision with a stable id", "A link to a business decision that cannot be found is not kept"; steward survey, Architecture & Standards 1).
3. A Product Team's architecture decision is not linked here; the Product Team links its own (scenario "A Product Team's architecture decision is not linked here"; steward survey, Architecture & Standards 2).
4. For an architecture decision to be marked "no business decision": it implements no recorded business decision, and a reason is given, written by the Reference architect from what the team tells it (R-49) (scenario "An architecture decision that implements no business decision is marked, not returned"; steward survey, Architecture & Standards 3).
5. For a link to be read or reviewed: it has been made (guarantee 1).

## Guarantees

1. A linked architecture decision record carries a link that resolves to the recorded business decision it implements, and the Reference architect can follow it from one record to the other ("A recorded architecture decision is linked to the business decision it implements"; guide 3 and rule 10, *Established*).
2. A link changes, approves or rejects neither the architecture decision nor the business decision, and binds no team ("A link changes neither decision and binds no team"; Technical domain map, scope decision "Architecture & platform services" and Decisions from review "Who approves technical standards?").
3. No link is kept to a business decision that cannot be found; the architecture decision is reported as not linked ("A link to a business decision that cannot be found is not kept"; graph mode reason "link checks in code").
4. *Proposed.* Links are made without waiting for a person, and a sample of the links made since the last review is in the Reference architect's next review ("Links are made without waiting for a person and a sample is reviewed afterwards"; graph mode and mode reason, candidate).
5. The absence of a DDR is never treated as a fault in a team's records ("A DDR is not required for a link"; guide 3 and rule 12, DDRs *Proposed*; steward survey, Architecture & Standards 1).
6. An architecture decision that implements no recorded business decision stays recorded, marked "no business decision" with a reason; it is not returned to the recording team, and may still go to standards marked as unlinked ("An architecture decision that implements no business decision is marked, not returned"; steward survey, Architecture & Standards 3). The reason is the one the Reference architect wrote from what the recording team told it; no AI agent writes it (The Board, R-49).

Not promised: that a Product Team's architecture decisions are linked (decided not to be; steward survey, Architecture & Standards 2); how large the sample is (open question 5); what follows a review that finds a link wrong (open question 6).

## Error behaviour

New codes are reported in the run notes; the others exist in a team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A decision to be linked is not in an architecture decision record | `tech.not-found.architecture-decision-record-not-found` | Nothing is linked (precondition 1) | Has the decision recorded first, with the ADR method |
| The business decision named cannot be found where it should be recorded | `tech.not-found.business-decision-not-found` | No link is kept; the architecture decision is reported as not linked (guarantee 3) | Has the recording team name the business decision, or record it |
| *Proposed.* A link is asked for and none exists | `tech.not-found.decision-link-not-found` | Nothing is returned | Checks which architecture decision is meant, or has it linked |
| A link is to be used to change, approve or reject either decision, or to bind a team | `tech.declined.decision-link-changes-no-decision` | Nothing is changed and nothing binds (guarantee 2) | The team decides its own; Technical standards and Standards for anything binding |
| A Product Team's architecture decision is put forward for linking here | `tech.not-found.architecture-decision-record-not-found` | Nothing is linked; no Product Team record is read (precondition 3) | The Product Team links its own decision; it may share its records with Decision input to standards |
| The business decision is named with no stable id (free text only) | `tech.not-found.business-decision-not-found` | No link is kept; the architecture decision is reported as not linked (precondition 2) | Has the recording team name the record by its id |
| *Proposed.* An architecture decision is to be marked "no business decision" with no reason | `tech.not-found.architecture-decision-record-not-found` | Nothing is marked (precondition 4) | Gives the reason in the record |
| *Proposed.* The review afterwards finds a link wrong and no rule says what follows | `tech.undecided.decision-link-found-wrong-at-review` | The link stays as made; nothing is withdrawn on an assumption | Stops and raises the open question (entry, open question 6) |

## Rules enforced

- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`: guarantee 2, by analogy (entry, open question 8).
- "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map; no catalog entry): guarantee 2, `tech.declined.decision-link-changes-no-decision`.
- Guidelines rule 10 (*Established*) and rule 12 (*Proposed*): guarantees 1 and 5. No Technical Team catalog entry states them.
- [`tech:catalog/policy/engineering-principles-ai`](../policies/engineering-principles-ai.md), EP-AI-10 (accepted, The Board, 15 December 2026). Which guarantee it backs is open.

## Related capabilities

Edges to other capabilities of `tech:journey/architecture-decision-recording`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| *Proposed.* `pt:capability/model-decision-record` | precedes | Business decision traceability | Stage 2 ("Recording of the decision by the team") before stage 3. Not `requires`: the stage's gap says the capability may record model decisions rather than architecture decisions, so it is not shown to produce the record precondition 1 needs |
| *Proposed.* Business decision traceability | precedes | `tech:capability/decision-input-to-standards` | Stage 3 before stage 4; its entry starts on "an architecture decision has been recorded and linked to its business decision". Not `requires`: its precondition 1 asks only that the decision be recorded, and a decision with no business decision may still go to standards marked as unlinked (steward survey, Architecture & Standards 3) |

No edge to *ADR method and templates* (stage 1) or *ADR and DDR practice* (stage 1): the method sets how a link is recorded, but a link can be checked against guide 3 without an adopted method. Where ADR practice sits is settled (Architecture decision practice (ADRs); DDR practice in Specification & contract methods, with an agreed link; Knowledge Engineering 10), and that settles no edge here.

## Links

- Capability entry: [`../capabilities/business-decision-traceability.md`](../capabilities/business-decision-traceability.md)
- Specification: [`../specifications/business-decision-traceability.feature`](../specifications/business-decision-traceability.feature)
- Rules: [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md)
- Decisions: Technical domain map, scope decision "Architecture & platform services", Decisions from review "Who approves technical standards?"; steward survey decisions, Architecture & Standards 1, 2 and 3 (`decisions-steward-survey.md`); guidelines rule 10 (*Established*).
- Cross-domain contracts it relies on: none. No context-map row carries decision records or links across a domain boundary from Architecture decision practice (ADRs).

## Open questions

1. Decided: whose architecture decisions are linked (Architecture & Standards 2), what counts as the record of a business decision (Architecture & Standards 1), and an architecture decision with no business decision (Architecture & Standards 3). Who writes the "no business decision" reason: decided, the Reference architect always writes it from what the team tells it (The Board, R-49, third open register, 10 December 2026; entry, open question 3).
2. How large the sampled review is, and what follows a review that finds a link wrong (entry, open questions 5 and 6).
3. Guarantee 4 rests on a `@proposed` scenario; guarantee 2 applies the accountability policy by analogy (entry, open question 8).
