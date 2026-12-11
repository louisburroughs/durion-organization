---
id: mgmt:review/open-register-5-evidence-review-pt-finance
status: draft
owner: pt:subdomain/profit-participation-allocation
---

# Evidence review: pt-finance (11 December 2026)

None of the new research notes supports a flag in Finance's files, so all five flags stay and no file was changed.

The flags cover two points:

- **Held bonus portions (P-28, fifth open register).** Keeping a bonus portion across years may fall under deferred-pay rules. The evidence pass lists P-28 among the flags the notes cannot support (`../EVIDENCE-PASS.md`, section 6). No research note in any team's library covers deferred pay.
- **Late supplier invoices after a product ends (P-37, third open register).** This is the window for booking late invoices, 90 days in option A. The evidence pass links P-33 to P-38 only to the unclaimed-property note (`mgmt:rag/research-note-unclaimed-property-which-state-may-claim`), and only for the suspense-money part. That note covers which state may claim unclaimed money and Delaware's abandonment periods. It says nothing about how long late invoices may be booked to a closed product, and section 6 says the timing figures have no source.

| File | Flag (P-id) | Result | Note cited / reason |
|---|---|---|---|
| `ontologies/product-team/knowledge-catalog/contracts/bonus-structure-design.md` (open question 4) | P-28 (deferred pay for a held portion) | Keep | No note on deferred pay. Section 6 lists P-28 as not supported. |
| `ontologies/product-team/knowledge-catalog/contracts/profit-share-allocation.md` (guarantee 10) | P-28 (deferred pay for a held portion) | Keep | Same as above. |
| `ontologies/product-team/knowledge-catalog/policies/team-allocates-its-own-profit-participation.md` (open question 2) | P-28 (deferred pay) | Keep | Same as above. |
| `ontologies/product-team/knowledge-catalog/contracts/purchase-submission-for-payment.md` (guarantee 6) | P-37, third register (late-invoice window) | Keep | The unclaimed-property note covers suspense money only, not the invoice window. Section 6 says the timing figures have no source. |
| `ontologies/product-team/knowledge-catalog/contracts/profit-share-allocation.md` (precondition 3) | P-37, third register (late-invoice window) | Keep | Same as above. |

**Counts:** clear 0, narrow 0, keep 5, conflict 0.

Two points stay open. The flag in the two P-37 contracts belongs to `mgmt-finance-investor-relations`, which recommended the window and states it in Period close (`mgmt:catalog/contract/period-close`). Finance's files only cite it. The P-28 flag needs a research note on US federal deferred-pay rules and the rules of the states where members work, plus where Canada differs. No such note exists yet.
