---
id: bss:catalog/contract/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated
status: accepted
steward: bss:role/bss-consensus-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/consensus-decisions-escalation
  to: mgmt:subdomain/governance
  carries: Business Support's own hiring decisions escalated when consensus is still not reached after facilitation, for the Management Team's decision; the decision back to the team as input
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [bss:subdomain/consensus-decisions-escalation, mgmt:subdomain/governance]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, bss:catalog/capability/escalation-to-management-team, bss:catalog/specification/escalation-to-management-team, bss:catalog/contract/escalation-to-management-team, mgmt:catalog/contract/common-consensus-decision-making, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 6), ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 6), ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-039), ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3), ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-01 to K-04, K-07), ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-059; W row bss4-016), ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-09, R-12)]
---

# Consensus decisions & escalation to Governance, own hiring decisions escalated: cross-domain contract

Promises Governance (Management Team) that a hiring decision of the Business Support Team reaches it only when consensus is still not reached after consensus facilitation; and promises the team that what comes back is input, not its decision: the matter goes back to the team, which must still reach consensus itself (The Board, K-03 and K-04).

## Context-map link realized

- Business Support Team context map, Management Team table: "Consensus decisions & escalation | Business Support's own unresolved matters (hiring decisions and any other), sent on to Governance when consensus is still not reached after Business Support's facilitation ... for the Management Team's decision (... on a hiring decision it is input, and the matter goes back to the team, which must still reach consensus); the decision back to the team (The Board, E-0 to E-3, 10 December 2026) | Two-way" (`ontologies/business-support/domain-models/context-map.md`).
- Management Team context map, Business Support Team table: the mirror row into Governance (`ontologies/management/domain-models/context-map.md`).

The row is two-way since the third open register's apply (E-0 to E-3). It covers hiring decisions and every other matter; this contract covers the hiring decisions only. Any other matter, a first TMLU not agreed included, is covered by [`consensus-decisions-escalation-to-governance-escalated-matters`](consensus-decisions-escalation-to-governance-escalated-matters.md), because the outcome reads differently there: it binds (fourth open register, bss4-016). The Technical Team's like row has its own contract (`tech:catalog/contract/consensus-decisions-escalation-to-governance-hiring-decisions-escalated`).

## Owner

Consensus decisions & escalation (Business Support Team, Team Management) owns what is exposed: the hiring decision as the team escalates it. Governance (Management Team) receives it and owns the decision ("resolving escalated deadlocks", Management domain map; `mgmt:capability/escalated-deadlock-resolution`, tech4-041). (A subdomain says where the responsibility lives; the roles are named under Permitted interactions.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The escalated hiring decision | That the Business Support Team has not reached consensus on a hiring decision (to open a vacancy, or to select a candidate), and which of the two it is. *Proposed:* What else it holds is Open (open question 2). Event `bss:event/escalation-to-management-team/own-hiring-decision-escalated` | *Proposed:* Open: a selection concerns candidates, whose records are held in the team's Membership & hiring | Once a member has called for escalation after facilitation failed, and the consensus steward sends it (P-17, E-3) |
| That consensus facilitation has been tried | That consensus facilitation was tried and has ended, and consensus is still not reached | no | With the escalated hiring decision |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The outcome of the escalation | The Management Team's decision on the hiring decision, or the board's answer where the Management Team could not agree and referred it (K-07); either is input to the team, and the matter goes back to the team (K-03, K-04; bss4-059). It comes back on the same two-way row. Events `mgmt:event/escalated-deadlock-resolution/management-decision-returned` (emitted by `hand-over-outcome`; it says the decision is input only on a hiring decision) and `mgmt:event/escalated-deadlock-resolution/board-answer-returned` ("board" means Durion's board of directors) (fifth open register, pt5-042, tech5-037) | *Proposed:* Open | Before the team returns to its own consensus on the matter |
| That the matter has stalled | That the Management Team has not decided, and at which step; nothing else. Sent at once if it finds it cannot agree, and in any case after 10 working days with no decision and every 10 working days after that (The Board, P-09, fourth open register). Event `mgmt:event/escalated-deadlock-resolution/escalation-stalled`, from `mgmt:operation/escalated-deadlock-resolution/issue-stall-notice` (fifth open register, mgmt5-006, pt5-042) | no | While the matter is with the Management Team |

## Permitted interactions

This is an **agreed message** from the team to the Management Team, on the team's own initiative, with the outcome back. It is not an approval gate: the Management Team approves no vacancy and no selection through it.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Consensus decisions & escalation (Business Support Team); the Business Support consensus steward (`bss:role/bss-consensus-steward`) sends and records (E-3, K-02) | Escalate a hiring decision on which consensus is still not reached after facilitation; record the outcome as the Management Team's decision, or as "The board's answer, given on the Management Team's referral", and take it back to the team's own consensus | Escalate a hiring decision before consensus facilitation has been tried; treat the outcome as the team's decision, open a vacancy on it or hand anybody over for employment on it (K-03, K-04; Management domain map, Decisions from review, 5 December 2026); send anything to the board of directors (E-0) |
| Governance (Management Team); the Management Team's Consensus facilitator (`mgmt:role/management-consensus-facilitator`) receives the matter and records the decision (The Board, R-12, fourth open register) | Decide by the Management Team's consensus and return the decision to the team as input; where it cannot agree, refer the matter to the board of directors on its own side and return the board's answer on this row (K-07; bss4-059) | Make the team's decision to open the vacancy or its selection: the outcome only returns the matter to the team (K-03, K-04) |

The Management Team learns which earlier steps have been taken from Consensus facilitation & escalation support, never the content of coaching (Business Support domain map, Decisions from review, "What is shared on escalation?"); that is a separate link ("escalation: steps already taken"), not this one.

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Hiring decision | Management Team | Draft term in the Management glossary |
| *Proposed.* Direction (outcome of an escalation) | Management Team | Draft term in the Management glossary. On a hiring decision the outcome is now "input" (K-03); the glossary term is the Management steward's to reword |
| *Proposed.* Escalation (to the Management Team) | Business Support Team | Proposed term; the Technical Team's glossary has its own; not yet in the Business Support glossary |
| Consensus facilitation | Business Support Team | The service of `bss:capability/consensus-facilitation` |
| Steps already taken | Business Support Team | Draft term in the Business Support glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A hiring decision is to be escalated and consensus facilitation has not been tried | `bss.not-ready.own-consensus-facilitation-not-tried` | Nothing; nothing is escalated |
| No member has called for escalation after facilitation failed | `bss.not-ready.own-failed-consensus-not-judged-by-members` | Nothing; nothing is escalated |
| The outcome is to be used as the team's decision | `bss.declined.own-escalation-outcome-not-the-teams-decision` | Nothing; the team returns to its own consensus |
| *Proposed.* The team reaches consensus after escalating | `bss.withdrawn.own-escalated-issue-resolved-in-team` | Open: the handling is not recorded (open question 4) |

## Links

- Capability contracts on each side: [`escalation-to-management-team.md`](escalation-to-management-team.md); Management Team side: `mgmt:capability/escalated-deadlock-resolution` ([contract](../../../management/knowledge-catalog/contracts/escalated-deadlock-resolution.md)).
- The contract for every other matter: [`consensus-decisions-escalation-to-governance-escalated-matters.md`](consensus-decisions-escalation-to-governance-escalated-matters.md).
- Specifications: [`../specifications/escalation-to-management-team.feature`](../specifications/escalation-to-management-team.feature)
- Rules: [Consensus decision-making (common)](../../../management/knowledge-catalog/contracts/common-consensus-decision-making.md), guarantee 8.
- Decisions: Business Support domain map, Decisions from review, "Where does one of the team's own hiring decisions go when the team cannot reach consensus on it?" (5 December 2026); Management domain map, Decisions from review, the two rows of 5 December 2026 on the route and on what the outcome yields; The Board, E-0 to E-3 and K-01 to K-04 (third open register); bss4-059, P-09 and R-12 (fourth open register).

## Open questions

1. Settled; no longer open: the row is two-way and carries the outcome back (E-0 to E-3; Business Support context map, Management Team table). The events coming back are named: `management-decision-returned`, `board-answer-returned` and `escalation-stalled`, consumed by `bss:operation/escalation-to-management-team/record-escalation-outcome` (fifth open register, pt5-042, mgmt5-006).
2. What an escalated hiring decision holds, and whether anything about a candidate crosses. Not recorded.
3. Settled; no longer open: the Management Team's Consensus facilitator receives it and records the decision; the Management Team decides by its own consensus (The Board, R-12, option A, fourth open register).
4. What happens when the team reaches consensus after escalating is not recorded. The team never sends a matter to the board of directors itself (E-0). On a hiring decision the outcome is input, and the team must still reach consensus; if it still cannot, no vacancy is opened and nobody is handed over until it agrees, and the team may withdraw the need (K-04).
5. Settled; no longer open: Business Support's own disagreement is facilitated by a Coaching & Advice member who is not party to it, so "after facilitation" holds for this team as for the others (steward survey, Coaching & Advice 6, 7 December 2026; K-01).
6. Whether the rows of the three teams (Product Team, Business Support, Technical) should be one contract written once.
7. Settled; no longer open: the escalation of any other matter has its own contract on the same row, [`consensus-decisions-escalation-to-governance-escalated-matters`](consensus-decisions-escalation-to-governance-escalated-matters.md) (fourth open register, bss4-016).
8. Settled; no longer open: E-3's "Consensus facilitator" is, in this team, the Business Support consensus steward (`bss:role/bss-consensus-steward`), who sends and records (K-02); the Coaching & Advice member facilitates and steps outside the debate (K-01).
