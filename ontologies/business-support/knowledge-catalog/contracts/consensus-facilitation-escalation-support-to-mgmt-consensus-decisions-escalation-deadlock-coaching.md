---
id: bss:catalog/contract/consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/consensus-facilitation-escalation-support
  to: mgmt:subdomain/consensus-decisions-escalation
  carries: "Coaching through the Management Team's own deadlocks"
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [bss:subdomain/consensus-facilitation-escalation-support, mgmt:subdomain/consensus-decisions-escalation]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, bss:catalog/capability/consensus-facilitation, bss:catalog/contract/consensus-facilitation, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 2), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 4), ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-042, P-28), ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-1)]
---

# Consensus facilitation & escalation support to the Management Team's Consensus decisions & escalation, coaching through its own deadlocks: cross-domain contract

Promises the Management Team coaching through its own deadlocks, at its request, and a notice when Business Support's help has ended. Nothing said and no outcome crosses. The Management Team's own route is unchanged by The Board's escalation answers: Business Support coaching, then the CEO or the CTO, then The Board (E-1). Written for the third open register (bss3-042).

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
| That the help has ended | Event `bss:event/consensus-facilitation/help-ended`, emitted by `bss:operation/consensus-facilitation/record-help-ended`: the request reference and the fact that help has ended; never what was said, and never whether the team reached consensus | no | When Business Support's help with the request has ended |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Request for coaching through a deadlock | That the Management Team, or any one member, wants help | no | To start |
| The matter | The question as the team words it; it stays the team's | depends on the matter | To start |

## Permitted interactions

A **service the team requests**, never an approval gate. "Help has ended" is never a precondition of the team's own decision.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Consensus decisions & escalation (Management Team) | Ask for coaching, or not; close its record of the request when "help has ended" arrives (its own `consumes`); refer every matter coaching did not resolve to the CEO or the CTO (The Board, P-28) | Ask what was said; ask Business Support to decide or to refer the matter |
| Consensus facilitation & escalation support | Coach; report that help has ended; tell the steps already taken when the deadlock goes on (`bss:capability/escalation-process-history`) | Decide; record an outcome; pass on what was said; weigh whether a matter may be referred (P-28: no weight test) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Help has ended | none yet | *Proposed* term; says nothing about the outcome |
| Deadlock (of the Management Team) | none yet | Reported for the glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| "Help has ended" or coaching is asked for when no request was made | `bss.not-ready.consensus-facilitation-not-requested` | Asks, or decides without coaching |
| The coach is asked to decide the matter | `bss.declined.facilitator-does-not-decide` | Goes on seeking consensus, or refers to the CEO or the CTO |
| Anyone asks what was said or whether consensus was reached | `bss.not-permitted.coaching-content-behind-confidentiality-wall` | Asks for the steps already taken |

## Links

- Capability contracts on each side: [`consensus-facilitation.md`](consensus-facilitation.md); Management Team side: the contract for `mgmt:capability/own-deadlock-handling`, written by `mgmt-team-management`.
- Rules: [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md)

## Open questions

1. The consuming operation on the Management side is `mgmt-team-management`'s to name and add (bss3-042).
2. The consensus facilitation capability contract was written for a Product Team; coaching through the Management Team's own deadlocks is not covered where it differs (consensus facilitation entry, open question 7).
