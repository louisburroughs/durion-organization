---
id: mgmt:review/open-register-3-round-3/pt-finance
status: draft
owner: Product Team (Finance)
---

# Third open register, round 3: pt-finance

Domain: Finance (Team budget & P&L; Profit participation allocation; Purchasing & outside services). Brief: [`../ROUND-3.md`](../ROUND-3.md). Two items name `pt-finance`, both confirmations. No policy content or role question is answered here.

| Id | Response | Wording | Reason |
| --- | --- | --- | --- |
| pt3-032 | Can live with | As in `ROUND-3.md`: add the Product Team row Purchasing & outside services → DevOps, "the decision to leave the vendor (the approved vendor exit plan)", one-way. | This is Finance's round-1 answer (`round-1/pt-finance.md`). Both ends are Product Team subdomains in different domains, so the agreed message needs a row; it carries the input of `pt:capability/vendor-data-recovery` precondition 2 and matches the edge `vendor-data-recovery` `requires` `team-vendor-exit-planning` (C-26). One map only (the Product Team's). Who approves the exit plan stays with R row pt3-077. |
| pt3-047 / `capacity-cost-tracking-source-undefined` | Can live with | Retire, with `pt-product-development`'s Proposal (`ROUND-2-OUTCOME.md` section 2.2): DevOps reads tracked capacity cost from the cloud and technology providers' own usage and cost figures and sends it on the existing row "DevOps \| Team budget & P&L \| Capacity cost" (Product Team `context-map.md` line 102); reconciling it against the spend the Management Team reports back is Team budget & P&L's job. | The row already exists (Finance 6), and reconciling costs against the books Management keeps belongs in Team budget & P&L (`pt:capability/budget-tracking-and-variance`, with `product-p-l-review`), not in DevOps. Finance reads the reported spend and never changes the books, so no new link to Accounting & financial reporting is needed. If the apply adds a guarantee or input naming the reconciliation, it belongs in `budget-tracking-and-variance`'s contract; that is a wording detail for the apply, not a condition of consent. |

## Objections

None.
