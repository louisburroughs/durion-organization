---
id: mgmt:review/open-register-5-round-2/mgmt-risk-compliance
status: draft
owner: Management Team
---

# Round 2: mgmt-risk-compliance

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| mgmt5-010 | Can live with | (a), a confirmation comes back | `bss-data-management-security` and I gave the same answer: `propose-hold-scope` takes in "which records to preserve" next to the hold request, on the row already drawn (C-06, R-01). |
| mgmt5-012 | Can live with | A, with one wording change: "Where Accounting may be implicated, nothing about the hold travels on this row: not the hold request, not the judgement and not what to preserve. All of it goes to Records management & retention (C-06)." | A matches R-01 (the judgement is recorded in the hold request) and the code `mgmt.not-permitted.preservation-where-accounting-may-be-implicated`. My only concern was warning a party that may be under investigation (L4-21), and the change removes that. I withdraw B if A carries this wording. |
| mgmt5-015 | Objection (to the operation only) | A's row, with B's operation `mgmt:operation/obligations-register-publication/record-reserved-matter-referral` (**Proposal**) | I can live with the team-level row that `bss-legal` proposes. I cannot live with the referral being taken in by `hand-over-identification-request`. That operation's permission is "sending outside counsel the question", which needs approval (`tools/permissions.yaml`), so taking in a team's referral there mixes two acts. **Would change my mind:** A's row plus a separate intake operation in Compliance, under any name. |
| mgmt5-016 | Objection | B, or no new trade operation if `record-reserved-matter-referral`'s output names `mgmt:role/trade-compliance-officer` as the recipient inside Compliance | `hand-over-counsel-question` sends the officer's own question out to counsel. A referred sanctions or export-control matter is something Compliance receives, which is a different act. **Would change my mind:** either form above, as long as the referred matter is kept off `hand-over-counsel-question`'s input. |
| mgmt5-023 | Can live with | (a) | Compliance's check passed. Business Support's security conditions stand as theirs. |
| mgmt5-024 | Can live with | B (A also acceptable) | B writes into the template the Business Support condition that my A relied on. It adds no Compliance burden, so I join B (X1). |
| mgmt5-025 | Can live with | B (A also acceptable) | Same reason as mgmt5-024: the added README line states the no-personal-data condition that my A assumed (X1). |
| mgmt5-030 | Can live with | (a) | The narrowed code stays. What a binding decision may cover during an emergency is P, so I will draft it with `mgmt-strategy-governance` when it reaches a later register. I give no policy content here. |
| mgmt5-033 | Can live with | (a) | `mgmt-shared-operations` and I agree: the sending capability contracts and `corporate-continuity-planning` already name each fact. |
| mgmt5-035 | Can live with | The agreed wording, `<team>:operation/team-risk-reporting/record-risk-insight` | One event for every team (mgmt4-041), taken in by one operation name. |
| mgmt5-036 | Can live with | `mgmt-team-management`'s wording | Enterprise risk takes in people risk only as role facts and aggregates, never why a holder is absent or may leave (mgmt4-048, P-32 item 5). The wording keeps to that. |
| bss5-046 | Can live with | A in effect (already settled) | The Board accepted P-13 A and P-14 A (`open-register-4/FINAL-SET.md`), so the "needs agreement" marks come off. I raise no new item on the text. |
| bss5-047 | Can live with | A (I withdraw B). Row wording: "The Compliance officer's judgement whether Accounting & financial reporting may be implicated in a hold on finance records (R-01; always implicated when the Financial controller is suspected, L4-21), never the matter behind it" | The row I named (Management map line 383) ends at Records management & retention in the Business Support map (line 365), not at Regulatory & compliance advisory. When Legal requests a hold, it asks the Compliance officer first (R-01), so `bss-legal` is right that this pair needs its own row. |
| bss5-058 | Can live with | A (B also acceptable, on one condition) | Enterprise risk draws security risk from every domain. A keeps one meaning of "security" across all team reports (P-22, P-32). I can live with B only if the Business Support row to Enterprise risk, "Security risk" (Management map line 366), covers Business Support's own security risk, so that the aggregate view has no gap. |
| bss5-059 | Can live with | Yes, it applies to the Technical Team | P-32 A sets one quarterly report per team. mgmt4-040 B declines a second report in the same quarter. A risk that cannot wait goes as an emergency referral. This matches pt5-044. |
| bss5-062 | Can live with | Edge 1: yes. Edge 2: yes, the target node is `mgmt:capability/risk-insight-sharing` | Both edges record flows that are already settled (bss4-047, mgmt4-041). Edge 2's target is the Enterprise risk capability that emits `risk-insight-issued`, and it is already in the graph. |
| tech5-034 | Can live with | A, with `record-risk-insight` as the only operation name | The contract follows the pattern of Business Support's `enterprise-risk-to-bss-project-management-team-risk-report`. Treatments come back on the same row as risk insight, so there is one row each way. For the name, see X24. |
| pt5-044 | Can live with | B | No extra report: a new risk goes into the next quarterly report of P-40, and a risk that cannot wait goes as an emergency referral. |
| pt5-047 | Can live with | A | The Product Team's `recovery-exercising` sits beside the two Management capabilities already on stage 8 (`corporate-continuity-planning`, `continuity-plan-exercising`). None of their meaning changes. |
| pt5-066 | Can live with | A, `pt:operation/team-risk-reporting/record-risk-insight` | The same operation as every other team (mgmt5-035). |
| X1 | Can live with | B on both mgmt5-024 and mgmt5-025 | I join B, so no side remains on X1 from Compliance. |
| X2 | Can live with | A, or B on the condition stated under bss5-058 | As bss5-058. |
| X8 | Can live with | mgmt5-012: A with my wording change. bss5-047: A with my row wording | As mgmt5-012 and bss5-047. If both changes are accepted, X8 closes on my side. |
| X9 | Can live with | B | This is a reading point only. All three agents answered B, so no action is needed. |
| X19 | Not a team question (P) | None | It depends on The Board's choice on bss5-065 (P). If The Board chooses B, Compliance will check the reason text together with `bss-data-management-security`. Any threshold for "small team" is policy content. |
| X24 | Can live with | A, `record-risk-insight` | The tool design, mgmt5-035 and pt5-066 already use it. `contracts/team-risk-reporting.md` open question 7 should be brought into line with it. |

## Cross-team conflicts

None. Accepting `bss-legal`'s new row (bss5-047) closes the one point where my round-1 answer and Business Support's map differed. The mgmt5-015 and mgmt5-016 objections concern only Compliance's own operations. If `bss-legal` accepts a separate intake operation, they close; if not, they stay open between `bss-legal` and this agent.
