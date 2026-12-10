---
id: mgmt:review/open-register-3-round-2/mgmt-finance-investor-relations
status: draft
owner: Management Team
---

# Round 2: mgmt-finance-investor-relations

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| bss3-030 | Can live with | already settled (A: yes) | My consent to Q-095 is recorded in `open-register-2/confirm-apply/apply-2/mgmt-finance-investor-relations.md`; the correction request goes to Accounting & financial reporting (`team-and-consolidated-bookkeeping`). Only the W steps remain (stage 3 gap, Business Support map line 329 and its Management mirror). |
| mgmt3-028 | Can live with | candidate (a), with `mgmt-risk-compliance`'s `branch: main` added to the props | Both answers draw the same edge on the main branch of `suspected-financial-fraud` (Q-026); my `basis` and `note` and its `branch: main` fit together. |
| mgmt3-029 | Can live with | candidate (a), conditional `requires` | My `note` and `mgmt-strategy-governance`'s `props.condition` say the same thing; use both. It matches precondition 6 of `team-purchase-payment` (Q-024, C-15). |
| mgmt3-044 | Can live with | **A** (retire, remove the citation from `financial-fraud-investigation`). I cannot live with B as worded. | The only citation left is my `financial-fraud-investigation` (`errors.md` line 678). Under guarantee 4 and policy `disputes-and-claims-handled-in-disputes-claims`, the investigation only reports the failure and loss on the decided row to Disputes & claims (Risk & Compliance 15), and intake decides whether it is a claim; stopping the report on an undecided point would hold up a decided hand-over. B lists `financial-fraud-investigation` as a raiser, and the other two contracts no longer raise it (C-19). What would change my mind: B without `financial-fraud-investigation` among the raisers, kept only by a capability that still has the open point. |
| mgmt3-047 | Can live with | (b), in either code form | Both answers agree on the shape: the above-limit case becomes a `not-ready` stop, and only "the limit has no value" stays `undecided` until mgmt3-075. I prefer my new `mgmt.not-ready.above-limit-credit-or-refund-not-decided`, which mirrors pt3-019, where Payables keeps a Management code. I can also live with `pt.not-ready.above-limit-item-not-decided`, as `pt-customer-experience` proposes, since the cross-domain contract already raises it on both sides. Governance's answer reaches Customer success & accounts (pt3-025) and then comes to me with the request, which is what my answer assumed (B4). |
| mgmt3-052 | Can live with | candidate (b) | Same result as `mgmt-risk-compliance`'s answer: the graph has no `uses` edge, so only the contract `regulatory-filings-and-inspections.md` (lines 98 to 102) changes. My Proposal to add `outbound-disclosure-compliance-check` at stage 6 stays a separate Proposal and is not a condition. |
| mgmt3-055 | Can live with | candidate (a): both directions, one capability | This is my answer. It still needs consent from `mgmt-strategy-governance` (leads transactions) and `mgmt-risk-compliance` (the disclosure gate). |
| mgmt3-056 | Can live with | already settled (a: confirm) | My consent covered both legs of Q-095: a disputed figure that does not feed pay is corrected in Accounting & financial reporting, by a correcting entry through the period close, when the books are wrong (Finance & Investor Relations 10). |
| pt3-049 | Can live with | candidate (`mgmt-human-resources` and `pt-finance`, same direction) | An allocation in a pay run is never edited, and a revision is a new record that refers to it. That matches how the books correct anything: a new correcting entry, never an overwrite. On my side, the books record the difference when Payroll pays it. Whether a decrease is recovered stays with the P row mgmt3-088. |
| pt3-046 / code 40 | Can live with | candidate narrowing | No Management row carries a customer-requested off-boarding into Revenue collection & billing operations. The rows that exist are 296 (billing data), 332 (stop or resumption) and 333 (end of a stopped subscription, out to the team). An observation, not a condition: if a subscription ended in Pricing & subscriptions reaches central billing through the product's billing integration (row 296), the code may later retire. `pt-customer-experience` and `pt-go-to-market` would have to agree that. |
| pt3-048 / `billing-and-revenue-data-source-undefined` | Can live with | candidate (keep until the row is agreed); I agree the row, worded as in the Proposal below | Finance & Investor Relations 5 says the Product Team can see its billing. Giving its own product's billing data to its Business analytics fits that and gates nothing. Before the code retires, the row needs agreement from `bss-data-management-security` on customer personal data and from `context-map-cartographer` to draw it on both maps. |
| Conflict A12 (mgmt3-052) | Can live with | side (b): bring the contract in line with the graph | This sits inside the Management Team, and `mgmt-risk-compliance` and I give the same answer. |

## Proposals

- **pt3-048, row wording (Proposal).** Revenue collection & billing operations → Business analytics (Product Team): "Billing and revenue data for the team's own product only, as collected by the billing service (invoices, payments, subscriptions, credits and refunds, chargebacks, stops and resumptions), read-only; not the booked revenue, which comes from the books; customer personal data only as Business Support's privacy policy allows". It goes out to the team. It builds on Finance & Investor Relations 5 and the existing row 296. To adopt it: `pt-go-to-market` must accept the wording, `bss-data-management-security` must agree it on personal data, and the row must be drawn in both teams' context maps.

## Cross-team conflicts

None. Two points to watch:

- **mgmt3-047 (B4).** If Governance's answer were sent straight to Revenue collection instead of coming with the request from Customer success & accounts, the input of `refund-and-credit-issuance` would change. pt3-025, as worded, does not do that.
- **pt3-048.** The new row would give a Product Team collected billing figures beside the explained P&L it gets from `bss-financial-advisory`. My wording labels the row "not the booked revenue" so that the two cannot be read as competing sources of revenue figures. If `bss-financial-advisory` sees a clash, it should say so in this round. It would change the outcome of stage 1 of `pt:journey/commercial-results-reporting`.
