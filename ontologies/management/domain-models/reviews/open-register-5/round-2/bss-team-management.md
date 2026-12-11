---
id: mgmt:review/open-register-5-round-2/bss-team-management
status: draft
owner: Business Support Team
---

# Round 2: bss-team-management

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| mgmt5-006 | Can live with | A or B; I prefer A (`send-stall-notice`, `escalation-stalled`) | Both use the same capability and carry only the matter, "stalled" and the step (P-09). A matches the ids in pt5-042 and X23. The name is Management's to choose. |
| mgmt5-007 | Can live with | Candidate wording | Break-glass custody stays in Workplace technology & support. Business Support's `bss:operation/responsibility-allocation/request-emergency-access` is already the input on the emergency-access contract. |
| mgmt5-008 | Can live with | (a) | `request-emergency-access` notes that the event coming back after a use is not named yet (contract open question 1); (a) names it. **Proposal:** on our side, `bss:operation/responsibility-allocation/record-emergency-access-use` consumes it into the team's cover record. |
| mgmt5-035 | Can live with | Candidate wording (`<team>:operation/team-risk-reporting/record-risk-insight`) | Business Support already has this operation, and the same name in every team keeps one shape. See X24. |
| bss5-052 | Can live with | Candidate wording (the row, P-12 and P-08 as given) | `bss-financial-advisory` and I describe the same row. It mirrors bss4-047 and gives `bss:capability/profit-share-allocation` its missing input. |
| bss5-057 | Can live with | A, with one added sentence: "The team usually takes the matter first to its TMLU review (Responsibilities & TMLUs); this is the team's own attempt at consensus, not an extra step or test before facilitation (P-17, bss3-064)." | P-17 (bss3-064) allows no test before escalation, so B's "first to the TMLU review" cannot be a gate. A already holds my two points: K-05 (the decision never changes the member's TMLU) and the hand-off to Employment & separation. I can also live with A as written. |
| bss5-058 | Can live with | A, read this way: the security line under P-32's heading only points to the Security policy & risk record. It is not a rated team-risk entry, and guarantee 7 and `bss.declined.own-security-risk-not-reported-as-team-risk` stay as they are. | The P-32 heading is The Board's policy, so the report cannot drop it; my B was the same pointer as one line. If A meant security risk counts as a P-22 team risk for Business Support, I would object: that contradicts guarantee 7 of `team-risk-reporting`. |
| bss5-059 | Can live with | Candidate wording | P-32 A and mgmt4-040 B apply to every team. `tech-team-management` names its emergency-referral route. |
| bss5-062 | Can live with | Edge 1 as agreed; edge 2 also yes | Both edges record flows that are already settled (bss4-047; mgmt4-041, context map line 414). `mgmt-risk-compliance` confirms the Management node id for edge 2. |
| tech5-034 | Can live with | A | It has the same form as Business Support's `enterprise-risk-to-bss-project-management-team-risk-report`. The consuming operation should be called `record-risk-insight` (X24). |
| tech5-035 | Can live with | B (one contract per team) | Business Support keeps its own escalated-matters contract. The content items should be worded alike across the three teams (tech5-036). |
| pt5-042 | Can live with | A, B or C; I prefer A as the Management Team's own naming | My C was a proposal for Governance to adopt. A keeps two events for the decision and the board's answer, so the receiver knows whether it binds or, on hiring, is input only. In the ontology, "board" in these ids means Durion's board of directors (two-boards rule). `bss:operation/escalation-to-management-team/record-escalation-outcome` consumes all three. |
| pt5-044 | Can live with | B | P-40 A and bss4-060 set one quarterly report and no extra one. |
| pt5-066 | Can live with | A (`pt:operation/team-risk-reporting/record-risk-insight`) | It is the same shape as Business Support's operation. The Product Team picks its accountable role. |
| X2 | Can live with | Side A, read as in bss5-058 | Same reason as bss5-058. Once A is read as a pointer only, no split remains. |
| X9 | Can live with | B; no split | All three agents answered B. Only the row's option A misread bss4-060. |
| X10 | Can live with | The Management steward rewords: in the escalation files and the pt5-042 row, "The Board" becomes "the board of directors", and on a hiring decision "direction" becomes "input" (K-03) | This is wording only, under the settled two-boards rule (11 December 2026) and K-03. No stage or owner changes. |
| X23 | Can live with | Decision and board-answer events: A (`management-decision-returned`, `board-answer-returned`). Stall-notice operation: A (`send-stall-notice`). | I drop C in favour of Governance's naming, since the sending capability is Management's. B is also acceptable to me. |
| X24 | Can live with | A (`record-risk-insight`) | The tool design, pt5-066, mgmt5-035 and tech5-034 all use it. `steward-business-support` changes `contracts/team-risk-reporting.md` open question 7 to match. |
| X25 | Can live with | Recommended A: `bss:role/bss-membership-coordinator` for Business Support | bss4-056 puts the member count in Membership & hiring. B (TMLU record keeper) would count current TMLUs, not members. |

## Cross-team conflicts

None beyond those above. One point to watch: if bss5-058 / X2 is settled with "security" counted as a P-22 team risk for Business Support, then guarantee 7 of `team-risk-reporting` and its decline code have to change. That would be a P item for The Board, not a team item.
