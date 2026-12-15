---
id: mgmt:catalog/policy/escalated-deadlocks-resolved-in-governance
status: accepted
steward: mgmt:role/chief-executive-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/escalated-deadlock-resolution, mgmt:subdomain/governance]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/reviews/open-register-3/REVISIT.md
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-035, pt4-038, C53)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-09, P-34, P-35, R-12)
---

# Escalated deadlocks are decided by the Management Team

Points 2 and 3 touch Business Support and every team's Consensus decisions & escalation: needs agreement from `bss-coaching-advice`, `pt-management`, `bss-team-management` and `tech-team-management`. The id keeps its old wording ("resolved in Governance"); the title and text name the Management Team as the body that decides (E-0; fourth open register, C53, 11 December 2026).

1. **Where it sits, and who decides.** Resolving a decision a team has escalated because it could not reach consensus sits in Governance, as part of the Management Team's reserved authority. The Management Team decides it, by its own consensus; the subdomain does not decide.[^1]
2. **Process history first, never coaching content.** When an issue escalates, the Management Team talks with Business Support first to learn which earlier steps have been taken. Only that process history is shared, never the content of coaching.[^2]
3. **A hiring decision is taken up only after consensus facilitation.** A team's hiring decision (to open the vacancy, or to select a candidate) is escalated only when consensus is still not reached after Business Support's consensus facilitation.[^3]
4. **For a hiring decision, the outcome is input.** The outcome of an escalated hiring decision only returns the matter to the team, which must then reach consensus itself. No vacancy is opened and nobody is handed over for employment on the outcome alone, until the team agrees; the team may withdraw the need (K-04).[^4]
5. **The path, and the outcome binds.** A team other than the Management Team that cannot reach consensus goes to Business Support for facilitation (a Coaching & Advice member outside the debate helps the team reach consensus; K-01), then to the Management Team for a decision. That decision binds the team only on a decision that belongs to the team, after the team and the facilitation have both failed to reach consensus; on a hiring decision it is input and the matter goes back to the team (point 4; The Board, K-03, 10 December 2026, replacing Strategy & Governance 6 for team decisions). A matter that does not belong to a team (a reserved matter) is not decided this way. In each team the Consensus facilitator sends the matter and records the Management Team's decision.[^6]
6. **The board only when the Management Team cannot agree.** A team never sends a dispute to the board itself. The board weighs in only when the Management Team cannot reach consensus on the matter, and that referral is recorded by the Management Team's Consensus facilitator (K-07), in the two operations of Own-deadlock handling that already record the Management Team's own referrals (`hand-over-matter-to-board` and `record-board-answer`, widened with "whose matter"; mgmt4-035 A). A team's matter goes from the Management Team straight to the board: the CEO-or-CTO step belongs only to the Management Team's own disagreements (mgmt4-022, from E-0 and E-1). The board's answer reaches the team on the row that carries the Management Team's decision back, and the team records it as "The board's answer, given on the Management Team's referral", apart from its own consensus; it binds the team on a decision that belongs to it, and on a hiring decision it is input (K-03, K-04; bss4-059). The Management Team's own disagreements keep their path: Business Support coaching, then the CEO or the CTO, then the board.[^6][^8]
7. **No test of being stuck.** Any member may escalate once facilitation was tried and brought no consensus, on the team's own statement; Business Support checks only that facilitation took place. A deadlock counts as persistent at that point: there is no separate test (P-34).[^7][^9]
8. **Who receives it.** The Management Team's Consensus facilitator (`mgmt:role/management-consensus-facilitator`) receives a team's escalation, checks that facilitation took place (P-17), frames it for the Management Team's consensus under the conflict-of-interest rule and the executive decision list, and records the decision, and the referral to the board if the Management Team cannot agree (K-07). The CEO stays accountable for the process (R-20). The Governance rules steward contributes by checking whether the matter is reserved (R-12).[^9]
9. **What an escalation holds.** In order: (1) the decision needed, the options and the date needed; (2) why it belongs to the team and is not a reserved matter; (3) the steps taken, including that facilitation was held and has ended (date of the help-ended notice), with no content of coaching or facilitation; (4) the positions on the matter, without naming members unless a member asks to be named; (5) whether it is a hiring decision, so the outcome is input (K-03); (6) only the personal data the matter needs. A candidate is named only by applicant reference; nothing about health, family or other protected matters (P-35).[^9]
10. **The team is told when a matter stalls.** The team is told at once if the Management Team finds it cannot agree. In any case it is told after 10 working days with no Management Team decision, and again every 10 working days. Each notice says only that the matter has stalled and which step it is at (P-09).[^9]
11. **A team that settles the matter itself withdraws it.** If the team reaches consensus before the Management Team's decision comes back, the team's consensus stands and its Consensus facilitator withdraws the escalation; the resolution stops. A Management Team decision that arrives after the withdrawal is not recorded by the team. A decision handed back before the withdrawal stands as recorded (binding, or input on hiring) (pt4-038).[^8]

## Classification

`application-policy`: a responsibility the domain map places in Governance and decisions recorded in "Decisions from review" and by The Board on 10 and 11 December 2026. The criteria for persistent deadlock are settled by point 7 (failed facilitation is the whole test). Point 10 is a `configurable-policy` setting (10 working days), set by The Board (P-09).[^5]

## Open questions

- *Settled* (points 5 to 7): the escalation procedure and the criteria for persistent deadlock; whether the outcome binds when the matter is not a hiring decision; that the resolution is the Management Team's consensus (the CEO accountable for running it, The Board, R-20).
- *Settled* (K-04): on a hiring decision still without consensus after the Management Team's input, no vacancy is opened and nobody is handed over until the team agrees; the team may withdraw the need.
- *Settled* (K-07, mgmt4-035, mgmt4-022): the Management Team's Consensus facilitator records the referral to the board in Own-deadlock handling; a team's matter goes straight to the board, with no CEO-or-CTO step.
- *Settled* (P-09): how long a matter may stall before the escalating team is told (point 10). No operation yet sends the notice.

[^1]: `ontologies/management/domain-models/domain-map.md`, introduction ("It resolves issues escalated when teams cannot reach consensus") and Governance row ("resolving escalated deadlocks"); `mgmt:rag/organizational-operating-model` ("the Management Team holds reserved authority and resolves escalated decisions"; evidence, not policy).
[^2]: `ontologies/business-support/domain-models/domain-map.md`, Consensus facilitation & escalation support row and Decisions from review, "What is shared on escalation?"; `ontologies/management/domain-models/context-map.md`, Business Support Team to Governance ("On escalation, the steps already taken (never the content of coaching)").
[^3]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "When a team other than a Product Team cannot reach consensus on a hiring decision ..., where does it go?" (5 December 2026); `ontologies/management/domain-models/context-map.md`, Business Support Team and Technical Team rows to Governance.
[^4]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?" (5 December 2026).
[^5]: `mgmt:rag/organizational-operating-model` ("To define: escalation procedure, criteria for persistent deadlock").
[^6]: `ontologies/management/domain-models/reviews/open-register-3/REVISIT.md`, section 3 (The Board, E-0 to E-3, 10 December 2026). They supersede open register 1 tech-066 and pt-116, open register 2 pt2-039, Strategy & Governance 6 and 7 and confirmation 6 as far as they set the path, and C-32 as far as it concerns the board's answer binding a team.
[^7]: `ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md`, section 4, P-17 (The Board, 10 December 2026).
[^8]: `ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md`, section 1 (mgmt4-035, bss4-059, pt4-038, C53) and the S row mgmt4-022 in `open-register-4/README.md` (fourth open register, 11 December 2026).
[^9]: `ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md` (P-09, P-34, P-35 and R-12, option A each; The Board, 11 December 2026).
