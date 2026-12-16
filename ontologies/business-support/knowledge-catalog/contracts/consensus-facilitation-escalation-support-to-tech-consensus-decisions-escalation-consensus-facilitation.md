---
id: bss:catalog/contract/consensus-facilitation-escalation-support-to-tech-consensus-decisions-escalation-consensus-facilitation
status: accepted
steward: bss:role/consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/consensus-facilitation-escalation-support
  to: tech:subdomain/consensus-decisions-escalation
  carries: "Consensus facilitation when the Technical Team's own consensus fails on any matter"
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/technical/domain-models/context-map.md]
graph_nodes: [bss:subdomain/consensus-facilitation-escalation-support, tech:subdomain/consensus-decisions-escalation]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/technical/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, bss:catalog/capability/consensus-facilitation, bss:catalog/contract/consensus-facilitation, bss:catalog/specification/consensus-facilitation, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 1), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 2), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 4), ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-042, P-17), ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3), ontologies/business-support/domain-models/decisions-steward-survey.md (bss4-064)]
---

# Consensus facilitation & escalation support to the Technical Team's Consensus decisions & escalation, consensus facilitation: cross-domain contract

Promises the Technical Team consensus facilitation when its own consensus fails on any matter (hiring, a research agenda and every other), at its request, and a notice when Business Support's help has ended. Nothing said and no outcome crosses. Written for the third open register (bss3-042).

## Context-map link realized

- Business Support context map, section 4, Technical Team: "Consensus facilitation & escalation support | Consensus facilitation when the Technical Team's own consensus fails on any matter (hiring, a research agenda and every other) | Two-way" (`ontologies/business-support/domain-models/context-map.md`).
- Technical context map, Business Support Team: "Consensus decisions & escalation | Consensus facilitation when the team cannot reach consensus, on any matter | Two-way" (`ontologies/technical/domain-models/context-map.md`).

The two maps agree in meaning. Neither names "help has ended"; it is what the row's way back carries (bss3-042).

## Owner

Consensus facilitation & escalation support (Business Support Team, Coaching & Advice) owns the facilitation service and the meaning of "help has ended". Consensus decisions & escalation (Technical Team) is its customer and owns the decision, its record and any escalation.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The facilitated discussion | The facilitation itself, by a person | no | When the team asks |
| That the help has ended | Event `bss:event/consensus-facilitation/help-ended` (*Proposed:* emitted by `bss:operation/consensus-facilitation/record-help-ended`): the request reference and the fact that help has ended; never what was said, and never whether the team reached consensus | no | When Business Support's help with the request has ended |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Request for consensus facilitation | That the team, or any one member, wants help reaching consensus, made by a person through Service request intake (steward survey, Coaching & Advice 3 and 4) | no | To start |
| The matter to decide | The question as the team words it; it stays the team's | depends on the matter | To start |

## Permitted interactions

This is a **service the team requests**, never an approval gate. "Help has ended" is never a precondition of the team's own decision.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Consensus decisions & escalation (Technical Team) | Ask for facilitation, or not; close its record of the request when "help has ended" arrives (its own `consumes`); send an unresolved matter to the Management Team for a decision through its own Consensus facilitator (The Board, E-0 to E-3) | Ask what was said or whether consensus was reached; ask Business Support to decide, send or approve an escalation |
| Consensus facilitation & escalation support | Facilitate; report that help has ended; on escalation, tell the Management Team which steps were taken | Decide the matter; record an outcome; pass on what was said; test how stuck the team is before it escalates (The Board, P-17) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Consensus facilitation | Business Support | `bss:term/consensus-facilitation`; the entry is to be widened from hiring to every matter a team cannot settle by consensus (Coaching & Advice 1; fourth open register, bss4-064) |
| Facilitated discussion | Business Support | `bss:term/facilitated-discussion` (bss4-064) |
| Confidentiality wall | Business Support | `bss:term/confidentiality-wall` (bss4-064) |
| Help has ended | Business Support | `bss:term/help-has-ended`; says nothing about the outcome (bss4-064; bss5-019) |
| Steps already taken | Business Support; Technical | Both glossaries hold it |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* "Help has ended" or a facilitation is asked for when no request was made | `bss.not-ready.consensus-facilitation-not-requested` | Asks, or decides without facilitation |
| The facilitator is asked to decide the matter | `bss.declined.facilitator-does-not-decide` | Goes on seeking consensus |
| Anyone asks what was said or whether consensus was reached | `bss.not-permitted.coaching-content-behind-confidentiality-wall` | On escalation, the Management Team asks for the steps already taken |

## Links

- Capability contracts on each side: [`consensus-facilitation.md`](consensus-facilitation.md); Technical Team side: the escalation-to-management tool design, [`escalation-to-management.yaml`](../../../technical/tools/operations/escalation-to-management.yaml).
- Specification: [`../specifications/consensus-facilitation.feature`](../specifications/consensus-facilitation.feature)
- Rules: [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md)

## Open questions

1. *Closed (tech4-045):* `tech:operation/escalation-to-management/record-facilitation-request-closed` consumes `help-ended`.
2. The consensus facilitation contract was written for a Product Team; where the Technical Team's use differs is not covered (consensus facilitation entry, open question 7).
