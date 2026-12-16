---
id: bss:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters
status: accepted
steward: bss:role/bss-consensus-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/consensus-decisions-escalation
  to: mgmt:subdomain/governance
  carries: Business Support's own unresolved matters other than hiring decisions (a first TMLU not agreed included), sent on to Governance when consensus is still not reached after facilitation, for the Management Team's decision; the decision back to the team
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [bss:subdomain/consensus-decisions-escalation, mgmt:subdomain/governance]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, bss:catalog/capability/escalation-to-management-team, bss:catalog/specification/escalation-to-management-team, bss:catalog/contract/escalation-to-management-team, bss:catalog/contract/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated, bss:catalog/contract/tmlu-negotiation, ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 7), ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3), ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-01 to K-07), ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-059; W row bss4-016), ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-09, R-12)]
---

# Consensus decisions & escalation to Governance, escalated matters: cross-domain contract

Promises Governance (Management Team) that a matter of the Business Support Team other than a hiring decision reaches it only when direct discussion and Business Support's facilitation have been tried and consensus is still not reached. Promises the team that the Management Team's decision comes back on the same row, recorded as the Management Team's and never as the team's own, and that it binds the team only on a decision that belongs to the team (The Board, E-2, K-03). Written for the fourth open register (W row bss4-016); draft.

## Context-map link realized

- Business Support Team context map, Management Team table: "Consensus decisions & escalation | Business Support's own unresolved matters (hiring decisions and any other), sent on to Governance when consensus is still not reached after Business Support's facilitation ... for the Management Team's decision ...; the decision back to the team (The Board, E-0 to E-3, 10 December 2026) | Two-way".
- Same table: "Consensus decisions & escalation | A first TMLU still not agreed after Business Support's facilitation ... to Governance for the Management Team's decision ...; the decision back to the team (The Board, E-0 to E-3, 10 December 2026) | Two-way".
- Management Team context map, Business Support Team table: the mirror rows into Governance.

This contract covers every matter on those rows except a hiring decision, which has its own contract because its outcome is input, not binding: [`consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated`](consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated.md).

## Owner

Consensus decisions & escalation (Business Support Team, Team Management) owns what is exposed: the matter as the team escalates it. Governance (Management Team) receives it and owns the decision (`mgmt:capability/escalated-deadlock-resolution`; tech4-041). (A subdomain says where the responsibility lives; the roles are named under Permitted interactions.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The escalated matter | That the Business Support Team has a matter, not a hiring decision, that it must decide collectively and cannot resolve by consensus; what the matter is (for example a first TMLU not agreed, a team budget or profit-share allocation, an unresolved service complaint between teams) and which steps have been taken, never the content of coaching. *Proposed:* What else it may hold is Open (open question 2). *Proposed:* Event `bss:event/escalation-to-management-team/matter-escalated` (name proposed by `bss-team-management`) | depends on the matter: a TMLU matter concerns a member; the content of a TMLU never crosses (`bss:catalog/policy/business-support-team-keeps-its-own-tmlu-records`) | Once direct discussion and facilitation have been tried and a member has called for escalation, and the consensus steward sends it (Strategy & Governance 7; P-17; E-3) |
| That facilitation has been tried | That direct discussion and Business Support's facilitation were tried and have ended, and consensus is still not reached | no | With the escalated matter |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The Management Team's decision | The Management Team's decision on the matter, made by its own consensus; it binds the team on a decision that belongs to the team, once the team and facilitation have both failed (E-2, K-03). For a first TMLU, it cannot stand in for the member's own agreement: the TMLU is not agreed until the member agrees (K-05). For the profit-share allocation, the Management Team decides only when the team and facilitation could not agree (K-06). Event `mgmt:event/escalated-deadlock-resolution/management-decision-returned`, emitted by `hand-over-outcome`; it says whether the decision binds or, on a hiring decision, is input only (fifth open register, pt5-042, tech5-037) | depends on the matter | When the Management Team has decided |
| The board's answer | Where the Management Team could not agree and referred the matter to the board of directors on its own side (K-07), the board's answer, on the same row; recorded by the team as "The board's answer, given on the Management Team's referral" (fourth open register, bss4-059). Event `mgmt:event/escalated-deadlock-resolution/board-answer-returned` (fifth open register, pt5-042; "board" means Durion's board of directors) | depends on the matter | When the board of directors has answered |
| That the matter has stalled | That the Management Team has not decided, and at which step; nothing else. Sent at once if it finds it cannot agree, and in any case after 10 working days with no decision and every 10 working days after that (The Board, P-09, fourth open register). Event `mgmt:event/escalated-deadlock-resolution/escalation-stalled`, from `mgmt:operation/escalated-deadlock-resolution/issue-stall-notice` (fifth open register, mgmt5-006, pt5-042) | no | While the matter is with the Management Team |

## Permitted interactions

This is an **agreed message** from the team to the Management Team, on the team's own initiative, with the decision back. It is not an approval gate on the team's routine work: nothing reaches the Management Team unless the team escalates it.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Consensus decisions & escalation (Business Support Team); the Business Support consensus steward (`bss:role/bss-consensus-steward`) sends and records (E-3, K-02) | Escalate a matter after direct discussion and facilitation have failed, at any member's call (P-17); record the decision as the Management Team's, or the board's answer as such, and apply it where it binds | Escalate before facilitation has been tried; escalate a reserved matter (it is referred, not escalated; Strategy & Governance 7); record the decision as the team's own consensus; send anything to the board of directors (E-0) |
| Governance (Management Team); the Management Team's Consensus facilitator (`mgmt:role/management-consensus-facilitator`) receives the matter, checks that facilitation took place and records the decision (The Board, R-12, fourth open register) | Decide by the Management Team's consensus and return the decision; where it cannot agree, refer the matter to the board of directors on its own side and return the board's answer on this row | Agree a member's TMLU in place of the member (K-05); decide a matter the team has not escalated |

Business Support's facilitator (a Coaching & Advice member outside the debate) carries no message between the sides and does not send the matter (K-01, K-02). The Management Team learns the steps already taken from Consensus facilitation & escalation support, never the content of coaching; that is a separate link.

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Escalation (to the Management Team) | Business Support Team | Proposed term; not yet in the Business Support glossary |
| Consensus facilitation | Business Support Team | The service of `bss:capability/consensus-facilitation` |
| Steps already taken | Business Support Team | Draft term in the Business Support glossary |
| Team Member Letter of Understanding (TMLU) | Business Support Team | Draft term in the Business Support glossary |
| First TMLU | Business Support Team | Draft term in the Business Support glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A matter is to be escalated and direct discussion and facilitation have not been tried | `bss.not-ready.own-consensus-facilitation-not-tried` | Nothing; nothing is escalated |
| No member has called for escalation after facilitation failed | `bss.not-ready.own-failed-consensus-not-judged-by-members` | Nothing; nothing is escalated |
| The decision, or the board's answer, is to be recorded as the team's own consensus | `bss.declined.own-escalation-outcome-not-the-teams-decision` | It is recorded as the Management Team's decision or as the board's answer |
| *Proposed.* The team reaches consensus after escalating | `bss.withdrawn.own-escalated-issue-resolved-in-team` | Open: the handling is not recorded (open question 3) |

## Links

- Capability contracts on each side: [`escalation-to-management-team.md`](escalation-to-management-team.md); Management Team side: `mgmt:capability/escalated-deadlock-resolution` ([contract](../../../management/knowledge-catalog/contracts/escalated-deadlock-resolution.md)).
- The contract for a hiring decision: [`consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated.md`](consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated.md).
- The TMLU route: [`tmlu-negotiation.md`](tmlu-negotiation.md).
- Decisions: The Board, E-0 to E-3 (`open-register-3/REVISIT.md`) and K-01 to K-07 (`open-register-3/CONFIRMATIONS-3.md`); bss4-059, P-09 and R-12 (fourth open register).

## Open questions

1. Settled; no longer open: the three events coming back are `management-decision-returned`, `board-answer-returned` and `escalation-stalled`, all from `mgmt:capability/escalated-deadlock-resolution`, consumed by `bss:operation/escalation-to-management-team/record-escalation-outcome` (fifth open register, pt5-042, mgmt5-006). Still open on Governance's side: it adds the `consumes` entry for `bss:event/escalation-to-management-team/matter-escalated` on `mgmt:operation/escalated-deadlock-resolution/read-escalated-decision`.
2. What an escalated matter may hold, and how a matter resting on a member's TMLU is put without content that stays in the team (escalation contract, open question 7).
3. What happens when the team reaches consensus after escalating is not recorded (escalation contract, open question 10).
4. Settled; no longer open: one escalated-matters contract per team, with the same content items worded alike (fifth open register, tech5-035, option B).
5. Whether precondition 4 of the escalation contract (a reserved matter is referred, not escalated) still limits anything now that a decision that belongs to the team binds (third open register apply, collision 3).
