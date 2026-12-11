---
id: bss:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters
status: draft
steward: TBD
version: 0.1.0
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
| The escalated matter | That the Business Support Team has a matter, not a hiring decision, that it must decide collectively and cannot resolve by consensus; what the matter is (for example a first TMLU not agreed, a team budget or profit-share allocation, an unresolved service complaint between teams) and which steps have been taken, never the content of coaching. What else it may hold is Open (open question 2). Event `bss:event/escalation-to-management-team/matter-escalated` (name proposed by `bss-team-management`) | depends on the matter: a TMLU matter concerns a member; the content of a TMLU never crosses (`bss:catalog/policy/business-support-team-keeps-its-own-tmlu-records`) | Once direct discussion and facilitation have been tried and a member has called for escalation, and the consensus steward sends it (Strategy & Governance 7; P-17; E-3) |
| That facilitation has been tried | That direct discussion and Business Support's facilitation were tried and have ended, and consensus is still not reached | no | With the escalated matter |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The Management Team's decision | The Management Team's decision on the matter, made by its own consensus; it binds the team on a decision that belongs to the team, once the team and facilitation have both failed (E-2, K-03). For a first TMLU, it cannot stand in for the member's own agreement: the TMLU is not agreed until the member agrees (K-05). For the profit-share allocation, the Management Team decides only when the team and facilitation could not agree (K-06). Event id: Management's to name | depends on the matter | When the Management Team has decided |
| The Board's answer | Where the Management Team could not agree and referred the matter to The Board on its own side (K-07), The Board's answer, on the same row; recorded by the team as "The Board's answer, given on the Management Team's referral" (fourth open register, bss4-059) | depends on the matter | When The Board has answered |
| That the matter has stalled | That the Management Team has not decided, and at which step; nothing else. Sent at once if it finds it cannot agree, and in any case after 10 working days with no decision and every 10 working days after that (The Board, P-09, fourth open register) | no | While the matter is with the Management Team |

## Permitted interactions

This is an **agreed message** from the team to the Management Team, on the team's own initiative, with the decision back. It is not an approval gate on the team's routine work: nothing reaches the Management Team unless the team escalates it.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Consensus decisions & escalation (Business Support Team); the Business Support consensus steward (`bss:role/bss-consensus-steward`) sends and records (E-3, K-02) | Escalate a matter after direct discussion and facilitation have failed, at any member's call (P-17); record the decision as the Management Team's, or The Board's answer as such, and apply it where it binds | Escalate before facilitation has been tried; escalate a reserved matter (it is referred, not escalated; Strategy & Governance 7); record the decision as the team's own consensus; send anything to The Board (E-0) |
| Governance (Management Team); the Management Team's Consensus facilitator (`mgmt:role/management-consensus-facilitator`) receives the matter, checks that facilitation took place and records the decision (The Board, R-12, fourth open register) | Decide by the Management Team's consensus and return the decision; where it cannot agree, refer the matter to The Board on its own side and return The Board's answer on this row | Agree a member's TMLU in place of the member (K-05); decide a matter the team has not escalated |

Business Support's facilitator (a Coaching & Advice member outside the debate) carries no message between the sides and does not send the matter (K-01, K-02). The Management Team learns the steps already taken from Consensus facilitation & escalation support, never the content of coaching; that is a separate link.

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Escalation (to the Management Team) | Business Support Team | Proposed term; not yet in the Business Support glossary |
| Consensus facilitation | Business Support Team | The service of `bss:capability/consensus-facilitation` |
| Steps already taken | Business Support Team | Draft term in the Business Support glossary |
| Team Member Letter of Understanding (TMLU) | Business Support Team | Draft term in the Business Support glossary |
| First TMLU | Business Support Team | Draft term in the Business Support glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A matter is to be escalated and direct discussion and facilitation have not been tried | `bss.not-ready.own-consensus-facilitation-not-tried` | Nothing; nothing is escalated |
| No member has called for escalation after facilitation failed | `bss.not-ready.own-failed-consensus-not-judged-by-members` | Nothing; nothing is escalated |
| The decision, or The Board's answer, is to be recorded as the team's own consensus | `bss.declined.own-escalation-outcome-not-the-teams-decision` | It is recorded as the Management Team's decision or as The Board's answer |
| The team reaches consensus after escalating | `bss.withdrawn.own-escalated-issue-resolved-in-team` | Open: the handling is not recorded (open question 3) |

## Links

- Capability contracts on each side: [`escalation-to-management-team.md`](escalation-to-management-team.md); Management Team side: `mgmt:capability/escalated-deadlock-resolution` ([contract](../../../management/knowledge-catalog/contracts/escalated-deadlock-resolution.md)).
- The contract for a hiring decision: [`consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated.md`](consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated.md).
- The TMLU route: [`tmlu-negotiation.md`](tmlu-negotiation.md).
- Decisions: The Board, E-0 to E-3 (`open-register-3/REVISIT.md`) and K-01 to K-07 (`open-register-3/CONFIRMATIONS-3.md`); bss4-059, P-09 and R-12 (fourth open register).

## Open questions

1. The event id for the decision and The Board's answer coming back is Management's to name; Governance adds the `consumes` entry for `bss:event/escalation-to-management-team/matter-escalated` on `mgmt:operation/escalated-deadlock-resolution/read-escalated-decision`.
2. What an escalated matter may hold, and how a matter resting on a member's TMLU is put without content that stays in the team (escalation contract, open question 7).
3. What happens when the team reaches consensus after escalating is not recorded (escalation contract, open question 10).
4. Whether the rows of the three teams should be one contract written once (as for hiring decisions).
5. Whether precondition 4 of the escalation contract (a reserved matter is referred, not escalated) still limits anything now that a decision that belongs to the team binds (third open register apply, collision 3).
