---
id: bss:catalog/contract/consensus-facilitation-escalation-support-to-bss-consensus-decisions-escalation-consensus-facilitation
status: accepted
steward: bss:role/consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/consensus-facilitation-escalation-support
  to: bss:subdomain/consensus-decisions-escalation
  carries: "the team's own failed consensus on any matter, for consensus facilitation"
  maps: [ontologies/business-support/domain-models/context-map.md]
graph_nodes: [bss:subdomain/consensus-facilitation-escalation-support, bss:subdomain/consensus-decisions-escalation]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, bss:catalog/capability/consensus-facilitation, bss:catalog/contract/consensus-facilitation, bss:catalog/specification/consensus-facilitation, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 1), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 4), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 6), ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-042, P-17), ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3), ontologies/business-support/domain-models/decisions-steward-survey.md (bss4-064), ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-01, K-02)]
---

# Consensus facilitation & escalation support to the Business Support Team's own Consensus decisions & escalation: cross-domain contract

Promises the Business Support Team, when its own members cannot reach consensus, facilitation by a Coaching & Advice member who is not party to the matter, steps outside the debate and takes no side, and a notice when that help has ended. Nothing said and no outcome crosses. The two subdomains sit in different domains of the same team (Coaching & Advice and Team Management), so only agreed messages cross. Written for the third open register (bss3-042).

## Context-map link realized

- Business Support context map, links between domains: "Consensus decisions & escalation | Consensus facilitation & escalation support | the team's own failed consensus on any matter, for consensus facilitation" (`ontologies/business-support/domain-models/context-map.md`). The row is drawn from Team Management towards Coaching & Advice; "help has ended" is its way back (bss3-042).

## Owner

Consensus facilitation & escalation support (Coaching & Advice) owns the facilitation service and the meaning of "help has ended". Consensus decisions & escalation (Team Management) owns the decision, its record and any escalation.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Facilitation by a member outside the debate | A Coaching & Advice member not party to the matter steps outside the debate and helps the team reach consensus, taking no side (domain map, Decisions from review, 7 December 2026; steward survey, Coaching & Advice 6) | no | When the team asks |
| That the help has ended | Event `bss:event/consensus-facilitation/help-ended` (*Proposed:* emitted by `bss:operation/consensus-facilitation/record-help-ended`): the request reference and the fact that help has ended; never what was said, and never whether the team reached consensus | no | When the help with the request has ended |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Request for facilitation | That the team, or any one member, wants help reaching consensus | no | To start |
| The matter to decide | The question as the team words it; it stays the team's | depends on the matter | To start |

## Permitted interactions

A **service the team requests**, never an approval gate. "Help has ended" is never a precondition of the team's own decision.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Consensus decisions & escalation (Team Management) | Ask for facilitation, or not; close its record of the request when "help has ended" arrives (its own `consumes`); if facilitation does not bring consensus, send the matter to the Management Team for a decision (The Board, E-0 to E-3; the Business Support consensus steward sends it, not the Coaching & Advice facilitator: The Board, K-02) | Ask what was said; ask the facilitating member to decide or to take a side |
| Consensus facilitation & escalation support | Help the team through a member not party to the matter, carrying no message between sides; report that help has ended | Help the team through a member who is party to the matter; decide; record an outcome; pass on what was said; test how stuck the team is before it escalates (The Board, P-17) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Help has ended | Business Support | `bss:term/help-has-ended`; says nothing about the outcome (fourth open register, bss4-064; fifth open register, bss5-019) |
| Facilitation by a member outside the debate (inside the Business Support Team) | none yet | Help to reach consensus only; Business Support still carries no messages between sides (The Board, K-01, 10 December 2026; the 7 December 2026 wording "mediates" is replaced) |
| Consensus facilitation | Business Support | `bss:term/consensus-facilitation`; the entry is to be widened from hiring to every matter a team cannot settle by consensus (Coaching & Advice 1; bss4-064) |
| Facilitated discussion | Business Support | `bss:term/facilitated-discussion` (bss4-064) |
| Confidentiality wall | Business Support | `bss:term/confidentiality-wall` (bss4-064) |
| Neutral go-between | Business Support | `bss:term/neutral-go-between`: what the facilitating member is not; it carries no messages between sides (K-01; bss4-064) |
| Steps already taken | Business Support | `bss:term/steps-already-taken`: what the Management Team asks for on escalation (Error behaviour; bss4-064) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* "Help has ended" or facilitation is asked for when no request was made | `bss.not-ready.consensus-facilitation-not-requested` | Asks, or decides without it |
| The facilitating member is asked to decide the matter | `bss.declined.facilitator-does-not-decide` | Goes on seeking consensus |
| Anyone asks what was said or whether consensus was reached | `bss.not-permitted.coaching-content-behind-confidentiality-wall` | On escalation, the Management Team asks for the steps already taken |

## Links

- Capability contracts on each side: [`consensus-facilitation.md`](consensus-facilitation.md); Team Management side: [`consensus-decision-making.md`](consensus-decision-making.md).
- Specification: [`../specifications/consensus-facilitation.feature`](../specifications/consensus-facilitation.feature)
- Rules: [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md)

## Open questions

1. Settled: the Team Management side consumes it on `bss:operation/consensus-decision-making/record-consensus-outcome`.
2. Closed (The Board, K-02, 10 December 2026; R-07, bss5-074): in the Business Support Team the consensus steward (`bss:role/bss-consensus-steward`) sends an unresolved matter to the Management Team and records its decision; the Coaching & Advice facilitator never sends it.
