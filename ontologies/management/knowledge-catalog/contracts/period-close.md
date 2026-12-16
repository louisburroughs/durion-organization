---
id: mgmt:catalog/contract/period-close
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/period-close
graph_nodes: [mgmt:capability/period-close]
sources:
  - mgmt:catalog/capability/period-close
  - mgmt:catalog/specification/period-close
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
  - mgmt:catalog/contract/team-and-consolidated-bookkeeping
  - mgmt:catalog/contract/funding-envelope-accounting
  - mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-team-books-and-actuals
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 7)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 9)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-37, P-38)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-049)
---

# Period close: capability contract

Promises everyone who plans or reports from the books that a period counts as closed, and its actuals as final, only once a role holder has approved the close, and that the actuals of a closed period are not changed afterwards. Closing decides nothing for a team. Written for `mgmt:journey/product-financial-wind-down`, stage 5. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| That the period has ended | Which financial period is to be closed. Open: what a period is (entry, open question 1) | Accounting & financial reporting | no | always |
| The period's books | The per-team and consolidated books for the period (bookkeeping contract) | Accounting & financial reporting | no for the close; the entries follow the bookkeeping contract | always |
| *Proposed.* The cut-offs and reconciliations for the period | That billing and collection data, payables, expenses and card spend are cut off, and bank and cash are reconciled (graph, contributing roles) | Billing operations specialist; Payables specialist; Treasurer (same domain). Open: whether each is confirmed, and what else must be complete (entry, open question 2) | no | Open |
| The state of the fraud alerts for the period | That every alert of the financial fraud controls is cleared, or carried forward with a reason (Finance & Investor Relations 9) | Accounting & financial reporting (financial fraud controls; same subdomain) | no: alerts are passed by state, not by name | always, before a period is closed |
| The end date of a product that has ended | The date to which its team's profit participation is settled (Finance & Investor Relations 7); supplier invoices and receipts reaching central accounting within 90 days after it are booked to the closing accounts, so the participation is final only after that window (The Board, P-37, third open register, draft) | Product portfolio management (Strategy & Governance), through the retirement decision | no | in a wind-down |
| The approval or the decline of a proposed close | A role holder's approval of the close. *Proposed:* a decline | Financial controller (`mgmt:role/financial-controller`) | no | always, before a period is closed |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The proposed close, awaiting approval | The period's books with reconciliations and accruals run, ready for a role holder | Financial controller | no |
| That the period is closed | That the period's per-team and consolidated books are closed and final (Management glossary, "Closed period") | Accounting & financial reporting; subdomains of Finance & Investor Relations that rely on closed actuals | no |
| Actuals | The period's actuals, final (context map, Accounting & financial reporting to Capital planning: "Actuals") | Capital planning (same domain). To Business Support they travel as team books and actuals, under that cross-domain contract | no |

## Preconditions

1. The period has ended ("A period is closed once a role holder has approved the close", first Given).
2. For a period to be closed: a close has been proposed for it (same scenario, second Given).
3. For a period to be closed: a role holder has approved the proposed close (same scenario, When).
4. For a period to be closed: every fraud alert for it is cleared or carried forward with a reason ("A period locks only with every fraud alert cleared or carried forward"; Finance & Investor Relations 9).

## Guarantees

1. A period's per-team and consolidated books are closed, and its actuals final, only once a role holder has approved the close ("A period is closed once a role holder has approved the close").
2. *Proposed.* A proposed close that no role holder has approved leaves the period open; its actuals are not given as final ("A proposed close that is not approved leaves the period open").
3. *Proposed.* A declined close does not stand; the period stays open and the close can be proposed again ("A declined close does not stand").
4. The actuals of a closed period are not changed by an item that arrives afterwards ("The actuals of a closed period are not changed").
5. Closing approves or refuses no spending of a team and changes no budget ("Closing the books decides nothing for a team").
6. When a product ends, its team's profit participation is settled to the end date, and late or unattributed money waits in a suspense account rather than reopening the team's closed accounts ("Profit participation of an ended product is settled to its end date"; Finance & Investor Relations 7). Supplier invoices and receipts for the product received within 90 days after the end are booked to its closing accounts, and the team's participation is finalised after that window (The Board, P-37, third open register, draft, "needs evidence"). How a team's accounts are closed for good after the window is not defined (entry, open question 4).
7. *Proposed.* No closed period is reopened here: whether one can be is not recorded (entry, open question 6; no scenario).
8. No period locks with a fraud alert that is neither cleared nor carried forward with a reason; an alert carried forward keeps its reason (Finance & Investor Relations 9).

## Error behaviour

All codes are in `errors.md`. No scenario covers the `undecided` and `not-found` ones.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A close is to be proposed for a period that has not ended | `mgmt.not-ready.period-not-ended` | Nothing is proposed | Waits for the period to end |
| *Proposed.* It must be settled what a period is, or by when it is closed | `mgmt.undecided.financial-period-not-defined` | Nothing is assumed about the period | Stops and raises the open question (entry, open question 1) |
| *Proposed.* It must be settled what must be complete before a close is proposed, and a cut-off or reconciliation is missing | `mgmt.undecided.close-readiness-not-defined` | The period stays open | Stops and raises the open question (entry, open question 2) |
| A period is to be closed, or its actuals are asked for as final, and no role holder has approved the close | `mgmt.not-ready.period-not-closed` | The period is not treated as closed (guarantee 2) | Waits for the period close, or takes the proposed close to approval |
| *Proposed.* The role holder declines a proposed close | `mgmt.declined.period-close-not-accepted` | The period stays open (guarantee 3) | Completes what is missing and proposes the close again |
| *Proposed.* A close is asked about, approved or declined and none has been proposed for the period | `mgmt.not-found.period-close-not-found` | Nothing is changed | Checks the period |
| *Proposed.* An item arrives that belongs to a closed period | `mgmt.undecided.entry-for-closed-period` | The closed period's actuals are unchanged (guarantee 4) | Stops and raises the open question (entry, open question 6) |
| *Proposed.* A closed period is to be reopened | `mgmt.undecided.reopening-a-closed-period` | The period stays closed (guarantee 7) | Stops and raises the open question (entry, open question 6) |
| *Proposed.* A team's accounts are to be closed for good because its product is retired, sold or spun off | `mgmt.undecided.team-accounts-closing-at-wind-down` | The accounts stay as they are; late items wait in the suspense account (guarantee 6) | Stops and raises the open question (entry, open question 4) |
| A close is proposed or approved and a fraud alert for the period is neither cleared nor carried forward with a reason | `mgmt.not-ready.fraud-alerts-not-cleared` | The period stays open (guarantee 8) | Clears the alert, or carries it forward with a reason, then proposes the close again |

## Rules enforced

- `mgmt:catalog/policy/books-kept-per-team-and-consolidated`: guarantee 1 (per-team and consolidated books) and guarantee 5 (point 5).
- Management glossary, "Closed period" and "Actuals" (final once the period is closed): guarantees 1 and 4.
- `mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support`: guarantee 6 (participation settled to the end date; Finance & Investor Relations 7).
- Management steward survey decisions, Finance & Investor Relations 9 (no catalog entry yet): precondition 4, guarantee 8.
- *Proposed.* The capability's candidate mode (graph: "a role holder must approve the close because it makes the figures final"): guarantees 2 and 3. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of the journey *Financial wind-down of a retired, sold or transferred product* (`mgmt:journey/product-financial-wind-down`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Period close | parallel_with | Profit participation calculation (`bss:capability/profit-participation-calculation`) | Both are in stage 5. Whether the calculation may rest on a period that is not closed is open in that contract, so neither `requires` nor `precedes` is reported |
| Period close | precedes | Capital allocation (`mgmt:capability/capital-allocation`) | Order only: stage 5 before stage 6. The context map carries actuals to Capital planning; no contract there states the close as a precondition of releasing an envelope |
| Period close | precedes | Cash flow and treasury management (`mgmt:capability/cash-flow-and-treasury-management`) | Order only: stage 5 before stage 6 |
| Period close | requires | Financial fraud controls (`mgmt:capability/financial-fraud-controls`) | Precondition 4 (Finance & Investor Relations 9) |

The edges from fixed-asset accounting, provision and liability accounting and refund and credit issuance to this capability (`precedes`) are reported from their contracts.

## Links

- Capability entry: [`../capabilities/period-close.md`](../capabilities/period-close.md)
- Specification: [`../specifications/period-close.feature`](../specifications/period-close.feature)
- Rules: [`../policies/books-kept-per-team-and-consolidated.md`](../policies/books-kept-per-team-and-consolidated.md), [`../policies/profit-participation-rules-set-by-management-applied-by-business-support.md`](../policies/profit-participation-rules-set-by-management-applied-by-business-support.md)
- Decisions: Management domain map, Responsibilities confirmed in review ("The books: per-team and consolidated accounts, the period close and financial statements").
- Cross-domain contracts it relies on: [`accounting-financial-reporting-to-product-economics-profit-participation-team-books-and-actuals`](accounting-financial-reporting-to-product-economics-profit-participation-team-books-and-actuals.md) (closed actuals reach Business Support under it).

## Open questions

1. What a period is and by when it is closed (entry, open question 1).
2. What must be complete before a close is proposed (entry, open question 2). The third input is open for that reason, and no precondition states it.
3. Settled: profit participation for a product that ends is settled to its end date, and late or unattributed money waits in a suspense account (Finance & Investor Relations 7). *Set* (P-37, draft): items received within 90 days after the end go to the closing accounts, and participation is finalised after that window; items after it wait in the suspense account (12 months at a wind-down, P-38). How P-37's window reads beside "settled to the end date" (Finance & Investor Relations 7) is listed for confirmation in the notes; the input row now states both. A supplier invoice that arrives after the window is passed to Payables, which pays every valid invoice, and is booked as Period close decides: P-37 does not say where (fourth open register, pt4-049, consent; the Product Team's Finance files cite P-37 by reference). Still open: where such a late invoice is booked, and the closing of a team's accounts for good (entry, open question 4).
4. Reopening a closed period, and where an item for a closed period goes (entry, open question 6).
5. Settled: the Financial controller approves a close (specification, first scenario).
6. What announces that a period is closed (entry, open question 8): the output "That the period is closed" has no row of its own.
