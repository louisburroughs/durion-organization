---
id: mgmt:review/open-register-5-round-2/pt-management
status: draft
owner: Product Team
---

# Round 2: pt-management

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| mgmt5-006 | Can live with | A (also B) | A matches the stall-notice operation and event I gave on pt5-042 (`send-stall-notice`, `escalation-stalled`). The capability and the content (matter reference, "stalled", the step it is at; P-09) are the same in both, so I can live with B if Governance prefers it. On our side `pt:operation/deadlock-escalation/record-escalation-outcome` consumes whichever id is chosen. |
| mgmt5-008 | Can live with | (a) | The row from Responsibilities & TMLUs to Workplace technology & support is already two-way (Product `context-map.md`, mgmt3-041), and the team that asked needs to know the account has a holder again; the event carries no credentials or reasons. **Proposal:** on our side, `pt:operation/responsibility-allocation/record-emergency-access-use` consumes it, next to the existing `request-emergency-access`. |
| mgmt5-030 | Can live with | (a) | Keeping the narrowed code changes nothing in the Product Team's `emergency-referral-and-response`. What a binding decision may cover during an emergency is a rule (P), for The Board through a later register, not for this round. |
| mgmt5-035 | Can live with | As written | It names the same consuming operation I proposed on pt5-066: `pt:operation/team-risk-reporting/record-risk-insight`. |
| bss5-054 | Can live with | Both answers (return: yes) | Same act as my round-1 answer. I can live with Business Support's two return events (`terms-agreed`, `partner-contract-signed`) instead of one notice, as long as they carry business documents only, with no personal data. I confirm the Product Team request events it proposes (`request-recruiting-partner-search`, `request-recruiting-partner-engagement`, caller `pt:role/membership-coordinator`): they follow the settled Q-112 pattern in `member-selection-and-hiring.yaml`. |
| bss5-058 | Can live with | A, for the Product Team's report | "Security" means one thing across P-22 and P-32; the Product Team report lists a summary line that points to the Security policy & risk record, with no assessment detail. `bss-team-management` limits B to Business Support's own report and leaves the Product Team half to me, so I do not object to B there; if The Board reads P-32 as needing one form for every team, that is a P question, not ours. |
| tech5-035 | Can live with | B (one contract per team) | The Product Team keeps its own escalated-matters and hiring-escalation contracts; the same content items, worded alike, keep the three teams consistent without one team owning another's contract. |
| tech5-036 | Can live with | A | P-35's six items are about escalation from any team other than the Management Team, and the settled path (`../open-register-3/REVISIT.md`) is the same for the Technical Team. Item 5 keeps the hiring exception as input (K-03). |
| tech5-043 | Can live with | A, the event part only | Membership & hiring needs to know the move will not happen, and the event names the member with no reasons, which is the least personal data it can carry. The Product Team consumes it on the existing member hand-over contract; no Talent pathway steward operation is needed. |
| pt5-042 | Can live with | A, B or C | The event ids belong to `mgmt-strategy-governance`, which owns `mgmt:capability/escalated-deadlock-resolution`; I proposed B but do not hold to it. Two conditions for any option: the decision event says whether it binds or, on a hiring decision, is input only (K-03), and "board" in the second event means Durion's board of directors, not The Board (two boards, 11 December 2026; see X10). |
| pt5-044 | Can live with | B | No extra report: the Product Team sends only the quarterly report of P-40, and a risk that cannot wait goes as an emergency referral, as bss4-060 sets for Business Support. |
| pt5-046 | Can live with | A or B; C too | All three agree it is an input fact with no context-map row, and that the receiving team's `pt:role/consensus-facilitator` records it in that team's own Consensus decisions & escalation. Where it sits in `pt:journey/product-transfer` (precondition of stage 1, or a new first stage) is for `pt-product-evolution`, which owns the journey. |
| pt5-048 | Can live with | A | The Team governance liaison carrying the completion report to the Management Team fits its role; the Retirement coordinator preparing it is `pt-product-evolution`'s side. |
| pt5-051 | Stand aside | None | None of the three pairs includes Management. The owner is `context-map-cartographer`, with the agents of those domains (`pt-product-evolution`, `pt-customer-experience`, `pt-go-to-market`, `pt-product-ontology`, `pt-product-development`). |
| pt5-057 | Can live with | A, with either replacement code | My stake is only that the team's consensus for the study is recorded by the Consensus facilitator in Consensus decisions & escalation; both answers say so. Reusing the existing code or adding a new one is for `pt-customer-experience` and `pt-product-ontology`. |
| pt5-058 | Can live with | As written (either capability split) | Both answers have the team's consensus recorded by the Consensus facilitator, as P-42 says. Which research capability records the fresh consent is outside my domain. |
| pt5-066 | Can live with | A | My own answer: `pt:operation/team-risk-reporting/record-risk-insight` consumes `risk-insight-issued`; accountable role Work coordinator. The operation name matches X24 side A. |
| pt5-067 | Can live with | B | My own answer: older review notes and the retired board contract stay as dated records; "mediation" and "direction" are reworded only in live files. `knowledge-steward` still needs to answer. |
| X2 | Can live with | A (see bss5-058) | Same as bss5-058. |
| X9 | Can live with | B (no split remains) | Same as pt5-044. |
| X23 | Can live with | Any side, as owned by Governance | Same as pt5-042 and mgmt5-006: decision event A, B or C; stall-notice operation A (B also acceptable). |
| X25 | Not a team question (R) | None | Which role gives the member count is a role question (pt5-079 is an R item for The Board). My round-1 options stand there; I see no split with the other teams' recommended proposals. |

## Cross-team conflicts

None new. X10 (the two-boards wording in `tools/operations/escalated-deadlock-resolution.yaml` and the pt5-042 row) touches pt5-042's second event; it is for `steward-management`, and I note the condition in the pt5-042 row above without resolving it.
