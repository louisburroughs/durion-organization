# Round 6 apply notes: bss-procurement-advisory

## Graph changes (for the steward)

- business-support graph.yaml (line ~24353): remove the edge `bss:capability/budget-and-limit-guidance` precedes `pt:capability/operating-budget-planning`; the product-team graph already holds the reverse edge (operating-budget-planning precedes budget-and-limit-guidance, Finance 5). Source: bss-procurement-advisory:16.

- For the steward, open (with `bss-legal`, `pt-finance`, `bss-data-management-security`): whether three edges whose basis was stage 4 of `bss:journey/contract-request-to-signature` (which no longer uses Purchase requirements definition, round 4b) stay: purchase-requirements-definition requires vendor-security-requirements (bss graph ~29034); purchase-requirements-definition parallel_with contract-drafting (bss graph ~25015); `pt:capability/outside-service-contracting` precedes purchase-requirements-definition (pt graph ~26363). Source: bss-procurement-advisory:32. The contract keeps the rows and marks them Open in its intro to Related capabilities.

- For the steward, open (with `pt-finance`, `tech-architecture-standards`): whether four edges of Vendor dependency advice whose basis was stages 1 to 3 of `pt:journey/team-vendor-exit` (which no longer uses it, round 4b) stay: `pt:capability/reliability-monitoring` precedes it; `tech:capability/model-provider-watch` precedes it; it parallel_with `tech:capability/build-or-buy-evaluation`; it precedes `pt:capability/outside-service-contracting`. The parallel_with edges to `pt:capability/team-vendor-exit-planning` and `bss:capability/sourcing-options-advice` hold in `bss:journey/vendor-dependency-preparation`. Source: bss-procurement-advisory:112.

## Error codes

- `bss.undecided.requirements-definition-at-contract-drafting`: its row is deleted from the Purchase requirements definition contract (the open question it recorded is settled, round 4b); the code is no longer used by any term of this contract and stays draft (retire it if no other contract uses it). Source: bss-procurement-advisory:34.

- `bss.undecided.delegated-limit-values`: its row is deleted from `sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice` (kind 2, Procurement Advisory 2: limits with no values are not an error). The code is still used by `sourcing-options-advice` Error row 4 (marked proposed). Source: bss-procurement-advisory:90.

## Applied beyond the rows (citation consistency)

- sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice: added `decisions-steward-survey.md (Procurement Advisory 2)` to `sources`, the basis of the kind 2 fix (row 90). The context-map paragraph uses bss-procurement-advisory:91's sentence; pt-finance-b:108's bullet 2 wording is the same row text, so the two rows are applied as one.

- purchase-requirements-definition: Inputs row 4 and Outputs row 5 "entry, open question 11" -> "9"; open question 2 "entry, open question 3" -> "1" (entry as accepted in 5b; same basis as rows 22, 23, 24 and 36). Open question 1 kept as "1. Settled: ..." instead of deleted, so the contract's other open-question numbers (cited in its tables) do not shift.

## Not applied here

- CHANGES.md B4 settles bss-procurement-advisory row 162, which sits on a Financial Advisory contract; Financial Advisory rewords its own "May" cell. No file of this worklist changes.

## Progress

done: bss:catalog/contract/budget-and-limit-guidance, 5 marked proposed, 6 changes
done: bss:catalog/contract/purchase-requirements-definition, 9 marked proposed, 7 changes
done: bss:catalog/contract/quote-comparison, 10 marked proposed, 6 changes
done: bss:catalog/contract/renewal-and-exit-advice, 10 marked proposed (6 rows, 4 rows by cell), 5 changes
done: bss:catalog/contract/sourcing-options-advice, 12 marked proposed, 0 changes
done: bss:catalog/contract/sourcing-purchasing-to-contract-support-vendor-contracts, 9 marked proposed, 2 changes
done: bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice, 6 marked proposed, 6 changes
done: bss:catalog/contract/vendor-management-to-purchasing-outside-services-vendor-management-advice, 7 marked proposed (3 by clause or cell), 2 changes
done: bss:catalog/contract/vendor-performance-review-guidance, 9 marked proposed (precondition 3, 2 input rows, 1 input row by cell, 1 output row, 5 error rows), 1 change
done: bss:catalog/contract/vendor-security-requirements-guidance, 6 marked proposed (1 by cell), 4 changes
done: bss:catalog/contract/vendor-selection-guidance, 11 marked proposed (precondition 4, 3 input rows of which 1 by clause, 1 output row, 6 error rows), 3 changes
done: bss:catalog/contract/vendor-dependency-advice, 17 marked proposed (precondition 4, guarantee 2, 3 output rows, 7 error rows, 6 input rows by cell), 8 changes (open question 1 kept as "Settled" so table citations do not shift)
