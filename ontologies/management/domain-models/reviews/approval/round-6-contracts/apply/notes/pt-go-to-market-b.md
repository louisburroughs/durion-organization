# Round 6 apply notes: pt-go-to-market-b

done: pt:catalog/contract/new-account-handover, 7 marked proposed, 1 changes
done: pt:catalog/contract/opportunity-management, 8 marked proposed, 3 changes
done: pt:catalog/contract/payment-terms-and-service-suspension, 4 marked proposed, 3 changes
done: pt:catalog/contract/plan-and-subscription-design, 5 marked proposed, 4 changes
done: pt:catalog/contract/price-setting, 6 marked proposed, 4 changes
done: pt:catalog/contract/pricing-subscriptions-to-revenue-collection-billing-operations-billing-data, 4 marked proposed, 4 changes
done: pt:catalog/contract/pricing-subscriptions-to-team-budget-pl-revenue-expectations, 6 marked proposed, 3 changes (pt-finance-b:117-119 merged with pt-go-to-market-b:61, :66, :67)
done: pt:catalog/contract/product-brand-management, 8 marked proposed, 7 changes
done: pt:catalog/contract/product-launch-coordination, 5 marked proposed, 6 changes
done: pt:catalog/contract/product-positioning, 5 marked proposed, 7 changes
done: pt:catalog/contract/revenue-expectation-forecasting, 4 marked proposed, 6 changes
done: pt:catalog/contract/sales-channel-selection, 11 marked proposed, 3 changes
done: pt:catalog/contract/sales-customer-contracts-to-contract-support-customer-contract-approval, 2 marked proposed, 0 changes
done: pt:catalog/contract/sales-customer-contracts-to-customer-success-accounts-new-accounts, 4 marked proposed, 3 changes (pt-customer-experience-b:181 and pt-go-to-market-b:134 merged: "In the glossary")
done: pt:catalog/contract/sales-customer-contracts-to-sre-service-levels-promised-to-each-customer, 3 marked proposed, 3 changes (pt-go-to-market-b:139 yields to pt-product-development-b:193: SRE "May not" is decided by the reliability-monitoring scenario; not marked, the "*Proposed* reading" note deleted)
done: pt:catalog/contract/sales-readiness-confirmation, 1 marked proposed, 4 changes
done: pt:catalog/contract/sales-target-setting, 9 marked proposed, 3 changes
done: pt:catalog/contract/subscription-order-handling, 8 marked proposed, 6 changes (guarantee 12 per CHANGES R2-7; sources: P-30 to P-36 cited from open-register-3/BOARD-ANSWERS.md, pt3-048 from open-register-3/FINAL-SET.md, pt5-063 from open-register-5/FINAL-SET.md, file locations assumed from the register layout, not checked line by line)
done: pt:catalog/contract/usage-analysis, 5 marked proposed, 2 changes

## Error codes

- `pt.undecided.product-marketing-disclosure-gate`: its rows were deleted from `product-brand-management`, `product-launch-coordination` and `product-positioning` (pt-go-to-market-b:86, :97, :108; Business Support steward survey, Marketing & Analytics Enablement 9). If no other contract or tool design still uses it, retire it in the Product Team `contracts/errors.md` (first-register mgmt-099 rule). The tool designs `tools/operations/product-brand-management.yaml`, `product-launch-coordination.yaml` and `product-positioning.yaml` may still cite it; not edited here.

## Glossary

- Product Team `glossary.md`, "New account": "What makes a customer won is not defined" is out of date since second open register Q-134 (a customer is won when its signed contract is recorded in the register). Source: pt-go-to-market-b:134.
- Product Team `glossary.md`, "Revenue expectations": still marked "Definition to be confirmed with pt-go-to-market"; the contract's Shared meaning row is marked proposed until the glossary is confirmed. Source: pt-go-to-market-b:63.
- "The team's own approval of a customer contract" is not in the Product Team glossary (marked proposed). Source: pt-go-to-market-b:129.

## Graph

- None needed: the `requires` edges sales-channel-selection to consensus-decision-making and the `governed_by` edge sales-readiness-confirmation to launch-ready-means-minimum-lists-met are already in the graph (pt-go-to-market-b:125, :144); the contracts now say so.

## Other

- Not on this worklist, seen while applying: `price-setting` open question 1 still says "The Management Team sets the upper dollar cap at the first operating budget (K-18)"; CHANGES (d) words the cap as "set by rule (P-03), its figure fixed at the first operating budget and reviewed by the Management Team with each yearly budget (K-18)". No row asked for the change, so the text was left.
