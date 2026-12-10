---
id: mgmt:domain-model/review/open-register-2/confirm-apply/bss-financial-advisory
status: draft
owner: Business Support Team (Financial Advisory)
---

# Step 2 notes: `bss-financial-advisory` (10 December 2026)

Carrying through The Board's confirmations of 10 December 2026 ([`../CONFIRMATIONS.md`](../CONFIRMATIONS.md)) for the Financial Advisory domain only: Product economics & profit participation, and Pricing, budgeting & expense advisory. Inputs: [`BRIEF.md`](BRIEF.md), [`../LEFT-OPEN.md`](../LEFT-OPEN.md), [`lists-business-support.md`](lists-business-support.md), [`lists-product-team.md`](lists-product-team.md), [`lists-management.md`](lists-management.md). "SS" means `ontologies/business-support/domain-models/decisions-steward-survey.md`.

Of the confirmations in the brief's list, only points 14(b), 15, 16 and 23 touch this domain's files. Points 1, 2, 3, 5, 10, 13, 19 and 20 touch no file of this domain. Point 9 (Product portfolio management answers a funding request with Capital planning) matches what `funding-and-phasing-options` already says, so nothing changed for it. Point 3 changes the Management policy `hiring-within-corporate-procedures`; `budget-planning-advice` cites that policy but not the removed invariant, so no change is needed.

## Changed

| File | Change | Basis |
| --- | --- | --- |
| `ontologies/business-support/tools/operations/budget-planning-advice.yaml` | The consumed event `pt:event/operating-budget-planning/budget-advice-request`, an id no tool design emits, is now `pt:event/operating-budget-planning/draft-budget-for-advice`, the id the Product Team's `operating-budget-planning` emits. Its fact names the assembled results, forecast and spend. Open question 1 is reworded: the id is no longer a guess, and the Product Team's consume of the advice is still to be aligned. | Point 23; `lists-product-team.md` line 313; SS Financial Advisory 7 |
| `ontologies/business-support/knowledge-catalog/contracts/cost-driver-analysis.md` | The error row with `bss.undecided.no-product-results-baseline` is folded into the `bss.not-found.no-p-l-view-built` row: a product with no actual figures has no view for a closed period, so the analysis stops, and its pricing advice rests on estimates instead. The closing paragraph now says the three cost-driver codes are to be retired and that the baseline code is no longer raised here. | Point 16; SS Financial Advisory 1 and 10 |
| `ontologies/business-support/tools/operations/cost-driver-analysis.yaml` | `bss.undecided.no-product-results-baseline` is removed from `propose-cost-driver-analysis` errors, and its `when_not_to_use` is reworded to match. | Same |
| `ontologies/business-support/knowledge-catalog/contracts/product-p-l-reporting.md` | The row for no books and actuals now says which consumers still meet the baseline code (only credit and refund advice). The closing paragraph says `p-l-report-definitions-not-defined` is to be retired and `cost-allocation-method-not-defined` stays, narrowed. | Point 16; SS Financial Advisory 1, 2 and 5 |
| `ontologies/business-support/knowledge-catalog/contracts/profit-participation-calculation.md` | The `cost-allocation-method-not-defined` row now says why the code stays raised here: Financial Advisory 2 lets the view go out on a provisional interim method, but no decision lets a participation that feeds pay be calculated on it. | Point 16 (match rejected for this file) |
| `ontologies/business-support/knowledge-catalog/contracts/funding-and-phasing-options.md` | The row that retired `bss.undecided.funding-beyond-budget-route` now records that The Board confirmed the reading. | Point 14 (A) |

No catalog entry or specification of this domain cites any of the codes concerned, so none changed.

## Graph changes needed

None.

## Error codes needed

Point 16, confirmed by the owner (the steward's match accepted). All of these codes are already gone from this domain's contract tables and tool-design errors lists, or were removed in this pass:

- retire `bss.undecided.p-l-report-definitions-not-defined` (SS Financial Advisory 2). It is still named in `bss-marketing-analytics-enablement`'s cross-domain contract; see Other domains' files.
- retire `bss.undecided.p-l-view-from-open-period` (SS Financial Advisory 1; replaced by `bss.not-ready.period-not-closed`, already defined)
- retire `bss.undecided.cost-allocation-of-planned-cost` (SS Financial Advisory 1; replaced by `bss.declined.planned-cost-not-allocated`, already defined)
- retire `bss.undecided.price-outside-pricing-limit` (SS Legal 10; Product Team Go-to-Market 7; `pricing-advice` guarantee 10). No file of this domain cites it. The Product Team's `errors.md` row text names it; see Other domains' files.
- retire `bss.undecided.cost-driver-analysis-handover-to-team` (SS Financial Advisory 3)
- retire `bss.undecided.cost-driver-analysis-period` (SS Financial Advisory 1)
- retire `bss.undecided.cost-driver-definition` (SS Financial Advisory 2: the analysis no longer stops; what a driver is stays an open content question, `cost-driver-analysis` open question 4)
- retire `bss.undecided.results-explanation-destination` (SS Financial Advisory 3)

Point 16, doubtful list, confirmed as settled after all:

- retire `bss.undecided.cost-allocation-from-open-period`. SS Financial Advisory 1 builds the view once per closed period from the books, and the allocation is the step of building that view. `cost-allocation` already raises `bss.not-ready.period-not-closed` in its place, from the survey knock-on.
- retire `bss.undecided.disputed-figure-route`. SS Financial Advisory 9 states where a team takes a dispute: first to Product economics & profit participation, then to Accounting & financial reporting on the rules. The figures in an explained P&L are the figures the participation is calculated from. `product-results-explanation` already applies the route (guarantee 9) and no longer raises the code. Caveat: if The Board reads Financial Advisory 9 as covering only an issued participation figure, the code comes back for disputes of other P&L figures. It is still cited by `pt-finance`'s `product-p-l-review`; see Other domains' files.

Point 16, match rejected or only partly accepted. These stay defined, and their `errors.md` meanings should be narrowed:

- keep `bss.undecided.no-product-results-baseline`, narrowed to **credit and refund advice**. SS Financial Advisory 5 settles budget, expense and funding advice (partial advice), and Financial Advisory 1 with 10 settles cost driver analysis (no view, so `bss.not-found.no-p-l-view-built`). No decision says advice on a credit or refund goes out as partial advice without product results. Still cited by `credit-and-refund-advice` (contract and tool design) and `pricing-budgeting-expense-advisory-to-customer-success-accounts-advice-on-the-financial-effect`.
- keep `bss.undecided.cost-allocation-method-not-defined`, narrowed to **the profit participation calculation**. SS Financial Advisory 2 settles the P&L view and cost driver analysis (interim method, labelled provisional), but not a calculation that feeds pay. Still cited by `profit-participation-calculation` (contract) and by `pt-finance`'s `product-p-l-review`.
- keep `bss.undecided.pricing-advice-for-proposed-product`, narrowed to **where the advice arrives, and where the request comes from, when the asker is a Venture proposer** (`pricing-advice` open question 3). SS Financial Advisory 10 settles whether the limit applies and what grounds the advice; the contract row already says so. Nothing settles the destination. Still cited by `pricing-advice` (contract and tool design).

Point 16, doubtful codes kept open (the steward's doubt is confirmed):

- `bss.undecided.corporate-budget-procedures-not-defined`: point 3 gives the policy one numbered point (the budget check result binds the vacancy), but the corporate personnel and budget procedures still have no content. Cited by `budget-planning-advice`, the Team budget & P&L advice link, and `bss-team-management`'s `operating-budget-management`.
- `bss.undecided.p-l-view-readers`: no decision says who may read the view.
- `bss.undecided.team-budget-handover-to-sourcing`: SS Financial Advisory 7 and Procurement Advisory 2 say the team shares its own figures, but not what, if anything, passes from Pricing, budgeting & expense advisory to Sourcing & purchasing advice.
- `bss.undecided.results-explanation-for-other-teams`: no row carries a period's results explanation to a non-Product team.
- `bss.undecided.credit-or-refund-outside-pricing-limit`: the domain map puts credits under the team pricing limit, but Go-to-Market 7 and Legal 10 route only a *price* outside the limit to Governance. Extending that to credits and refunds would be a choice, not a reading.

Point 15: no code in point 15 is cited by any file of this domain, so nothing to replace.

No new codes are needed.

## Context-map links implied

None new. The point 23 fixes ride on rows that already exist: Business Support's Product Team table rows "pricing, expense, budget and funding advice" (two-way), "team P&L explained, profit participation, to Team budget & P&L" and "Advice on the financial effect of a service credit or refund", and the Management row for the profit participation rules (calculated allocation returned, confirmation back). One point for the cartographer to check, not to draw: `pt:capability/price-setting` and `pt:capability/revenue-expectation-forecasting` (Pricing & subscriptions) take pricing advice from this domain. The advice row ends in Team budget & P&L, and only the explanation row says Pricing & subscriptions reads there. Whether pricing advice also lands in Team budget & P&L, or needs a row ending in Pricing & subscriptions, is not recorded (see Open points).

## Domain map

No change. Nothing for the Business Support domain map's open questions beyond the open points below.

## Other domains' files

Point 16:

- `pt-finance`, `ontologies/product-team/knowledge-catalog/contracts/product-p-l-review.md` lines 72 and 90, `tools/operations/product-p-l-review.yaml` line 99, and the capability entry `product-p-l-review.md` line 73: `bss.undecided.disputed-figure-route` is to be retired. The dispute route is SS Financial Advisory 9 (first Product economics & profit participation, then Accounting & financial reporting on the rules), and the figure stays as reported meanwhile. Not an error on the reading side.
- `pt-finance`, same files (contract line 73, tool design line 100, entry line 74): the case "the team asks how a shared cost reached its product" is answered by SS Financial Advisory 2. The view states the interim method it was built on and is labelled provisional, so the reading can state the method. Dropping `bss.undecided.cost-allocation-method-not-defined` there is `pt-finance`'s choice; the code itself stays for the profit participation calculation.
- `bss-marketing-analytics-enablement`, `ontologies/business-support/knowledge-catalog/contracts/business-analytics-methods-training-to-product-economics-profit-participation-reporting-standards.md` line 65: replace "meanwhile `bss.undecided.p-l-report-definitions-not-defined` (existing) applies on its own side" with "meanwhile the view is built on a stated interim method and labelled provisional (Financial Advisory 2)", so the code can be retired.
- `pt-go-to-market` or the Product Team steward, `ontologies/product-team/knowledge-catalog/contracts/errors.md`, row `pt.declined.price-outside-team-pricing-limit`: the text "What follows if the team still prefers the price is bss.undecided.price-outside-pricing-limit" should name the decided route instead, a request from Price setting to Governance (Go-to-Market 7).
- Business Support steward: competency questions that cite the retired codes are flagged for retest (`lists-business-support.md`, "also" column). `errors.md` rows: mark the ten codes above retired, and narrow the meaning of the three kept codes as stated.

Point 23, the missing other side of each warning for this domain:

| Event (this domain) | Warning | Missing other side | Owner of the fix |
| --- | --- | --- | --- |
| `bss:event/budget-planning-advice/budget-advice` | emitted, not consumed | `pt:operation/operating-budget-planning` (Team budget & P&L) consumes the advice under its own id `pt:event/operating-budget-planning/budget-advice-received`, which nothing emits. Change that consume to `bss:event/budget-planning-advice/budget-advice` (the emitter's id). That clears both warnings. | `pt-finance` |
| `pt:event/operating-budget-planning/budget-advice-request` | consumed, not emitted | **Fixed here**: now consumes `pt:event/operating-budget-planning/draft-budget-for-advice`, which `operating-budget-planning` emits. That also clears the Product Team's "emitted, not consumed" warning on that id. | done |
| `bss:event/funding-and-phasing-options/alternatives-set-out` | emitted, not consumed | Team budget & P&L. `operating-budget-planning` takes "alternatives when the hire does not fit" as an input but consumes no event for them. A `consumes` of this id belongs there, or on whichever Team budget & P&L operation takes the alternatives. | `pt-finance` |
| `bss:event/expense-advice/expense-advice` | emitted, not consumed | Team budget & P&L. No Product Team tool design takes expense advice as an input. Which `pt-finance` capability consumes it (a spend decision in Team budget & P&L or Purchasing & outside services) is `pt-finance`'s choice. | `pt-finance` |
| `bss:event/expense-advice/team-budget-for-sourcing` | emitted, not consumed | Sourcing & purchasing advice (`sourcing-options-advice` or `budget-and-limit-guidance`). Both still raise `bss.undecided.team-budget-handover-to-sourcing`. No consumer should be added until that code is decided; until then the warning is expected. | `bss-procurement-advisory`, after the open question |
| `bss:event/pricing-advice/pricing-options-given` | emitted, not consumed | `pt:capability/price-setting` and `pt:capability/revenue-expectation-forecasting` (Pricing & subscriptions) take "Pricing advice" from this domain as an input; one or both should consume this id. Also open: whether the event lands in Team budget & P&L as its `counterpart` says (see Context-map links). | `pt-go-to-market` |
| `bss:event/credit-and-refund-advice/financial-effect-advice` | emitted, not consumed | `pt:capability/service-credit-and-refund-decisions` (Customer success & accounts) takes "Advice on the financial effect" from this domain; it should consume this id. | `pt-customer-experience` |
| `bss:event/product-results-explanation/team-p-l-explained` | emitted, not consumed | `pt:capability/product-p-l-review` (Team budget & P&L), and by SS Financial Advisory 3 also `pt:capability/profit-share-allocation` (Profit participation allocation), which reads it there. Both take the explanation as an input; each should consume this id. `pt:capability/product-business-model-outline` (New product & ontology proposals) takes "Explanation of product economics" from Product economics & profit participation, but no row or decision says it gets this message, so nothing is proposed for it. | `pt-finance`; `pt-product-evolution` only if a row is decided |
| `bss:event/profit-participation-calculation/profit-participation-issued` | emitted, not consumed | `pt:capability/profit-share-allocation` (`pt-finance`), `tech:capability/profit-share-allocation` (`tech-team-management`), `mgmt:capability/profit-share-allocation` (`mgmt-team-management`) and Business Support's own `profit-share-allocation` (`bss-team-management`) each take the calculated share from this domain as an input. Each should consume this id. | `pt-finance`, `tech-team-management`, `mgmt-team-management`, `bss-team-management` |
| `bss:event/profit-participation-calculation/calculated-allocation-returned` | emitted, not consumed | `mgmt:tools/operations/calculated-allocation-confirmation.yaml` takes "The calculated allocation, as returned" from Product economics & profit participation in all three operations, but its `events` list has only its two emits. It should consume this id (on `check-allocation-against-books`). | `mgmt-finance-investor-relations` |

## Open points

1. **Credit and refund advice without product results** (`bss.undecided.no-product-results-baseline`, kept): does the partial-advice rule of Financial Advisory 5 also apply to advice on the financial effect of a service credit or refund? If The Board says yes, the code can be retired and the credit-and-refund contract, tool design and customer-success cross-domain contract follow the budget-advice pattern.
2. **Profit participation on an interim cost allocation method** (`bss.undecided.cost-allocation-method-not-defined`, kept): may a participation that feeds pay be calculated on the interim method Financial Advisory 2 allows for the view, labelled provisional? Needs `mgmt-finance-investor-relations`, since the method is set as an accounting policy (Finance & Investor Relations 10).
3. **A credit or refund outside the team pricing limit** (`bss.undecided.credit-or-refund-outside-pricing-limit`, kept): does it take the Go-to-Market 7 route (a request to Governance), and from which Product Team subdomain (Customer success & accounts decides credits)? Needs `mgmt-strategy-governance` and `pt-customer-experience`.
4. **Pricing advice for a Venture proposer** (`bss.undecided.pricing-advice-for-proposed-product`, kept, narrowed): where does the request come from, and where does the advice arrive, when no Product Team exists yet?
5. **Where pricing advice lands in a Product Team**: the event's counterpart is Team budget & P&L, but its readers are in Pricing & subscriptions. Is it read there like the explained P&L, or does it need its own row?
6. **`bss.undecided.disputed-figure-route` retired on a reading** of Financial Advisory 9 as covering every figure of an explained P&L. If The Board reads it narrowly, the code comes back.
7. Still open from before, unchanged: `bss2-019` (approver of `issue-profit-participation`, a role question), `bss2-022` (funding for products not yet profitable, policy), `bss2-021` (the Product Team row wording, for the cartographer).

## Proposals for The Board

Points 8 and 21 are not for this agent; no proposals.
