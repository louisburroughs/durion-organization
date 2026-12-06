---
id: mgmt:catalog/capability/team-and-consolidated-bookkeeping
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/team-and-consolidated-bookkeeping]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Accounting & financial reporting; Responsibilities confirmed in review; Decisions from review, the finance system and the billing service)
  - ontologies/management/domain-models/context-map.md (section 1, links of Accounting & financial reporting; section 3, Business Support Team rows)
  - ontologies/business-support/domain-models/context-map.md (Management Team; Product economics & profit participation)
  - ontologies/product-team/domain-models/domain-map.md (Finance, Team budget & P&L)
  - ontologies/product-team/domain-models/journey-map.md (Setting the team's operating budget)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-catalog/glossary.md (The books; Actuals; Closed period)
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, roles and journeys; none agreed)
---

# Team and consolidated bookkeeping

Keeps the books for each team and for the corporation as a whole, recording revenue, payments and payroll costs.

## Where it sits

Accounting & financial reporting subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Closing a period, the financial statements and the accounting policies the books follow are capabilities of their own in the same subdomain (`mgmt:capability/period-close`, `mgmt:capability/financial-statement-preparation`, `mgmt:capability/accounting-policy-maintenance`).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Financial controller (`mgmt:role/financial-controller`).
- Contributing: Billing operations specialist (revenue by team from central billing); Payables specialist (payment, expense and card records by team).
- The graph ties the capability to Payroll & benefits as the "source of payroll costs", but names no contributing role there (see Open questions 8).
- In `pt:journey/operating-budget-setting`, stage 6 names only the Financial controller.

## How it is done

Candidate. Mode: AI-autonomous, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: most entries post by rule from billing, payables and payroll; AI codes the rest, reviewed at the close.

## Starts when

Revenue, a payment or payroll costs are supplied for recording, by Revenue collection & billing operations, Payables or Payroll & benefits (Management context map, section 1).

In `pt:journey/operating-budget-setting`, stage 6 ("Registration of the agreed budget in the books"), it would start when a team has agreed its operating budget by consensus and recorded the decision (stage 5). Nothing recorded carries the budget here: the stage carries the gap "No agreed message carries the team's agreed budget to the Management Team's books; the context map only shows spend reported back against it". See Open questions 1.

## Ends when

The item stands in the books of the team it belongs to, and the corporation's consolidated accounts are kept from the same records (domain map: "per-team and consolidated accounts"). The team books and actuals are available to Business Support, so it can explain each team's numbers (context map).

The journey's stated outcome is "An agreed operating budget is recorded by the team and known to the Management Team's books". The second half has no source behind it yet (Open questions 1).

## Exceptions

Settled by a map, a decision or a catalog entry:

- Billing data is not the books: the standard billing service is separate from the finance system, and its configuration and data sit in Revenue collection & billing operations (domain map, Decisions from review, "Is the standard billing service part of the finance system?"). Revenue reaches the books as "revenue by team".
- Keeping the books decides nothing for a team ([policy](../policies/books-kept-per-team-and-consolidated.md), point 5).

Not settled; each is an open question:

- A team's agreed operating budget is to be registered in the books (Open questions 1).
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

1. **Is a team's agreed operating budget registered in the books, and how?** No agreed message carries it (journey gap, stage 6; Product Team entry for operating budget planning, open question 6). The graph description of this capability names revenue, payments and payroll costs, not budgets. Whether the budget is held here, in Payables (which reports spend "against the team's budget"), or only by the team is not decided. No scenario covers it; the contract stops on `mgmt.undecided.team-budget-registration-in-books`.
2. Which capability opens a team's accounts. Earlier contracts name this one (team spend reporting, precondition 1); `mgmt:journey/venture-financial-setup` places the opening at its stage 3. Not recorded as a capability of its own.
3. What is done with an item that belongs to a closed period. The glossary calls a closed period "closed and final"; no rule says where the item then goes.
4. How a cost that belongs to several teams, or to none, is attributed, including whether Business Support services are charged to a team (journey gap, stage 2).
5. Who may read a team's books besides Business Support's Product economics & profit participation. `pt:journey/product-p-l-review` uses this capability at stage 1, but no context-map row carries the books from Accounting & financial reporting to a Product Team.
6. Which accounting policies and standards the books follow, and what "reviewed at the close" tests (the graph's reason is the only source for the review).
7. The limits AI works within when it codes an entry no rule posts (which entries, up to what size, and what is held for a person) are not set.
8. No contributing role is named for payroll costs, and the row "Payroll & benefits to Accounting & financial reporting, Payroll costs" crosses from Human Resources, where "personal data stays inside this domain". What crosses (totals per team, or more) is for Human Resources to state in the contract for that row.
9. The Management, Business Support and Technical Teams have budgets of their own; whether stage 6 of their budget journeys raises the same question as 1 was not examined.
