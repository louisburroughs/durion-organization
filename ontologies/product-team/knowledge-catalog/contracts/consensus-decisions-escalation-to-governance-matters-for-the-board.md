---
id: pt:catalog/contract/consensus-decisions-escalation-to-governance-matters-for-the-board
status: retired
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/consensus-decisions-escalation
  to: mgmt:subdomain/governance
  carries: A matter the team still cannot agree after an escalation's outcome has returned it to the team, put to the board through Governance
  maps: [ontologies/product-team/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [pt:subdomain/consensus-decisions-escalation, mgmt:subdomain/governance]
sources: [ontologies/product-team/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, pt:catalog/contract/deadlock-escalation, pt:catalog/specification/deadlock-escalation, pt:catalog/contract/consensus-decisions-escalation-to-governance-escalations, pt:catalog/invariant/consensus-not-voting, "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-066)", "ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 6)", "ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-086, Q-087)", "ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-02, C-06)"]
---

# Consensus decisions & escalation to Governance, matters for the board: cross-domain contract

> **Retired, 10 December 2026 (third open register).** The Board's escalation answers E-0 to E-3 (`ontologies/management/domain-models/reviews/open-register-3/REVISIT.md`, section 3) replace the route this contract realized: a team that cannot reach consensus gets Business Support's facilitation (a Coaching & Advice member outside the debate, K-01), then the Management Team decides a decision that belongs to the team, which binds the team except on a hiring decision. A team never sends a matter to The Board; The Board weighs in only when the Management Team cannot reach consensus, and that referral is recorded on the Management side. The operation `pt:operation/deadlock-escalation/hand-over-unresolved-matter` and the event `pt:event/deadlock-escalation/unresolved-matter-handed-over` were removed. Replacement: none; the escalation and the Management Team's decision travel on [`consensus-decisions-escalation-to-governance-escalations.md`](consensus-decisions-escalation-to-governance-escalations.md). The text below is kept as a record and no longer applies.

Promises Governance (Management Team) that a Product Team sends it a matter for the board only after an escalation's outcome has returned the matter to the team and the team has still not reached consensus, with each member's position; and promises the team that the board's answer comes back on the same row, through Governance, and that the team records it as the board's answer. On a hiring decision the answer is direction: the team must still reach consensus itself and nobody is handed over on it alone (The Board's answer C-32). Written in the second confirmation cycle (10 December 2026) so that the event the team emits (Q-087) has a contract; the agreed message is a Proposal of `pt-management` that The Board confirmed as a command (C-06).

## Context-map link realized

- Product Team context map, Management Team: "Consensus decisions & escalation | A matter the team still cannot agree after an escalation's outcome has returned it to the team, put to the board through Governance (CONFIRMATIONS point 6, 10 December 2026) | Out to the Management Team" (line 284). Under Q-086 (option B) the row is made two-way, "...; the board's answer back through Governance"; that edit is the cartographer's.
- Management Team context map, Product Teams: "Product Teams | Governance | A matter the team still cannot agree after an escalation's outcome has returned it to the team, put to the board through Governance (CONFIRMATIONS point 6, 10 December 2026) | Into the Management Team" (row 333), made two-way in the same way.

## Owner

Consensus decisions & escalation (Product Team, Management domain) owns what is exposed: the matter and each member's position. Governance (Management Team) receives it and puts it to the board (`mgmt:operation/board-reporting/propose-board-pack`, Q-087), and brings the board's answer back (`mgmt:operation/escalated-deadlock-resolution/hand-over-outcome`, Q-086). A subdomain says where the responsibility lives; the accountable role is a separate question.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The unresolved matter | A matter an escalation's outcome returned to the team, which the team still cannot agree; what else it holds is as open as for an escalation (`deadlock-escalation` open question 5) | depends on the matter; held in the team | Once the team has sought consensus again after the return and not reached it (`deadlock-escalation` precondition 5) |
| Each member's position | Each member's own position on the matter | yes | With the matter |
| The escalation's outcome, as recorded | The direction that returned the matter to the team | depends on the matter | With the matter |

Event: `pt:event/deadlock-escalation/unresolved-matter-handed-over`, emitted by `pt:operation/deadlock-escalation/hand-over-unresolved-matter`.

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The board's answer | The board's answer on the matter, brought back through Governance; it binds the team (The Board's answer C-02), except on a hiring decision, where it is direction (C-32) | depends on the matter | When the board has answered |

## Permitted interactions

This is an **agreed message** from the team to Governance, on the team's own initiative, with the board's answer coming back. It is not an approval gate and not a second escalation.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Consensus decisions & escalation (Product Team) | Send a matter it still cannot agree after an escalation's outcome returned it, with each member's position; record the board's answer as the board's answer | Send a matter no escalation has returned; send it as a second escalation; record a position on a member's behalf; record the board's answer as the team's own consensus (Q-086) |
| Governance (Management Team) | Put the matter to the board; bring the board's answer back on this row (Q-086, Q-087) | Decide the matter for the team itself on this row: the escalation has already given its direction |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Direction (outcome of an escalation) | Management Team | "The escalation gives direction" |
| The board's answer | none yet | Proposed term; recorded apart from the team's own consensus (Q-086) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A matter is sent and no escalation's outcome has returned it | `pt.not-found.no-escalated-issue` | Nothing; nothing reaches Governance |
| A matter is sent and the team has not sought consensus on it again since the return | `pt.not-ready.consensus-not-sought` | Nothing; nothing reaches Governance |
| The board's answer is to be recorded as the team's own consensus | `pt.declined.escalation-outcome-not-the-teams-decision` | Nothing; the team records it as the board's answer |

## Links

- Capability contract on this side: [`deadlock-escalation.md`](deadlock-escalation.md) (precondition 5, guarantees 9 and 10).
- The escalation itself: [`consensus-decisions-escalation-to-governance-escalations.md`](consensus-decisions-escalation-to-governance-escalations.md).
- Specification: [`../specifications/deadlock-escalation.feature`](../specifications/deadlock-escalation.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md).

## Open questions

1. What the matter holds beyond each member's position (as `deadlock-escalation` open question 5).
2. Which role sends the matter and which records the board's answer: role questions (Management domain map open question 13).
3. The Business Support and Technical Teams' rows carry the same flow (Management rows 407 and 449); whether one contract serves all three teams is not decided (Q-086: the teams ask for one return flow).
