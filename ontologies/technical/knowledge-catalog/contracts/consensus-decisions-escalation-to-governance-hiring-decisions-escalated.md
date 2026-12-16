---
id: tech:catalog/contract/consensus-decisions-escalation-to-governance-hiring-decisions-escalated
status: accepted
steward: tech:role/consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/consensus-decisions-escalation
  to: mgmt:subdomain/governance
  carries: Hiring decisions escalated when consensus is still not reached after facilitation
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [tech:subdomain/consensus-decisions-escalation, mgmt:subdomain/governance, tech:capability/escalation-to-management, mgmt:capability/escalated-deadlock-resolution]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, tech:catalog/capability/escalation-to-management, tech:catalog/specification/escalation-to-management, tech:catalog/contract/escalation-to-management, mgmt:catalog/contract/common-consensus-decision-making, ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-066), ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3), ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-021, tech4-030, pt4-037), ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-35), ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-035, tech5-036, tech5-038)]
---

# Consensus decisions & escalation to Governance, hiring decisions escalated: cross-domain contract

Promises Governance (Management Team) that a hiring decision of the Technical Team reaches it only when consensus is still not reached after Business Support's consensus facilitation; and promises the team that what comes back is input, not its decision (K-03, K-04). Selecting a Technical Team member is a hiring decision: an escalated selection returns to the team with the Management Team's input, no hand-over follows until the team reaches consensus, and the member must also consent (fourth open register, pt4-037; C-29).

## Context-map link realized

- Technical Team context map, section 4, Management Team: the two-way row for any matter, "Consensus decisions & escalation | Any matter the team still cannot agree after Business Support's facilitation ... sent to Governance for the Management Team's decision (... on a hiring decision it is input, and the matter goes back to the team, which must still reach consensus); the decision back" (`ontologies/technical/domain-models/context-map.md`).
- Management Team context map, Technical Team: "Technical Team | Governance | Any matter the Technical Team still cannot agree after Business Support's facilitation ... (its hiring and research-agenda decisions among them) ...; the decision back to the team, with notice that a matter has stalled | Two-way" (`ontologies/management/domain-models/context-map.md`).

The earlier one-way hiring rows were folded into the two-way row for any matter (E-0 to E-3). This contract covers the hiring decision going out; the input coming back, and any other matter, cross under [`consensus-decisions-escalation-to-governance-escalated-matters.md`](consensus-decisions-escalation-to-governance-escalated-matters.md) (fourth open register, tech4-021).

## Owner

Consensus decisions & escalation (Technical Team, Team Management) owns what is exposed: the hiring decision as the team escalates it. Governance (Management Team) receives it and owns its resolution ("resolving escalated deadlocks", Management domain map). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The escalated hiring decision | That the Technical Team has not reached consensus on a hiring decision (to open a vacancy, or to select a candidate), and which of the two it is, set out in P-35's six items, in order (tech5-036; `escalation-to-management` guarantee 15) | Only the personal data the matter needs (P-35 item 6): a candidate only by applicant reference, a member only at that member's request | Once the team's members judge that consensus has failed and Business Support's consensus facilitation has been tried and has ended (P-34) |
| That consensus facilitation has been tried | That Business Support's consensus facilitation was tried and has ended, and consensus is still not reached | no | With the escalated hiring decision |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The outcome of the escalation | The Management Team's input to the team on the hiring decision (K-03), or the board of directors' answer on the Management Team's referral, which is input too (bss4-059). It comes back on the two-way row, under `consensus-decisions-escalation-to-governance-escalated-matters` | *Proposed:* Open | Before the team returns to its own consensus on the matter |

## Permitted interactions

This is an **agreed message** from the team to the Management Team, on the team's own initiative. It is not an approval gate: the Management Team approves no vacancy and no selection through it.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Consensus decisions & escalation (Technical Team) | Escalate a hiring decision on which consensus is still not reached after facilitation; take the input back to the team's own consensus | Escalate a hiring decision before consensus facilitation has been tried; treat the outcome as the team's decision, open a vacancy on it or hand anybody over for employment on it (Management domain map, Decisions from review, 5 December 2026; K-04); hand over or move a selected member before the team reaches consensus and the member consents (pt4-037; C-29) |
| Governance (Management Team) | Resolve the escalated deadlock by giving input to the team, which takes it back to its own consensus | Make the team's decision to open the vacancy or its selection: the outcome "only returns the matter to the team" (same decision) |

The Management Team learns which earlier steps have been taken from Business Support, never the content of coaching (Business Support domain map, Decisions from review, "What is shared on escalation?"); that is a separate link, not this one.

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Hiring decision | Management Team | Draft. The decision's wording: "a hiring decision (to open the vacancy, or to select a candidate)" |
| Escalation (to the Management Team) | Technical Team | Draft |
| Consensus facilitation | Business Support Team | Draft. The service of `bss:capability/consensus-facilitation` |
| *Proposed.* Input (outcome of an escalated hiring decision) | Management Team | Proposed term; not yet in a glossary. The decision's wording: "The escalation gives input" (K-03: input, then back to the team). Earlier files said "direction" (C-32); K-03 replaces it (tech4-030) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A hiring decision is to be escalated and consensus facilitation has not been tried | `tech.not-ready.consensus-facilitation-not-tried` | Nothing; nothing is escalated |
| The team's members have not judged that consensus has failed | `tech.not-ready.failed-consensus-not-judged-by-members` | Nothing; nothing is escalated |
| The outcome is to be used as the team's decision | `tech.declined.escalation-outcome-not-the-teams-decision` | Nothing; the team returns to its own consensus |
| A decision arrives after the team withdrew the escalation because it reached consensus itself | `tech.withdrawn.escalated-issue-resolved-in-team` | Nothing; Governance has the withdrawal (`escalation-withdrawn`, tech5-038), and the decision is not recorded |

## Events

| Direction | Event | Operation | Note |
| --- | --- | --- | --- |
| Out | `tech:event/escalation-to-management/hiring-decision-escalated` | `tech:operation/escalation-to-management/hand-over-escalation` | The escalated hiring decision |
| Back | `mgmt:event/escalated-deadlock-resolution/management-decision-returned` | `mgmt:operation/escalated-deadlock-resolution/hand-over-outcome`, received by `tech:operation/escalation-to-management/record-escalation-outcome` | On a hiring decision it is input (K-03) (tech5-037) |
| Back | `mgmt:event/escalated-deadlock-resolution/escalation-stalled` | received by `tech:operation/escalation-to-management/record-escalation-outcome` | The stalled notice (P-09) |
| Back | `mgmt:event/escalated-deadlock-resolution/board-answer-returned` | received by `tech:operation/escalation-to-management/record-escalation-outcome` | The board of directors' answer on the Management Team's referral; input too (bss4-059) |

The same three events also come back under `consensus-decisions-escalation-to-governance-escalated-matters`; Escalated deadlock resolution emits them under both contracts.

## Links

- Capability contracts on each side: [`escalation-to-management.md`](escalation-to-management.md); Management Team side: `mgmt:catalog/contract/escalated-deadlock-resolution`. The way back: [`consensus-decisions-escalation-to-governance-escalated-matters.md`](consensus-decisions-escalation-to-governance-escalated-matters.md).
- Specifications: [`../specifications/escalation-to-management.feature`](../specifications/escalation-to-management.feature)
- Rules: [Consensus decision-making (common)](../../../management/knowledge-catalog/contracts/common-consensus-decision-making.md), guarantee 8.
- Decisions: Technical domain map, Decisions from review, "Where does a hiring decision go when the team cannot reach consensus on it?" (5 December 2026); Management domain map, Decisions from review, the two rows of 5 December 2026 on the route and on what the outcome yields.

## Open questions

1. *Closed (fourth open register, tech4-021):* the row for any matter is two-way in both maps and the outcome comes back under `consensus-decisions-escalation-to-governance-escalated-matters`.
2. *Closed (tech5-036, fifth open register, 11 December 2026):* an escalated hiring decision holds P-35's six items as written; a candidate crosses only by applicant reference.
3. *Closed (R-20; R-12, 11 December 2026):* the Management Team's Consensus facilitator receives the escalation and records the decision; the CEO is accountable for the process; the outcome stays the Management Team's. The team's Consensus facilitator sends the matter and records the decision (E-3; R-55).
4. What happens when the team reaches consensus after escalating. *Settled (K-04):* when the team still cannot reach consensus after the Management Team's input, no vacancy is opened and nobody is handed over until the team agrees; the team may withdraw the need. The earlier answer (open register tech-066: the team sends the matter to the board of directors) is superseded by E-0. *Settled (tech5-038):* when the team reaches consensus itself, the Consensus facilitator withdraws the escalation (`withdraw-escalation`).
5. *Closed (tech5-035, fifth open register):* one escalated-matters contract per team, with the same content items worded alike.
6. *Closed (tech4-021):* matters that are not hiring decisions cross on the same two-way row under their own contract, `consensus-decisions-escalation-to-governance-escalated-matters`.
