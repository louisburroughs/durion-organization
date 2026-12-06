---
id: tech:catalog/contract/business-decision-traceability
status: draft
steward: TBD
version: 0.1.0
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
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - guidelines/product-ontology/03-knowledge-authority.md
  - guidelines/product-ontology/README.md
---

# Business decision traceability: capability contract

Promises that a recorded architecture decision held in Architecture decision practice (ADRs) carries a link that resolves to the recorded business decision it implements, made without waiting for a person and reviewed afterwards by sample; and promises every team that a link changes, approves or rejects neither decision and binds nobody. Written for `tech:journey/architecture-decision-recording`, stage 3; the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A recorded architecture decision | An architecture decision in an architecture decision record, naming the business decision it implements where it implements one | Architecture decision practice (ADRs), the Technical Team's own records. A Product Team's records: Open (entry, open question 1) | no (the record may name who decided; the link does not need it) | always |
| The recorded business decision | The business decision the architecture decision carries out, where it is recorded | Open: what counts as its record is not defined (entry, open question 2) | no | always |
| The Reference architect's review | That a sample of the links made since the last review has been looked at | Reference architect (`tech:role/reference-architect`) | no | afterwards, never before a link is made |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Decision link | That an architecture decision record implements a named, recorded business decision, and that the link resolves | Held in Architecture decision practice (ADRs); readable in Technical standards (same domain, shared kernel) | no |
| Not-linked report | Which architecture decision records carry no link that resolves | Reference architect; Specification practice coach (`tech:role/specification-practice-coach`) | no |

## Preconditions

1. For a link to be made: the architecture decision is in an architecture decision record held in Architecture decision practice (ADRs) (scenario "A recorded architecture decision is linked to the business decision it implements"; graph description "each recorded architecture decision").
2. For a link to be kept: the business decision it points to is recorded and can be found (scenario "A link to a business decision that cannot be found is not kept"). What counts as that record: Open (entry, open question 2).
3. For a Product Team's architecture decision to be linked here: Open (entry, open question 1). None is read on an assumed route.
4. For an architecture decision that implements no business decision, or whose business decision is not recorded: Open (entry, open question 3).
5. For a link to be read or reviewed: it has been made (guarantee 1).

## Guarantees

1. A linked architecture decision record carries a link that resolves to the recorded business decision it implements, and the Reference architect can follow it from one record to the other ("A recorded architecture decision is linked to the business decision it implements"; guide 3 and rule 10, *Established*).
2. A link changes, approves or rejects neither the architecture decision nor the business decision, and binds no team ("A link changes neither decision and binds no team"; Technical domain map, scope decision "Architecture & platform services" and Decisions from review "Who approves technical standards?").
3. No link is kept to a business decision that cannot be found; the architecture decision is reported as not linked ("A link to a business decision that cannot be found is not kept"; graph mode reason "link checks in code").
4. Links are made without waiting for a person, and a sample of the links made since the last review is in the Reference architect's next review ("Links are made without waiting for a person and a sample is reviewed afterwards"; graph mode and mode reason, candidate).
5. The absence of a DDR is never treated as a fault in a team's records (entry, Exceptions; guide 3 and rule 12, DDRs *Proposed*).

Not promised, because nothing recorded supports it: that a Product Team's architecture decisions are linked (entry, open question 1); how large the sample is (open question 5); what follows a review that finds a link wrong (open question 6).

## Error behaviour

New codes are reported in the run notes; the others exist in a team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A decision to be linked is not in an architecture decision record | `tech.not-found.architecture-decision-record-not-found` | Nothing is linked (precondition 1) | Has the decision recorded first, with the ADR method |
| The business decision named cannot be found where it should be recorded | `tech.not-found.business-decision-not-found` | No link is kept; the architecture decision is reported as not linked (guarantee 3) | Has the recording team name the business decision, or record it |
| A link is asked for and none exists | `tech.not-found.decision-link-not-found` | Nothing is returned | Checks which architecture decision is meant, or has it linked |
| A link is to be used to change, approve or reject either decision, or to bind a team | `tech.declined.decision-link-changes-no-decision` | Nothing is changed and nothing binds (guarantee 2) | The team decides its own; Technical standards and Standards for anything binding |
| A Product Team's architecture decision is to be linked and no row carries its records into the Technical Team | `tech.undecided.product-team-decision-records-route` | None of that team's records is read | Stops and raises the open question (entry, open question 1) |
| A business decision is to be linked and nothing says what counts as its record | `tech.undecided.business-decision-record-not-defined` | No link is made on an assumed kind of record | Stops and raises the open question (entry, open question 2) |
| An architecture decision implements no business decision, or none is recorded for it | `tech.undecided.adr-without-business-decision` | The architecture decision stays unlinked; nothing is invented to link it to | Stops and raises the open question (entry, open question 3) |
| The review afterwards finds a link wrong and no rule says what follows | `tech.undecided.decision-link-found-wrong-at-review` | The link stays as made; nothing is withdrawn on an assumption | Stops and raises the open question (entry, open question 6) |

## Rules enforced

- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`: guarantee 2, by analogy (entry, open question 8).
- "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map; no catalog entry): guarantee 2, `tech.declined.decision-link-changes-no-decision`.
- Guidelines rule 10 (*Established*) and rule 12 (*Proposed*): guarantees 1 and 5. No Technical Team catalog entry states them.

## Related capabilities

Edges to other capabilities of `tech:journey/architecture-decision-recording`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/model-decision-record` | precedes | Business decision traceability | Stage 2 ("Recording of the decision by the team") before stage 3. Not `requires`: the stage's gap says the capability may record model decisions rather than architecture decisions, so it is not shown to produce the record precondition 1 needs |
| Business decision traceability | precedes | `tech:capability/decision-input-to-standards` | Stage 3 before stage 4; its entry starts on "an architecture decision has been recorded and linked to its business decision". Not `requires`: its precondition 1 asks only that the decision be recorded |

No edge to *ADR method and templates* (stage 1) or *ADR and DDR practice* (stage 1): the method sets how a link is recorded, but a link can be checked against guide 3 without an adopted method, and where ADR practice sits is not settled.

## Links

- Capability entry: [`../capabilities/business-decision-traceability.md`](../capabilities/business-decision-traceability.md)
- Specification: [`../specifications/business-decision-traceability.feature`](../specifications/business-decision-traceability.feature)
- Rules: [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md)
- Decisions: Technical domain map, scope decision "Architecture & platform services", Decisions from review "Who approves technical standards?"; guidelines rule 10 (*Established*).
- Cross-domain contracts it relies on: none. No context-map row carries decision records or links across a domain boundary from Architecture decision practice (ADRs).

## Open questions

1. Whose architecture decisions are linked (entry, open question 1): precondition 3.
2. What counts as the record of a business decision (entry, open question 2): precondition 2 and the second input.
3. An architecture decision with no business decision (entry, open question 3): precondition 4.
4. How large the sampled review is, and what follows a review that finds a link wrong (entry, open questions 5 and 6).
5. Guarantees 1 to 5 rest on the graph's candidate description and mode, draft domain and context maps, guidelines not shown to be approved and a draft policy applied by analogy; none is ratified.
