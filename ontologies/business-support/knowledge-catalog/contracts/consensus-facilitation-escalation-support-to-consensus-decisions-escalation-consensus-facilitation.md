---
id: bss:catalog/contract/consensus-facilitation-escalation-support-to-consensus-decisions-escalation-consensus-facilitation
status: accepted
steward: bss:role/consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/consensus-facilitation-escalation-support
  to: pt:subdomain/consensus-decisions-escalation
  carries: "Consensus facilitation on every matter, with a check of the remaining steps; \"help has ended\" back"
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [bss:subdomain/consensus-facilitation-escalation-support, pt:subdomain/consensus-decisions-escalation]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, bss:catalog/capability/consensus-facilitation, bss:catalog/contract/consensus-facilitation, bss:catalog/specification/consensus-facilitation, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 1), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 2), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 4), ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-042, P-17), ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3), ontologies/business-support/domain-models/decisions-steward-survey.md (bss4-064), ontologies/product-team/domain-models/decisions-steward-survey.md (Management 11)]
---

# Consensus facilitation & escalation support to a Product Team's Consensus decisions & escalation, consensus facilitation: cross-domain contract

Promises a Product Team consensus facilitation on any matter, at its request, and a notice when Business Support's help has ended, so that the team's record of the request closes. Nothing said in the facilitation and no outcome crosses. Written for the third open register (bss3-042): one contract per drawn consensus-facilitation row.

## Context-map link realized

- Business Support context map, section 4, Product Teams: "Consensus facilitation & escalation support | Consensus facilitation on every matter, at the request of the team's Consensus decisions & escalation, with a check of the remaining steps; 'help has ended' back | Two-way" (`ontologies/business-support/domain-models/context-map.md`).
- Product Team context map, Business Support Team: "Consensus decisions & escalation | Requests for consensus facilitation on any matter, and for a check of remaining steps; facilitation, and notice that help has ended, back | Two-way" (`ontologies/product-team/domain-models/context-map.md`).

The two maps agree.

## Owner

Consensus facilitation & escalation support (Business Support Team, Coaching & Advice) owns the facilitation service and the meaning of "help has ended". Consensus decisions & escalation (Product Team) is its customer and owns the decision, its record and any escalation. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The facilitated discussion | The facilitation itself, by a person | no | When the team asks |
| That the help has ended | Event `bss:event/consensus-facilitation/help-ended` (*Proposed:* emitted by `bss:operation/consensus-facilitation/record-help-ended`): the request reference and the fact that help has ended; never what was said, and never whether the team reached consensus | no | When Business Support's help with the request has ended |
| The check of the remaining steps | Guidance on which steps remain before escalation (`bss:capability/escalation-readiness-guidance`), offered after a failed facilitation or given when any member asks; guidance, never a condition of escalation (Product Team steward survey, Management 11) | no | After a facilitation has ended without consensus, or when a member asks |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Request for consensus facilitation | That the team, or any one member, wants help reaching consensus; made by a person through the team's own request operation and Service request intake (steward survey, Coaching & Advice 3 and 4) | no | To start |
| The matter to decide | The question as the team words it; it stays the team's | depends on the matter | To start |
| Request for the check of the remaining steps | That the team, or any one member, asks for it | no | To give the check |

## Permitted interactions

This is a **service the team requests**. It is never an approval gate: a team may decide without it, and the event "help has ended" is never a precondition of the team's own decision.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Consensus decisions & escalation (Product Team) | Ask for facilitation, or not; close its record of the request when "help has ended" arrives (its own `consumes`, in the operation that closes the request); send an unresolved matter to the Management Team for a decision through its own Consensus facilitator (The Board, E-0 to E-3) | Ask what was said or whether consensus was reached; ask Business Support to decide, send or approve an escalation |
| Consensus facilitation & escalation support | Facilitate; report that help has ended; on escalation, tell the Management Team which steps were taken (separate contract, `bss:catalog/contract/consensus-facilitation-escalation-support-to-governance-escalation-steps-already-taken`) | Decide the matter; record an outcome; pass on what was said; make facilitation a condition of a decision; test how stuck the team is before it escalates (The Board, P-17: Business Support checks only that facilitation took place) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Consensus facilitation | Business Support | `bss:term/consensus-facilitation`; the entry is to be widened from hiring to every matter a team cannot settle by consensus (Coaching & Advice 1; fourth open register, bss4-064) |
| Facilitated discussion | Business Support | `bss:term/facilitated-discussion` (bss4-064) |
| Help has ended | Business Support | `bss:term/help-has-ended`: Business Support's help with one request has ended; says nothing about the outcome (bss4-064; bss5-019) |
| Confidentiality wall | Business Support | `bss:term/confidentiality-wall` (bss4-064) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* "Help has ended" or a facilitation is asked for when no request was made | `bss.not-ready.consensus-facilitation-not-requested` | Asks, or decides without facilitation |
| The facilitator is asked to decide the matter | `bss.declined.facilitator-does-not-decide` | Goes on seeking consensus |
| The team, or anyone, asks what was said or whether consensus was reached | `bss.not-permitted.coaching-content-behind-confidentiality-wall` | On escalation, the Management Team asks for the steps already taken |

## Links

- Capability contracts on each side: [`consensus-facilitation.md`](consensus-facilitation.md); Product Team side: the contract for `pt:capability/facilitation-and-mediation-requests`, written by the Product Team's agent.
- Specification: [`../specifications/consensus-facilitation.feature`](../specifications/consensus-facilitation.feature)
- Rules: [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md)

## Open questions

1. Settled: the Product Team consumes it in `pt:operation/facilitation-and-mediation-requests/record-help-request-closed` (bss3-042).
2. What intake may record of a request for a confidential service (consensus facilitation contract, open question 6).
