---
id: bss:catalog/contract/consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching
status: accepted
steward: bss:role/consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/consensus-facilitation-escalation-support
  to: mgmt:subdomain/consensus-decisions-escalation
  carries: "Coaching through the Management Team's own deadlocks"
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [bss:subdomain/consensus-facilitation-escalation-support, mgmt:subdomain/consensus-decisions-escalation]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, bss:catalog/capability/consensus-facilitation, bss:catalog/contract/consensus-facilitation, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 2), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 4), ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-042, P-28), ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-1), ontologies/business-support/domain-models/decisions-steward-survey.md (bss4-042), ontologies/business-support/domain-models/decisions-steward-survey.md (bss4-064), ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-038)]
---

# Consensus facilitation & escalation support to the Management Team's Consensus decisions & escalation, coaching through its own deadlocks: cross-domain contract

Promises the Management Team coaching through its own deadlocks, at its request, and a notice when Business Support's help has ended. Nothing said and no outcome crosses. The Management Team's own route is unchanged by The Board's escalation answers: Business Support coaching, then the CEO or the CTO, then the board of directors (E-1). Written for the third open register (bss3-042).

## Context-map link realized

- Business Support context map, section 4, Management Team: "Consensus facilitation & escalation support | Coaching through the Management Team's own deadlocks | Two-way" (`ontologies/business-support/domain-models/context-map.md`).
- Management context map: "Business Support Team | Consensus decisions & escalation | Coaching through the Management Team's own deadlocks | Two-way" (`ontologies/management/domain-models/context-map.md`).

The two maps agree.

## Owner

Consensus facilitation & escalation support (Business Support Team, Coaching & Advice) owns the coaching service and the meaning of "help has ended". Consensus decisions & escalation (Management Team) owns its decisions and any onward referral to the CEO or the CTO.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Coaching through the deadlock | Coaching of the Management Team, by a person, so it can reach its own consensus | no | When the Management Team asks |
| That the help has ended | Event `bss:event/consensus-facilitation/help-ended` (*Proposed:* emitted by `bss:operation/consensus-facilitation/record-help-ended`): the request reference and the fact that help has ended; never what was said, and never whether the team reached consensus | no | When Business Support's help with the request has ended |
| The steps already taken (process history) | The named steps about which Business Support holds a fact (coaching through the deadlock took place; conflict coaching took place), from `bss:operation/escalation-process-history/issue-steps-already-taken`, to the Management Team's Consensus facilitator for the referral to the CEO or the CTO; never what was said and never whether consensus was reached (fourth open register, bss4-042) | no personal data beyond the fact that named steps took place | On request, at the referral to the CEO or the CTO: when `mgmt:event/own-deadlock-handling/steps-already-taken-requested` arrives from `mgmt:operation/own-deadlock-handling/request-steps-already-taken` (fifth open register, mgmt5-038) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Request for coaching through a deadlock | That the Management Team, or any one member, wants help | no | To start |
| The matter | The question as the team words it; it stays the team's | depends on the matter | To start |
| Request for the steps already taken | Event `mgmt:event/own-deadlock-handling/steps-already-taken-requested`, from `mgmt:operation/own-deadlock-handling/request-steps-already-taken` (caller `mgmt:role/management-consensus-facilitator`, after coaching has failed and before the referral to the CEO or the CTO): the matter's reference only, never coaching content; consumed by `bss:operation/escalation-process-history/issue-steps-already-taken` (fifth open register, mgmt5-038, bss5-021) | no | To give the steps already taken |

## Permitted interactions

A **service the team requests**, never an approval gate. "Help has ended" is never a precondition of the team's own decision.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Consensus decisions & escalation (Management Team) | Ask for coaching, or not; close its record of the request when "help has ended" arrives (its own `consumes`); refer every matter coaching did not resolve to the CEO or the CTO (The Board, P-28) | Ask what was said; ask Business Support to decide or to refer the matter |
| Consensus facilitation & escalation support | Coach; report that help has ended; tell the steps already taken when the deadlock goes on (`bss:capability/escalation-process-history`) | Decide; record an outcome; pass on what was said; weigh whether a matter may be referred (P-28: no weight test) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Help has ended | Business Support | `bss:term/help-has-ended`; says nothing about the outcome (fourth open register, bss4-064; fifth open register, bss5-019) |
| Deadlock (of the Management Team) | Business Support | `bss:term/deadlock-of-the-management-team`, pointer entry (fourth open register, bss4-064; fifth open register, bss5-060, C-01) |
| Confidentiality wall | Business Support | `bss:term/confidentiality-wall` (bss4-064) |
| Steps already taken | Business Support | `bss:term/steps-already-taken` (bss4-064) |
| Process history | Business Support | `bss:term/process-history` (bss4-064) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* "Help has ended" or coaching is asked for when no request was made | `bss.not-ready.consensus-facilitation-not-requested` | Asks, or decides without coaching |
| The coach is asked to decide the matter | `bss.declined.facilitator-does-not-decide` | Goes on seeking consensus, or refers to the CEO or the CTO |
| Anyone asks what was said or whether consensus was reached | `bss.not-permitted.coaching-content-behind-confidentiality-wall` | Asks for the steps already taken |

## Links

- Capability contracts on each side: [`consensus-facilitation.md`](consensus-facilitation.md); Management Team side: [`own-deadlock-handling.md`](../../../management/knowledge-catalog/contracts/own-deadlock-handling.md).
- Rules: [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md)

## Open questions

1. *Settled:* `mgmt:operation/own-deadlock-handling/record-coaching-outcome` consumes it (bss3-042, bss4-042).
2. Closed (fourth open register, bss4-042): the service, the event and the confidentiality wall are the same as in the Product Team case. Four things differ: (1) the process history goes to the Management Team's Consensus facilitator (`mgmt:role/management-consensus-facilitator`) for the referral to the CEO or the CTO, not to Governance; (2) after coaching, that facilitator refers the matter to the CEO or the CTO by subject (P-28: no weight test), then to the board of directors (E-1, K-07), and Business Support checks only that coaching took place, sending, referring and weighing nothing; (3) a CEO or CTO who was coached as a member gets the same process history as anyone else, and the coach does not brief the decider on what was said; (4) Business Support gives nothing to the board of directors, and a referral to the board of directors carries the history the Management side already holds (K-07, E-3). Whether coaching resolved the deadlock is the Management Team's own statement, made by its Consensus facilitator; Business Support never reports it (C1).
