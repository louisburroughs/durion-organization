# Round 6 apply notes: pt-finance-b

done: pt:catalog/contract/profit-participation-allocation-to-responsibilities-tmlus-bonus-structure, 3 marked proposed, 6 changes
done: pt:catalog/contract/profit-share-allocation, 7 marked proposed, 1 changes
done: pt:catalog/contract/purchase-submission-for-payment, 13 marked proposed, 1 changes
done: pt:catalog/contract/purchasing-outside-services-to-devops-vendor-exit-plan, 5 marked proposed, 3 changes
done: pt:catalog/contract/purchasing-outside-services-to-payables-purchases-for-payment, 10 marked proposed, 3 changes
done: pt:catalog/contract/r-d-fund-allocation, 6 marked proposed, 3 changes
done: pt:catalog/contract/revenue-and-cost-forecasting, 7 marked proposed, 3 changes
done: pt:catalog/contract/team-budget-pl-to-accounting-financial-reporting-agreed-budget, 2 marked proposed, 1 changes
done: pt:catalog/contract/team-budget-pl-to-product-portfolio-management-funding-requests, 2 marked proposed, 0 changes
done: pt:catalog/contract/team-vendor-exit-planning, 11 marked proposed, 3 changes
done: pt:catalog/contract/team-vendor-management, 8 marked proposed, 3 changes

## Error codes

- `pt:catalog/contract/profit-share-allocation`, Error behaviour row "An allocation already in a pay run is to be edited in place" (source row pt-finance-b:20, kind 2): the behaviour is decided (guarantee 9; pt3-049; P-47), but `pt.undecided.profit-share-split-revision` was narrowed in `ontologies/product-team/knowledge-catalog/contracts/errors.md` (line 215) to the funds-committed case. A non-`undecided` code for the bonus case is needed in errors.md; the steward names it (open, no text given). Until then the row keeps the old code and is marked *Proposed.* in the contract.

## Not applied here

- CHANGES.md names pt-finance-b:114 to 116 (in place of mgmt-shared-operations-a:175); those rows are not in this worklist (it ends at row 94), so nothing was applied for them in this part.
