# mgmt-finance-investor-relations: round 4b findings

Decisions cited are rows of `ontologies/management/domain-models/decisions-steward-survey.md` ("F&IR n" = "Finance & Investor Relations n"). Proposals only.

| Journey id | Stage | Kind (1-6) | Source | Proposal |
| --- | --- | --- | --- | --- |
| mgmt:journey/capital-raise | 2 | 3 | F&IR 2 (raise terms agreed by Management Team consensus, then approved by the board through Board reporting) | Add roles `mgmt:role/management-consensus-facilitator` and `mgmt:role/board-member` (accountable sides of the two capabilities the stage uses). Gap stays: F&IR 2 settles who approves the terms, not who decides to raise. |
| mgmt:journey/capital-raise | 5 | 6 | F&IR 2 ("a signatory on Governance's list signs") | Remove the gap sentence "Signature authority for financing documents is not recorded." Keep the first sentence. |
| mgmt:journey/capital-raise | 5 | 4 | F&IR 2 (terms agreed by consensus, then the board) | Add `mgmt:capability/consensus-decision-making`, `mgmt:capability/board-reporting` and `mgmt:capability/signing-authority-register` to stage 5; add roles `mgmt:role/management-consensus-facilitator`, `mgmt:role/board-member`, `mgmt:role/corporate-secretary`. |
| mgmt:journey/capital-raise | 6 | 2 | F&IR 14 (outside counsel prepares offering filings before the compliance gate) | Add `mgmt:capability/financing-counsel-instruction` to stage 6. |
| mgmt:journey/non-payment-stop-and-resume | 3 | 6 | F&IR 5 (Revenue collection sets the stop; the product's billing integration applies it automatically and reports back) | Add `pt:capability/billing-integration-operation` to stage 3 and remove the gap. |
| mgmt:journey/non-payment-stop-and-resume | 5 | 6 | F&IR 6 (a subscription stopped past a set period ends; Customer success & accounts off-boards) | Old gap: "When an unpaid stopped subscription ends and passes to off-boarding is not decided." New gap: "The length of the set period after which a stopped subscription ends is not set (the rule is F&IR 6)." Also add `pt:capability/billing-integration-operation` (applies the resumption, F&IR 5). |
| mgmt:journey/product-billing-setup | 2 | 6 | Domain map, Revenue collection & billing operations ("its configuration and data sit here"); F&IR 13 | Old gap: "Both graphs hold a billing service configuration capability; the domain map puts the configuration and data in Revenue collection & billing operations. Who may change a plan's configuration is not stated." New gap: "Who may change a plan's configuration is not stated." |
| mgmt:journey/product-billing-setup | 5 | 1 | F&IR 13 (Billing service configuration sets a new plan's sales tax treatment before the plan goes live) | Move stage 5 (sales tax set-up) to follow stage 2, before integration and revenue mapping. |
| mgmt:journey/product-financial-wind-down | 3 | 2 | F&IR 8 (ending a team's vendors at a product's end sits in `pt:capability/product-retirement-execution`, which hands final invoices to Payables and cards to company card administration) | Add `pt:capability/product-retirement-execution` and role Retirement coordinator to stage 3. Needs agreement from `pt-finance` on whether `pt:capability/team-vendor-exit-planning` stays. |
| mgmt:journey/period-close | 4 | 6 | F&IR 10 (the cost allocation method is an accounting policy in Accounting & financial reporting that Business Support advises on and applies) | Remove the gap. |
| mgmt:journey/annual-financial-statements-and-audit | 4 | 6 | F&IR 12 ("filings that need final figures require board-approved statements") | Remove the gap (the board approves the statements). |
| mgmt:journey/profit-participation-determination | 3 | 6 | Financial Advisory 9 (cited in the gap itself) | Remove the gap: it states a decision, not an open point. |
| mgmt:journey/employee-expense-reimbursement | 3 | 6 | F&IR 4 (all payments due come through Payables); domain map, Payables ("reimbursing employee expenses") | Remove the gap. |
| mgmt:journey/tax-and-statutory-filing-cycle | 4 | 6 | F&IR 11 (one outside tax firm prepares returns; a Finance role approves) | Old gap: "Who signs returns for the corporation is not recorded; whether an outside tax preparer is used is not decided." New gap: "Who signs returns for the corporation is not recorded." |

No other findings: I consent to the rest.
