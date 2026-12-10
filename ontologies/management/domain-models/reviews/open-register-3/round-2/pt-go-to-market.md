---
id: mgmt:review/open-register-3-round-2/pt-go-to-market
status: draft
owner: Product Team (Go-to-Market)
---

# Round 2: pt-go-to-market

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| bss3-029 | Can live with | candidate (A: remove the stage 5 gap; add the D-13 hand-off to `hands_to`; no branch) | D-13 already gives the above-limit price a branch in Go-to-Market's `pt:journey/price-and-plan-change`. The advice journey only needs to point to it, and the request to Governance stays with the team. |
| bss3-032 | Can live with | candidate (two contracts, one per row, two events) | One contract per drawn row keeps each side's guarantees with its row. Go-to-Market will name the inbound request event in the Pricing & subscriptions contract. Keeping a proposed product's advice apart from a live product's pricing is right. |
| bss3-047 | Can live with | candidate (No: a contract request goes straight to Contract support) | This is the answer I gave in round 1. A drawn row and a consumer (`contract-drafting.yaml`) already exist. I take no position on Business Support's separate, optional usage-recording Proposal; that is `bss-legal`'s and `bss-service-management`'s. |
| pt3-019 | Can live with | candidate (use `pt.not-ready.above-limit-item-not-decided`) | One Product Team code for "above the limit, awaiting Governance" serves both the purchase and the price branches (D-13). It is the same code Go-to-Market uses for an above-limit price. |
| pt3-020 | Can live with | candidate (A: drop `pt:role/delivery-engineer`, rename stage 6) | This is my own round-1 answer, resting on C-30. It still needs `pt-product-development`'s consent, and The Board confirms the stage change. |
| pt3-024 | Can live with | B (remove the Business analyst as a caller of `list-feedback`) | Q-140 lets consolidated feedback cross only as stated needs, and no row carries the body of feedback to Business analytics. I can also live with `pt-customer-experience`'s addition (the Q-140 fallback event naming no person unless the privacy check is done). I cannot live with A as it stands, because it reads the body without a row. A row to Business analytics, drawn with `bss-data-management-security`'s condition, would change my mind. |
| pt3-027 | Can live with | candidate (A: part of the advice request, no approval), with my four conditions from round 1 | The conditions keep an option's effect out of the budget and the forecast. They are the full text in `round-1/pt-go-to-market.md` and must travel with the item. `pt-finance` should confirm the "never to Operating budget planning" condition. |
| pt3-028 | Can live with | already settled (B: split, done in apply 2) | I preferred B. The Management side now names `mgmt:catalog/contract/compliance-to-sales-customer-contracts-trade-screening` with counterpart `pt:subdomain/sales-customer-contracts`. Only my tool design is left to catch up (see A8). |
| pt3-048 | Can live with | agreed (per code, below) | The per-code rows are my round-1 answers. |
| pt3-046 / code 39 | Can live with | candidate (keep) | Expansion beyond a customer's plan still has no agreed hand-over into Pricing & subscriptions or Sales. |
| pt3-046 / code 40 | Can live with | candidate (narrow) | Ending the subscription and stopping billing are the halves still to cross. The off-boarding half of the Customer success & accounts to Pricing & subscriptions row is covered by the widened label under pt3-048. |
| pt3-046 / code 44 | Can live with | candidate (keep) | A credit or refund that changes billing has no agreed hand-over from Customer success & accounts to Pricing & subscriptions yet. |
| pt3-046 / code 50 | Can live with | candidate (keep) | No stake beyond noting that account health data reaching Business analytics would need its own row. |
| pt3-046 / code 71 | Can live with | candidate (retire; no replacement) | The drawn row Marketing to Customer onboarding & education (Go-to-Market 10) carries the launch help-content side, as I said in round 1. |
| pt3-046 / code 88 | Can live with | candidate (keep) | An account review that reaches Sales (renewal, expansion) still has no row. |
| pt3-046 / code 38 | Can live with | candidate (keep) | Plans are set in Pricing & subscriptions. A change beyond them is a contract change through Customer terms negotiation, not yet a drawn hand-over. |
| pt3-046 / code 43 | Can live with | candidate (narrow to "the limit has no value or measure") | The above-limit case already has `pt.not-ready.above-limit-item-not-decided` (Q-093, D-13). The measure itself is a policy item (pt3-067, mgmt3-075) for The Board. |
| pt3-048 / `pt.undecided.subscription-change-handover-not-agreed` | Can live with | candidate (narrow; widen the line 112 label) | Needs `pt-customer-experience`'s consent on the label and `pt-product-evolution`'s on the wind-down half left in the code. |
| pt3-048 / `pt.undecided.subscription-change-outside-plan-rules` | Can live with | candidate (replace with `pt.declined.subscription-change-outside-plan-rules`) | It stays inside Go-to-Market. `pt-customer-experience` is the caller and should note it. |
| pt3-048 / `pt.undecided.billing-and-revenue-data-source-undefined` | Can live with | candidate (keep until the row is agreed) | Billing runs centrally (the Management Team collects revenue), so only `mgmt-finance-investor-relations` can agree the row back to Business analytics. |
| pt3-048 / `pt.undecided.launch-handover-not-agreed` | Can live with | candidate (keep until the row is drawn; Proposal: two-way row Product roadmap & improvement to Marketing) | The row is a Proposal and needs `pt-product-evolution`'s agreement before `context-map-cartographer` draws it. |
| Conflict A8 (pt3-028 / Q-032) | Can live with | Fix on the Go-to-Market side: in `customer-screening-referral.yaml`, change both `consumes` entries (lines 167 and 174) to `mgmt:catalog/contract/compliance-to-sales-customer-contracts-trade-screening`, and update the note on line 179 | The conflict as listed is out of date. `sanctions-and-export-screening.yaml` now names `pt:subdomain/sales-customer-contracts` and the new contract (lines 166 to 174). My side still names the old, retired contract id. This is a work item in my own tool design, not a choice. It changes no journey stage, owner or specification outcome. |

## Cross-team conflicts

None open. A8 is now one-sided: `ontologies/management/tools/operations/sanctions-and-export-screening.yaml` follows the split, and `ontologies/product-team/tools/operations/customer-screening-referral.yaml` still cites `mgmt:catalog/contract/compliance-to-product-engineering-trade-compliance-programme-and-screening`. Fixing it changes no journey stage, capability owner or specification outcome. It is a work item for the next apply. If it is not done there, park it in the Product Team domain map's open questions.
