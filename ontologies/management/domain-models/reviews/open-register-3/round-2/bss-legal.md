---
id: mgmt:review/open-register-3-round-2/bss-legal
status: draft
owner: Business Support Team
---

# Round 2: bss-legal

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| bss3-020 | Can live with | A (retire), candidate wording | Q-111 settles what a level without an agreement in force is (published as provisional), so the code has no meaning left. Contract support has no stake in the level itself; drafting the service agreement is unchanged. |
| bss3-036 | Can live with | already settled | The edge `pt:capability/vendor-data-recovery` `requires` `bss:capability/contract-ending-and-transfer-support` is in the Product Team graph, the Related capabilities row is in `contract-ending-and-transfer-support.md`, and C-26 in the Product Team `decisions-steward-survey.md` records Legal's agreement. Nothing more to do. |
| bss3-037 | Can live with | candidate (my round 1 wording) | Governance has already named both events in `ip-ownership-and-assignment-approval.yaml`; consuming them only closes the loop. IP assignment and registration stay Management Team decisions; Legal prepares and hands over only after approval. |
| bss3-038 | Can live with | A (yes), candidate (my round 1 wording) | Q-084 makes Technology research & experiments a requester on its own row; a research agreement is drafted as a partner contract and signed through Signature routing like any other. Needs consent from `tech-experimentation-innovation`. |
| bss3-039 | Can live with | A, candidate (my round 1 wording) | Q-046 says a reserved matter is referred, not escalated, so the stage 6 `uses` of `pt:capability/deadlock-escalation` does not fit. Legal names the reserved matter and Compliance but makes no referral and keeps no gate. Removing the edge changes the journey's stages, so it needs consent from `pt-management` and `mgmt-risk-compliance` (part B, B5). |
| bss3-041 | Can live with | candidate (widen the two rows, no new row) | Legal's half is "explained constraints (on request)" on the existing Regulatory & compliance advisory → Marketing methods & training row. That is advice on request, not a gate, which fits the subdomain. The privacy half is `bss-data-management-security`'s. |
| bss3-047 | Can live with | "No" (from `bss-service-management` and `pt-go-to-market`) | A deal's contract request already comes straight to Contract support on the "contract drafts for deals" row, and `contract-drafting.yaml` consumes the event. On the separate optional proposal (Contract support reports each deal request to Service usage recording): park it; I can live with it later if only a count of requests passes, never deal terms or customer names, which are confidential. |
| pt3-039 | Can live with | A, candidate | Using `product-handover` for a sale fits, as long as what passes is limited to the signed transaction contracts and the approved IP assignment, as the wording says. Legal drafts and supports those contracts; the Management Team signs them and Governance approves the IP assignment, so guarantees 4 and 6 hold. |
| pt3-041 | Can live with | candidate (narrowed wording) | The narrowing is right: whether an innovation must be recorded as Durion IP before sharing is a rule question for `mgmt-strategy-governance` (Product portfolio management owns Durion's IP). Setting that rule is policy content (P), not something this round decides; Legal will record IP once the rule exists. |
| tech3-023 | Can live with | B in part, candidate | No second `uses` of `strategic-partnership-planning` at stage 3 is right, since stage 2 has it. Contract counsel and the delegated contract signatory stay at stage 3, and signature follows Q-084. What a research agreement must settle is left as the gap, which is policy content and not for this round. |
| pt3-047 / `licence-advice-before-shipping` | Can live with | Replace (rule stated), candidate | Licence advice as an optional input with "no licence advice on record" marked in the inventory fits "enables rather than gates". The wording keeps the team bound by the licence either way, which is the legal obligation. |

## Cross-team conflicts

None. bss3-039 item 2 (removing the stage 6 `uses` of `pt:capability/deadlock-escalation`) changes a journey's stages and still needs `pt-management`'s consent (part B, B5 of `ROUND-2.md`). That is a pending consent, not a contradiction.
