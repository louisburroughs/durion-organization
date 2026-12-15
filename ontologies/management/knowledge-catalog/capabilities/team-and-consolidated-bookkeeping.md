---
id: mgmt:catalog/capability/team-and-consolidated-bookkeeping
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/team-and-consolidated-bookkeeping]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Accounting & financial reporting; Responsibilities confirmed in review; Decisions from review, the finance system and the billing service)
  - ontologies/management/domain-models/context-map.md (section 1, links of Accounting & financial reporting; section 3, Business Support Team rows)
  - ontologies/business-support/domain-models/context-map.md (Management Team; Product economics & profit participation)
  - ontologies/product-team/domain-models/domain-map.md (Finance, Team budget & P&L)
  - ontologies/product-team/domain-models/journey-map.md (Setting the team's operating budget)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-catalog/glossary.md (The books; Actuals; Closed period)
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 10)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 11)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development other 16)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-027)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-002)
---

# Team and consolidated bookkeeping

Keeps the books for each team and for the corporation as a whole, recording revenue, payments and payroll costs.

## Where it sits

Accounting & financial reporting subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Closing a period, the financial statements and the accounting policies the books follow are capabilities of their own in the same subdomain (`mgmt:capability/period-close`, `mgmt:capability/financial-statement-preparation`, `mgmt:capability/accounting-policy-maintenance`).

## Roles

- Accountable: Financial controller (`mgmt:role/financial-controller`).
- Contributing: Billing operations specialist (revenue by team from central billing); Payables specialist (payment, expense and card records by team).
- The graph ties the capability to Payroll & benefits as the "source of payroll costs", but names no contributing role there (see Open questions 8).
- In `pt:journey/operating-budget-setting`, stage 6 names only the Financial controller.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-autonomous, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: most entries post by rule from billing, payables and payroll; AI codes the rest, reviewed at the close.

## Starts when

Revenue, a payment or payroll costs are supplied for recording, by Revenue collection & billing operations, Payables or Payroll & benefits (Management context map, section 1).

In `pt:journey/operating-budget-setting`, stage 6 ("Registration of the agreed budget in the books"), it starts when a team has agreed its operating budget by consensus and recorded the decision (stage 5): Team budget & P&L sends the agreed budget to Accounting & financial reporting as an agreed message (Product Team decision Finance 8). Every team's agreed budget is written to the books in the same way (Business Support decision Team Management 11; Technical decision Talent Development other 16).

## Ends when

The item stands in the books of the team it belongs to, and the corporation's consolidated accounts are kept from the same records (domain map: "per-team and consolidated accounts"). The team books and actuals are available to Business Support, so it can explain each team's numbers (context map).

The journey's stated outcome is "An agreed operating budget is recorded by the team and known to the Management Team's books". The agreed budget stands in the books as a fact the team owns: the team still owns and changes it by consensus, and spend is reported against it. Revenue and cost actuals go back to the team from the books (all actuals: payroll cost, supplier, expense and card spend), and an issued service credit or refund reaches the team as a cost that reduces net subscription profit (Product Team decisions Finance 8 and 10; Business Support decision Team Management 11).

## Exceptions

Settled by a map, a decision or a catalog entry:

- Billing data is not the books: the standard billing service is separate from the finance system, and its configuration and data sit in Revenue collection & billing operations (domain map, Decisions from review, "Is the standard billing service part of the finance system?"). Revenue reaches the books as "revenue by team".
- Keeping the books decides nothing for a team ([policy](../policies/books-kept-per-team-and-consolidated.md), point 5).
- A team's agreed operating budget is registered in the books as a fact the team owns; registering it never changes it (Finance 8; Team Management 11; Talent Development other 16).

Not settled; each is an open question:

- The team has no accounts in the books yet (a newly formed team): which capability opens them is not recorded (Open questions 2).
- An item belongs to a period that is closed (Open questions 3).
- A cost belongs to several teams, or to none (Open questions 4).
- Someone other than Business Support's Product economics & profit participation asks to read a team's books, including the team itself (Open questions 5).

## Rules it depends on

- [The Management Team keeps the books, per team and consolidated](../policies/books-kept-per-team-and-consolidated.md) (Management Team, draft; written with this entry).
- [Spend is reported back to each team against its budget](../policies/spend-reported-back-to-each-team.md) (Management Team, draft): the spend report agrees with these books.
- "The retention rules and legal holds the financial records follow" (graph edge to Business Support's Records management & retention; domain map, Decisions from review, "How far do legal holds and the retention schedule reach?": everything Durion holds, and whoever holds the record carries the rules out). No catalog entry in this team.
- Fraud controls sit in the same subdomain under Compliance's strategy (domain map). No catalog entry yet; nothing here states a control.
- The accounting policies the books follow: not recorded (Open questions 6).

## Used by

- `pt:journey/operating-budget-setting`, stage 6, "Registration of the agreed budget in the books".
- Also, per the graphs, not examined for this entry: `mgmt:journey/capital-raise` (stage 7), `subscription-billing-to-cash` (5), `card-chargeback` (5), `service-credit-or-refund-issuance` (4), `period-close` (2 and 4), `profit-participation-determination` (3), `supplier-invoice-to-payment` (5), `employee-expense-reimbursement` (4), `company-card-lifecycle` (3), `cash-and-payment-run-cycle` (5), `tax-and-statutory-filing-cycle` (5), `tax-assessment-or-audit` (5), `payroll-run` (6), `year-end-payroll-reporting` (1), `profit-share-bonus-payout` (5), `insurance-programme-renewal` (5), `escalated-chargeback` (5), `mgmt-operating-budget-cycle` (4); `pt:journey/product-p-l-review` (1); `bss:journey/operating-budget-cycle` (4) and four other Business Support journeys.

## Specification

[`../specifications/team-and-consolidated-bookkeeping.feature`](../specifications/team-and-consolidated-bookkeeping.feature)

## Contract

[`../contracts/team-and-consolidated-bookkeeping.md`](../contracts/team-and-consolidated-bookkeeping.md) (draft). Cross-domain: [`accounting-financial-reporting-to-product-economics-profit-participation-team-books-and-actuals`](../contracts/accounting-financial-reporting-to-product-economics-profit-participation-team-books-and-actuals.md) (draft).

## Personal data

Open. Revenue and payments are recorded by team. Payroll costs enter each team's books from Payroll & benefits; whether they arrive per person or per team, and whether a small team's books could show one person's pay, is not recorded (the same point as the funding envelope entry, open question 10). Expense and card records belong to an employee or a card holder. The contract flags these until Business Support's Data Management & Security has said.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states a legal or accounting-standard rule. See the run notes, evidence needed.

## Open questions

1. *Settled* (Product Team decision Finance 8; Business Support decision Team Management 11; Technical decision Talent Development other 16): every team's agreed operating budget is sent to Accounting & financial reporting as an agreed message and registered here as a fact the team owns. *Settled* (second open register, pt2-027): a Product Team's agreed budget arrives on the event `pt:event/operating-budget-planning/agreed-budget-handed-over` under one cross-domain contract on the existing row "The team's agreed budget, registered". The closed books are also what `mgmt:capability/calculated-allocation-confirmation` tests a profit participation allocation against (mgmt2-002). Still open: the context-map rows that carry it from the Business Support, Technical and Management Teams' budget subdomains, and the graph description, which names revenue, payments and payroll costs only.
2. Which capability opens a team's accounts. Earlier contracts name this one (team spend reporting, precondition 1); `mgmt:journey/venture-financial-setup` places the opening at its stage 3. Not recorded as a capability of its own.
3. What is done with an item that belongs to a closed period. The glossary calls a closed period "closed and final"; no rule says where the item then goes.
4. How a cost that belongs to several teams, or to none, is attributed, including whether Business Support services are charged to a team (journey gap, stage 2).
5. Who may read a team's books besides Business Support's Product economics & profit participation. `pt:journey/product-p-l-review` uses this capability at stage 1, but no context-map row carries the books from Accounting & financial reporting to a Product Team.
6. Which accounting policies and standards the books follow, and what "reviewed at the close" tests (the graph's reason is the only source for the review).
7. The limits AI works within when it codes an entry no rule posts (which entries, up to what size, and what is held for a person) are not set.
8. No contributing role is named for payroll costs, and the row "Payroll & benefits to Accounting & financial reporting, Payroll costs" crosses from Human Resources, where "personal data stays inside this domain". What crosses (totals per team, or more) is for Human Resources to state in the contract for that row.
9. The Management, Business Support and Technical Teams have budgets of their own; each team's agreed budget is written to these books in the same way (Team Management 11; Talent Development other 16). Their budget journeys' stages were not examined.
