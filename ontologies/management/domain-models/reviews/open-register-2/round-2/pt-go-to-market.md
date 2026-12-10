---
id: mgmt:domain-model/review/open-register-2/round-2/pt-go-to-market
status: draft
owner: Product Team (Go-to-Market)
---

# Round 2: pt-go-to-market

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| pt2-003 | Can live with | candidate | My own round 1 answer: the Account executive's part in a launch is now held as `owned_by` on `pt:capability/sales-readiness-confirmation`, so the older `relates_to` on `product-launch-coordination` only duplicates it. |
| pt2-023 | Can live with | candidate | Sales & customer contracts agrees to the row to Customer support as drawn (Product Team context map line 114); the contract register holds the service levels promised to each customer (Go-to-Market subdomain table), so Customer support reading them is the intended use. |
| pt2-032 | Can live with | candidate | The fields match those I gave for Pricing & subscriptions' side, and the confirmation reaches us through the `requires` edge FINAL-SET pt-052 already settled, so no new row is needed. |
| mgmt2-010 | Can live with | candidate (A) | `precedes`, not `requires`, because most prices never leave the team; the edge applies only to a price, credit or refund outside the team pricing limit, as FINAL-SET pt-022 records. |
| mgmt2-058 | Can live with | candidate (B) | Pricing & subscriptions records no count and owes no report; each exception is already recorded once in `mgmt:capability/above-limit-price-decision`. How Governance reads those records in `delegated-limit-setting` is Governance's side and its Proposal. |
| bss2-026 | Can live with | candidate | Matches Sales & customer contracts' side: unavailability passes to another listed holder, a decline on the merits returns to us with the reason and we may revise and ask again; never sent to Governance as above the limit, consistent with Conflict 10. |
| bss2-027 | Can live with | candidate (A) | Conflict 10 has Sales receive the signed result; our register keeps the contract and the fact and authority of signing, while the signature record stays with Contract support. Retention period is policy content for Records management & retention, not ours. |
| pt2-007 | Can live with | candidate | The `parallel_with` edge is superseded by `contract-signature-routing` `requires` `bss:capability/signature-routing` (Conflict 10); `bss-legal` agrees for Business Support's side. |
| pt2-028 | Can live with | candidate | The row exists in both maps (Product Team line 226; Management line 241); the register's "no row" was stale text. |
| pt2-030 | Can live with | candidate | My own round 1 answer; part (2) stays parked as pt2-021 (P) and part (3) stays a Proposal. The widening of the row to two-way still needs agreement from `mgmt-finance-investor-relations` for the Revenue collection & billing operations side. |
| pt2-034 | Can live with | candidate | Agreed or already settled reads the same (Go-to-Market 16 with FINAL-SET pt-057). I can also live with `mgmt-finance-investor-relations`' addition that the Management row (line 273) name Sales & customer contracts as the Product Team subdomain. |

## Cross-team conflicts

None. pt2-028 and pt2-034 rested on stale register text, not a position, as reported in round 1.
