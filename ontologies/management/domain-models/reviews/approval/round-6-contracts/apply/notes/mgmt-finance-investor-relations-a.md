# Round 6 apply notes: mgmt-finance-investor-relations-a

## Tool designs and graph (not applied here)

- `accounting-financial-reporting-to-disputes-claims-fraud-finding-that-caused-a-loss`: the `consumes` entry for `fraud-loss-reported-for-claim` is still to be added in `lawsuit-and-claim-intake`'s tool design (mgmt-risk-compliance-b:221; contract Open questions 3).

## Error codes (errors.md)

- `accounting-policy-maintenance`: a code of its own is needed for "A material policy is to be set and the Management Team has not agreed it by consensus" (now borrowing `mgmt.not-ready.accounting-policy-not-set`; mgmt-finance-investor-relations-a:45).

- `billing-service-configuration`: the two rows recording `mgmt.undecided.billing-configuration-split-with-team-plan-setup` and `mgmt.undecided.pricing-limit-check-at-configuration` as "no longer raised" were deleted (mgmt-finance-investor-relations-a:80; Go-to-Market 5). If no other contract uses them, retire both in errors.md.

- `central-revenue-collection`: a code is needed for "A receipt carries no product or subscription identifier, or one that matches no team, or is a late receipt for a product that has ended" (behaviour decided, Finance & Investor Relations 7; mgmt-finance-investor-relations-a:117).
- `company-card-administration`: a code is needed for "Card spend is to be settled while a fraud control holds it" (behaviour decided, Finance & Investor Relations 9; mgmt-finance-investor-relations-a:133).
- `credit-facility-management`: a code is needed for "A facility is to be put to the board and the Management Team has not agreed the borrowing by consensus" (behaviour decided, Finance & Investor Relations 2); whether `mgmt.not-ready.management-consensus-not-reached` (used by capital allocation) applies here is open (mgmt-finance-investor-relations-a:143).
- `due-diligence-support`: the meaning of `mgmt.not-ready.due-diligence-release-not-approved` is to be widened to cover financial diligence findings on a counterparty going to Strategy (mgmt-finance-investor-relations-a:157); the row stays *Proposed* until it is.
- `employee-expense-reimbursement`: a code is needed for "A claim held by a fraud control is to be reimbursed, or released by the claimant" (behaviour decided, Finance & Investor Relations 9; mgmt-finance-investor-relations-a:170).

## Unclear or merged rows

- `due-diligence-support`: precondition 4 and the Links line still say "row 167"; no findings row names them, so they were left. The row is now the context-map row Strategy – New investor relations (line 174).

- `capital-planning-to-enterprise-risk-financial-exposure`, Required: the fix is open (mgmt-finance-investor-relations-a:94; what risk insight contains and when it comes back is not recorded). The row is marked *Proposed* and says risk insight comes back; no Required row for the insight was written. The "As above" timing in the commitment row was written out (the funding gap row now carries the "at once" clause for a shortfall only).

- `billing-service-configuration`, Inputs "The team pricing limit": the row was deleted (first option of mgmt-finance-investor-relations-a:75; not checked here, Go-to-Market 5, guarantee 6).

- `accounting-policy-maintenance`, Links "Cross-domain contracts it relies on": open (whether `bss:catalog/contract/cost-allocation` realizes the row Business Support Team – Accounting & financial reporting is Business Support's to confirm; mgmt-finance-investor-relations-a:49). Text left.

- `profit-participation-rules`, Exposed row 1: mgmt-finance-investor-relations-a:22 applied, with C-04 from bss-financial-advisory:101 added in brackets; the rest of :101 is not applied (two wordings of one cell).
- `profit-participation-rules`, Error row "A rule turns on a definition that is not set": :25 wording applied with the P-37 citation from bss-financial-advisory:103.
- `profit-participation-rules`, Required: bss-financial-advisory:100 (a Required row for "a disputed figure where the books are wrong") is open; no text added.

## Progress

done: mgmt:catalog/contract/accounting-financial-reporting-to-disputes-claims-fraud-finding-that-caused-a-loss, 2 marked proposed, 2 changes
done: mgmt:catalog/contract/accounting-financial-reporting-to-employment-separation-fraud-findings-about-an-employee, 0 marked proposed, 4 changes
done: mgmt:catalog/contract/accounting-financial-reporting-to-enterprise-risk-fraud-loss-and-risk-entry, 3 marked proposed, 3 changes
done: mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules, 2 marked proposed (Permitted interactions kind already marked), 8 changes
done: mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-team-books-and-actuals, 5 marked proposed (kind of interface already marked), 6 changes
done: mgmt:catalog/contract/accounting-policy-maintenance, 15 marked proposed, 6 changes
done: mgmt:catalog/contract/billing-operations, 13 marked proposed, 4 changes (and *new* marks dropped)
done: mgmt:catalog/contract/billing-provider-management, 16 marked proposed, 4 changes (and *new* marks dropped)
done: mgmt:catalog/contract/billing-service-configuration, 13 marked proposed, 7 changes (and *new* marks dropped)
done: mgmt:catalog/contract/calculated-allocation-confirmation, 3 marked proposed, 3 changes
done: mgmt:catalog/contract/capital-allocation, 6 marked proposed, 1 change
done: mgmt:catalog/contract/capital-planning-to-enterprise-risk-financial-exposure, 7 marked proposed, 8 changes
done: mgmt:catalog/contract/capital-planning-to-product-portfolio-management-funding-envelopes, 1 marked proposed (Exposed notice row already marked), 6 changes
done: mgmt:catalog/contract/cash-flow-and-treasury-management, 13 marked proposed, 2 changes
done: mgmt:catalog/contract/central-revenue-collection, 12 marked proposed, 3 changes (and *new* marks dropped)
done: mgmt:catalog/contract/company-card-administration, 18 marked proposed, 3 changes (and *new* marks dropped)
done: mgmt:catalog/contract/credit-facility-management, 12 marked proposed, 2 changes
done: mgmt:catalog/contract/due-diligence-support, 13 marked proposed, 7 changes (and *new* marks dropped)
done: mgmt:catalog/contract/employee-expense-reimbursement, 23 marked proposed, 0 changes (*new* marks dropped)
done: mgmt:catalog/contract/existing-investor-relations-to-strategy-investor-feedback, 9 marked proposed, 5 changes (mgmt-strategy-governance-d:147 agreed and applied; it settles :175, so that cell is not marked)
