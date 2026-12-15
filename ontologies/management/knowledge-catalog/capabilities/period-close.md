---
id: mgmt:catalog/capability/period-close
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/period-close]
sources:
  - "ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Accounting & financial reporting; Responsibilities confirmed in review, \"The books: per-team and consolidated accounts, the period close and financial statements\")"
  - ontologies/management/domain-models/context-map.md (section 1, Accounting & financial reporting to Capital planning, the rows into Accounting & financial reporting; section 3, Business Support Team and Accounting & financial reporting)
  - ontologies/management/domain-models/journey-map.md (Financial wind-down of a retired, sold or transferred product, stage 5; Closing the books for a period, stage 5)
  - ontologies/management/knowledge-catalog/glossary.md (Closed period, Actuals, The books)
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
  - mgmt:catalog/contract/team-and-consolidated-bookkeeping
  - mgmt:catalog/contract/funding-envelope-accounting
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 7)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-37)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 9)
---

# Period close

Closes the books each period so that actuals are final for planning and reporting.

## Where it sits

Accounting & financial reporting subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The books that are closed are kept in the same subdomain ([Team and consolidated bookkeeping](team-and-consolidated-bookkeeping.md)). The closed actuals go on to Capital planning (context map: "Plans are tracked against actuals") and, as team books and actuals, to Business Support's Product economics & profit participation.

## Roles

- Accountable: Financial controller (`mgmt:role/financial-controller`).
- Contributing: Billing operations specialist (cut-off of billing and collection data for the period); Payables specialist (cut-off of payables, expenses and card spend for the period); Treasurer (bank and cash reconciliation for the period).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI runs reconciliations and accruals; a role holder must approve the close because it makes the figures final.

## Starts when

A financial period ends (trigger of *Closing the books for a period*). In `mgmt:journey/product-financial-wind-down`, stage 5 ("Final profit participation and closing of the team's accounts"): the product's billing has ended, its suppliers are settled and its provisions and asset entries are recorded, and the period in which that happened is to be closed.

## Ends when

The period's per-team and consolidated books are closed and final (Management glossary, "Closed period"), on a role holder's approval.

## Exceptions

Rests on the candidate mode, not on a rule:

- A period is closed only once a role holder has approved the close; a proposed close that is not approved, or is declined, leaves the period open.

Settled by a catalog entry:

- Once a period is closed its actuals are final: an item that belongs to it does not change them (Management glossary, "Closed period", "Actuals"). Where such an item is then recorded is open (bookkeeping contract).
- Closing decides nothing for a team: it approves no spending and changes no budget ([The Management Team keeps the books, per team and consolidated](../policies/books-kept-per-team-and-consolidated.md), point 5).

Not settled; each is an open question:

- What a financial period is (its length) and by when it is closed.
- What must be complete before a close may be proposed (the cut-offs, the reconciliations, the provisions and asset entries, the allocation of shared costs).
- How a team's accounts are closed for good when its product is retired, sold or spun off.
- Whether a closed period can be reopened, and by whom.

Settled by the steward survey (7 December 2026):

- Profit participation of a product that ends is settled to its end date; late or unattributed money waits in a suspense account (Finance & Investor Relations 7). Supplier invoices and receipts received within 90 days after the end go to the closing accounts, and the team's participation is finalised after that window (The Board, P-37, third open register, draft, "needs evidence").
- A period locks only when every fraud alert is cleared or carried forward with a reason (Finance & Investor Relations 9).

## Rules it depends on

- [The Management Team keeps the books, per team and consolidated](../policies/books-kept-per-team-and-consolidated.md) (Management Team, draft).
- [Profit participation rules are set by the Management Team and applied by Business Support](../policies/profit-participation-rules-set-by-management-applied-by-business-support.md) (Management Team, draft): the calculation rests on the team's books; the rules say nothing yet on a product that ends mid-period.
- Financial fraud controls (`mgmt:capability/financial-fraud-controls`), named beside the close in *Closing the books for a period*, stage 5: the period locks only with their alerts cleared or carried forward with a reason (Finance & Investor Relations 9).

## Used by

- `mgmt:journey/product-financial-wind-down`, stage 5, "Final profit participation and closing of the team's accounts".
- `mgmt:journey/period-close`, stage 5, "Review and lock of the period".
- Also, per the journey map: supply of books for control testing (stage 2), the year-end close (stage 1) and the release of closed results for profit participation (stage 1); several journeys name it as what they come from or lead to; not examined for this entry.

## Specification

[`../specifications/period-close.feature`](../specifications/period-close.feature)

## Contract

[`../contracts/period-close.md`](../contracts/period-close.md) (draft). No cross-domain contract was written: the row to Business Support already has one ([`accounting-financial-reporting-to-product-economics-profit-participation-team-books-and-actuals`](../contracts/accounting-financial-reporting-to-product-economics-profit-participation-team-books-and-actuals.md)), and the row to Capital planning is inside Finance & Investor Relations.

## Personal data

A close and a period's status are not personal data. The books may hold items that belong to a person (an expense, payroll costs); that is the bookkeeping entry's matter, not the close's.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states an accounting standard, a filing deadline or a rule on the retention of closed books. See the run notes, evidence needed.

## Open questions

1. What a financial period is, and by when a period must be closed. No source gives its length or the fiscal year.
2. What must be complete before a close is proposed, and whether each contributing role confirms its cut-off or reconciliation.
3. **Settled (Finance & Investor Relations 7):** profit participation of a product that ends is settled to its end date. The rules sit in this subdomain (profit participation rule-setting) and are applied in Business Support.
4. What "closing of the team's accounts" means for a product that is retired, sold or spun off: whether the accounts are closed for good, and when. Settled: later items that cannot go to the team wait in a suspense account (Finance & Investor Relations 7).
5. Whether the profit participation calculation may rest on a period that is not closed (profit participation calculation contract, open question 3).
6. Whether a closed period can be reopened, by whom and on what ground; and where an item for a closed period is recorded (bookkeeping contract, `mgmt.undecided.entry-for-closed-period`).
7. Who may approve a close, and whether the year-end close needs more than the accountable role.
8. What tells Capital planning, the teams and Business Support that a period is closed: the journey *Closing the books for a period* releases the closed actuals in a later stage through other capabilities.
9. Outside rules on closing and keeping the books (US federal and Delaware for the entity, the states involved, then Canada) have no source in the RAG.
