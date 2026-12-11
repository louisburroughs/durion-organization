---
id: mgmt:review/open-register-5-apply/bss-financial-advisory
status: draft
owner: Business Support Team (Financial Advisory)
---

# Fifth open register apply, step 1: bss-financial-advisory

Sources: `BOARD-ANSWERS.md` (P-09, P-18, P-28, P-29), `FINAL-SET.md` (bss5-051, bss5-052, bss5-062, mgmt5-004, pt5-040, X6), `ROUND-2-OUTCOME.md` section 5, `README.md` W rows (bss5-002, bss5-011, bss5-012, bss5-013, bss5-015, bss5-016, bss5-017, bss5-092). All paths below are under `ontologies/business-support/`.

## Changed

| File | Change | Source |
| --- | --- | --- |
| `tools/operations/profit-participation-calculation.yaml` | `propose-profit-participation`: new conditional input "The closed books' total costs for the financial year, and the costs allocated to products", from `mgmt:subdomain/accounting-financial-reporting` (for the P-12 company-wide base only). `issue-profit-participation`: new output to `bss:subdomain/team-budget-profit-share-allocation`. Fourth `emits` entry of `bss:event/profit-participation-calculation/profit-participation-issued`, counterpart `bss:subdomain/team-budget-profit-share-allocation`, contract below. Open questions updated (Management share base, teams without a product, one event several contracts) and two added (P-28 held portion; P-09 chargebacks and services revenue) | bss5-051, bss5-052, P-28, P-09 |
| `knowledge-catalog/contracts/product-economics-profit-participation-to-team-budget-profit-share-allocation-bss-profit-participation.md` | **New** cross-domain contract (internal to Business Support), Business Support's own share, mirroring the Management Team's contract | bss5-052 |
| `knowledge-catalog/contracts/profit-participation-calculation.md` | Open question 7: bss5-052 and bss5-051 recorded | bss5-051, bss5-052 |
| `knowledge-catalog/contracts/product-economics-profit-participation-to-team-budget-profit-participation.md` | Open question 3 (source of the corporate costs) closed | bss5-051 |
| `knowledge-catalog/capabilities/profit-participation-calculation.md` | Exceptions: P-29 method added to "No cost allocation method is in force"; new bullets for P-09 and P-28. Open question 8: bss5-051 and bss5-052 recorded | P-09, P-28, P-29, bss5-051, bss5-052 |
| `knowledge-catalog/capabilities/cost-allocation.md`, `knowledge-catalog/contracts/cost-allocation.md`, `tools/operations/cost-allocation.yaml` | Method recorded as direct costs only, set out by Accounting & financial reporting as an accounting policy; interim method and "provisional" label kept until it is in force there; chargebacks a direct cost (P-09) | P-29, X6, P-09 |
| `knowledge-catalog/capabilities/product-p-l-reporting.md`, `knowledge-catalog/contracts/product-p-l-reporting.md`, `tools/operations/product-p-l-reporting.yaml` | P-29 and P-09 recorded on the method input / open question 2. Contract error row no longer cites the retired `bss.undecided.p-l-view-readers` | P-29, P-09, bss5-015 |
| `knowledge-catalog/capabilities/credit-and-refund-advice.md`, `knowledge-catalog/contracts/credit-and-refund-advice.md` (guarantees 1, 8, 11; Advice output row; error row), `knowledge-catalog/specifications/credit-and-refund-advice.feature` (scenarios at lines 27 and 68), `tools/operations/credit-and-refund-advice.yaml`, `knowledge-catalog/contracts/pricing-budgeting-expense-advisory-to-customer-success-accounts-advice-on-the-financial-effect.md` (Advice row) | "revenue and product P&L" changed to "costs, product P&L and profit participation"; "revenue and budget" to "costs and budget". Multi-product credit split by product, each part against that product's monthly fee, dollar cap on the whole (guarantee 11, the limit input's note, the entry's exception and open question 5); no scenario, as guarantee 11 already says, while the cap has no amount | bss5-017, P-18 |
| `knowledge-catalog/capabilities/funding-and-phasing-options.md` | Open question 2: only Product Team ventures have an envelope. Open question 4: envelope is a separate funding record (pt5-040 wording) | mgmt5-004, pt5-040 |
| `knowledge-catalog/policies/alternatives-when-a-plan-does-not-fit.md` | Open point "what counts as does not fit" answered (bss4-046, mgmt5-004) | mgmt5-004 |
| `tools/permissions.yaml` | Descriptions written, `described: true`: `issue-profit-participation`, `hand-over-rules-dispute`. My access capabilities had no TODO | bss5-012 |
| `domain-models/competency-questions.md` | Retests added under `bss-budget-advice-02` and `bss-product-economics-02` (both still yes) | bss5-013 |

## Graph changes needed

- `bss:capability/profit-participation-calculation` `relates_to` `mgmt:subdomain/team-budget`, props.role "destination of the Management Team's own share" (bss5-062 edge 1; steward-business-support applies).
- Edge 2 of bss5-062 (`bss:capability/team-risk-reporting` `relates_to` `mgmt:capability/risk-insight-sharing`): not mine; I stood aside.
- None for bss5-052: no source names a capability-to-subdomain edge for Business Support's own share. Whether to add `bss:capability/profit-participation-calculation` `relates_to` `bss:subdomain/team-budget-profit-share-allocation` is an open point below.

## Error codes needed

- Add: none. Retire: none now. `bss.undecided.p-l-view-readers` is already marked retired. My contract no longer cites it; `pt-finance`'s `product-p-l-review.md` may still cite it (bss5-015).
- bss5-016 (retire the three credit-or-refund codes together): not done. It waits for the dollar cap figure (P-02: set at the first operating budget).
- No Business Support code means "Business Support's percentage not set" (the Management side has `mgmt.not-ready.management-profit-share-not-calculated`). I added none, because no source names who sets that percentage (open point 2).

## Context-map links implied

1. **Internal row, Business Support map only** (bss5-052): Product economics & profit participation (Financial Advisory) to Team budget & profit-share allocation (Team Management), label "Business Support's own share of company-wide distributable profit, issued once confirmed against the books (P-12)", out to the team. It is realized by the new contract above.
2. **Row widened, both maps** (bss5-051): Accounting & financial reporting (Management Team) to Product economics & profit participation (Business Support). The label changes from "team books & actuals" to "team and corporate books & actuals". Business Support map line 340; Management map line 357 ("Team books and actuals, so Business Support can explain each team's numbers").

## Other domains' files

| Owner | File | Change |
| --- | --- | --- |
| `bss-team-management` | `ontologies/business-support/tools/operations/profit-share-allocation.yaml` | Add a `consumes` entry for `bss:event/profit-participation-calculation/profit-participation-issued`, contract `bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-share-allocation-bss-profit-participation`, counterpart `bss:subdomain/product-economics-profit-participation` (bss5-052) |
| `bss-team-management` | `ontologies/business-support/knowledge-catalog/capabilities/profit-share-allocation.md` and `contracts/profit-share-allocation.md` | Cite P-12 (base, once a year after close and audit) and P-08 (a leaver's bonus) as constraints on its input; P-28 A (a held portion is carried into the next allocation) (bss5-052 part 2, P-28) |
| `mgmt-finance-investor-relations` | `ontologies/management/knowledge-catalog/contracts/accounting-financial-reporting-to-product-economics-profit-participation-team-books-and-actuals.md` | Widen `carries` and Exposed to the closed books' total costs and the costs allocated to products for the P-12 base ("team and corporate books & actuals") (bss5-051) |
| `pt-finance` | `ontologies/product-team/knowledge-catalog/contracts/product-p-l-review.md` | Replace `bss.undecided.p-l-view-readers` with `bss.not-permitted.p-l-view-reader-not-named` (bss5-015) |

## W rows

- **Done:** bss5-012 (my two TODO permissions), bss5-013 (my two flagged questions), bss5-015 (my side), bss5-017, bss5-092 (two-boards sweep: grep of my files found no human-team step "to The Board". Every "The Board" left is a decision citation, and "the board" in the profit files already means the board of directors). bss5-002 and bss5-011 needed nothing more.
- **Not done:** bss5-016 (waits for the dollar cap figure).

## Open points

1. **P-29 reading.** Option A says "the interim method and its 'provisional' label stay until The Board adopts the method", and The Board chose A. I recorded the method as decided. I kept the interim method and the label until Accounting & financial reporting puts the method in force as an accounting policy (X6). I also kept `bss.not-ready.cost-allocation-method-not-in-force` as it is. The Board should confirm whether the method is adopted now or only once Accounting issues the policy.
2. **Business Support's percentage.** P-12 says the base is the same and that no percentage is proposed before the first audited yearly accounts. No source says who sets Business Support's percentage (P-04 covers the Management Team's, P-23 the Technical Team's). Parked in the new contract (open question 3).
3. **Graph edge for bss5-052.** No source names a `relates_to` from `bss:capability/profit-participation-calculation` to `bss:subdomain/team-budget-profit-share-allocation`. The steward should decide whether it mirrors bss5-062.
4. **P-28.** The time limit after which a held share lapses is for The Board to set. Needs evidence on deferred-pay rules: US federal, the states where members work (parked under E-03), and Canada. This is not in the RAG.
5. No scenario was added for P-18. Guarantee 11 keeps "no scenario" until the cap has a dollar amount.

## Stage 2

No row in `apply/` is addressed to `bss-financial-advisory` or to my capabilities' files (searched every notes file for the agent name and the slugs of profit-participation-calculation, cost-allocation, product-p-l-reporting, credit-and-refund-advice, funding-and-phasing-options, budget and expense advice, and the alternatives policy). `validate_tools.py`: 3 errors, none in my files (quote-comparison, break-glass-access-custody, risk-insight-sharing). `validate_catalog.py`: 0 errors. Still needed from the Business Support steward: open points 1 (P-29 reading) and 3 (graph edge for bss5-052) above.
