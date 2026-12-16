# Round 6 apply notes: pt-finance-a

## Error codes

- `pt.undecided.bonus-portion-remainder` (Product Team errors.md): narrow its meaning to drop the loss case (settled at participation level, fourth open register C-04 and P-37) and the held portion (P-28). Source: pt-finance-a:15.

- `mgmt.declined.bonus-allocation-item-failed-check` (Management errors.md, used by no contract): pt-finance-a:106 proposed it as the code for an allocation failing Payroll's check; mgmt-human-resources-c:183 (the code owner's side) instead names `mgmt.not-ready.bonus-allocation-facts-missing` or `mgmt.not-found.allocated-person-not-on-payroll`, with a code "still to be added" for a person not in the team or a total over the bonus portion. Applied HR's wording in `profit-participation-allocation-to-payroll-benefits-bonus-allocations`, Error behaviour row 4. For `mgmt-human-resources`: whether `item-failed-check` is that still-to-be-added code, and whether `allocated-person-not-on-payroll`'s next step ("what applies to a person who has left is open") now follows P-58/K-15 (a leaver is paid pro rata).

## Graph edges

- `pt:capability/outside-service-contracting` precedes `bss:capability/purchase-requirements-definition` (product-team graph.yaml, basis "Stage 1 before stage 4" of contract-request-to-signature): the basis is gone; whether the edge stays is a graph change for the steward. The edge stays for now (CHANGES.md B3). The contract row added says "Open". Source: pt-finance-a:71, B3.

## Other teams' files

- `bss:catalog/contract/product-economics-profit-participation-to-profit-participation-allocation-profit-participation`: whether it still names Profit participation allocation as the landing point of "team P&L explained" (now Team budget & P&L, bss2-021; Q-089) is for `bss-financial-advisory`. Source: pt-finance-a:79.

## Unclear fixes left as written (marked proposed or noted)

- pt-finance-a:71 (outside-service-contracting, Related capabilities): the choice was open; CHANGES.md B3 settled it, so both rows were added (purchase-requirements-definition marked Open per B3; product-purchasing "Stage 5 before stage 6. Mere order; listed for the graph", from the graph edge note).

- pt-finance-a:9 (bonus-structure-design, Inputs "A failing item returned by Payroll & benefits"): applied CHANGES.md (b) wording for Payroll's check. The bonus-structure-design specification scenario "Payroll & benefits returns only a failing item, with reasons" still needs the same wording (specification is not a contract file; left to the steward).
- pt-finance-a:15: exact wording was open; removed the loss clause from the error row and replaced "and the loss case" in open question 4 with the row's own reason (C-04, P-37).

- pt-finance-a:94 (product-purchasing, Related capabilities): adding `product-purchasing` precedes `mgmt:capability/above-limit-purchase-decision` and `architecture-and-framework-selection` precedes `product-purchasing` "listed for the graph", or leaving them out under the section's journey scope, was left open by the row and is not settled in CHANGES.md. No rows added; for the steward.

- pt-finance-a:109 and pt-product-evolution-b:214 (R&D fund contract): both applied. The receiver in Product roadmap & improvement is now written as settled in open question 2 (Product Evolution's own side, resting on the graph and the roadmap-prioritization input), but the "as an input to the prioritization proposal" clause in the Permitted interactions row stays marked *Proposed:* because its basis is a graph edge and a draft contract, not a recorded decision. For the steward to reconcile.
- pt-finance-a:110 (R&D fund contract, Shared meaning "Committed R&D fund"): the row's reason ("not in a glossary") is out of date: the Product Team glossary has "Committed R&D fund" (proposed name), as pt-go-to-market-b:194 found for "Committed marketing fund". Term marked proposed; the Glossary cell "none" and the note were left as written, since no row gives the fix for this contract. Suggested fix, same as the marketing one: "none" -> "Product Team"; note -> "In the glossary; proposed name".

## Progress

done: pt:catalog/contract/bonus-structure-design, 5 marked proposed, 7 changes
done: pt:catalog/contract/budget-tracking-and-variance, 7 marked proposed, 3 changes
done: pt:catalog/contract/financial-risk-reporting, 9 marked proposed, 4 changes
done: pt:catalog/contract/marketing-fund-allocation, 8 marked proposed, 3 changes
done: pt:catalog/contract/operating-budget-planning, 4 marked proposed, 5 changes
done: pt:catalog/contract/outside-service-contracting, 8 marked proposed, 5 changes
done: pt:catalog/contract/product-p-l-review, 6 marked proposed, 2 changes
done: pt:catalog/contract/product-purchasing, 13 marked proposed, 0 changes
done: pt:catalog/contract/profit-participation-allocation-to-marketing-marketing-fund, 4 marked proposed, 1 change
done: pt:catalog/contract/profit-participation-allocation-to-payroll-benefits-bonus-allocations, 4 marked proposed, 7 changes (CHANGES.md (b) applied to Required row 1, the Payroll May row and, for consistency, open question 4)
done: pt:catalog/contract/profit-participation-allocation-to-product-roadmap-improvement-r-d-fund, 4 marked proposed, 2 changes
