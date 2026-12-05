---
id: mgmt:catalog/capability/team-spend-reporting
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/team-spend-reporting]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Payables; Decisions from review, "Who owns employee expenses, company cards and financial fraud?")
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/context-map.md
---

# Team spend reporting

Reports expense, card and supplier spend back to each team against its budget. The report is information for the team it is about: the team owns its budget and decides what to do with what it reads.

## Where it sits

Payables subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The books the report agrees with sit in Accounting & financial reporting, in the same domain.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Payables specialist (`mgmt:role/payables-specialist`).
- Contributing: Financial controller (`mgmt:role/financial-controller`: the per-team books the spend reports agree with); Management Team budget steward (`mgmt:role/management-budget-steward`: receipt of the Management Team's spend against its own budget).
- On the receiving side, per the journey maps: Team finance steward (Product Team), Team budget steward (Technical Team), Business Support budget steward.

## How it is done

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: reports of spend against budget are generated from the books and card data on a schedule.

## Starts when

Not settled by one source. The graph says the reports are generated "on a schedule"; the journey *Reporting spend and results to each team against its budget* (`mgmt:journey/team-spend-and-results-reporting`) starts when a period is closed. Which schedule, and whether spend of a period that is not closed is reported, is open (open question 3).

In `bss:journey/budget-planning-advice`, stage 2 ("Assembly of results, forecasts and recorded spend"), nothing is generated on request: a team that starts drafting or revising its operating budget reads the spend already reported to it.

## Ends when

Each team has its spend reported back to it against its budget (domain map, Payables). In `bss:journey/budget-planning-advice` the recorded spend is to hand, beside the product results and the forecast, for the review of the draft budget in stage 3.

## Exceptions

None of these is settled by a recorded decision; each is an open question.

- The team's budget is not available where the report is made, so spend cannot be set against it (open question 2).
- Spend is asked for a period for which no report has been issued, or for a period that is not closed (open question 3).
- The report is asked for by someone other than the team it is about, including Business Support's advisors in the budget advice journey (open question 4).
- The team has no accounts in the books yet (a newly formed team).

## Rules it depends on

- [Spend is reported back to each team against its budget](../policies/spend-reported-back-to-each-team.md) (Management Team, draft).
- "Every payment is recorded" (Management context map, Payables to Accounting & financial reporting, "Payments"). Recorded on the map; no catalog entry yet.
- The context-map design rule that an interface to a Product Team is a service or a published constraint, never a routine approval gate (`CLAUDE.md`).

## Used by

- `bss:journey/budget-planning-advice`, stage 2, "Assembly of results, forecasts and recorded spend".
- `mgmt:journey/team-spend-and-results-reporting`, stages 1 and 3 (home journey of the reporting cycle).
- Also, per the graphs: `mgmt:journey/employee-expense-reimbursement` (stage 4), `mgmt:journey/company-card-lifecycle` (4), `mgmt:journey/profit-share-bonus-payout` (5), `mgmt:journey/spend-overview-cycle` (1), `mgmt:journey/delegated-limit-setting` (1), `mgmt:journey/mgmt-operating-budget-cycle` (4), `mgmt:journey/mgmt-team-spending` (4); `bss:journey/spend-variance-advice` (1), `bss:journey/vendor-performance-review` (3), `bss:journey/operating-budget-cycle` (4); `tech:journey/budget-tracking-and-adjustment` (1). Only the first journey was examined for this entry.

## Specification

[`../specifications/team-spend-reporting.feature`](../specifications/team-spend-reporting.feature)

## Contract

[`../contracts/team-spend-reporting.md`](../contracts/team-spend-reporting.md) (draft). Cross-domain: [`payables-to-team-budget-pl-spend-against-budget`](../contracts/payables-to-team-budget-pl-spend-against-budget.md) (draft).

## Open questions

1. **Is supplier spend in the report?** The graph description and the journey stage "Compilation of supplier, card and expense spend per team" include it; the decision of record and the three context-map rows say "expense and company-card spend". The specification covers expense and company-card spend only.
2. **Where the team's budget comes from.** The report sets spend "against its budget", but no agreed message carries a team's agreed budget to the Management Team (gap in `pt:journey/operating-budget-setting`, stage 6: "the context map only shows spend reported back against it"). Until that is settled, what the comparison shows cannot be specified.
3. **The schedule and the period.** How often a report is issued, which period it covers, and whether spend of a period that is not closed may be reported.
4. **Who may read a team's report besides that team.** In `bss:journey/budget-planning-advice` the recorded spend is assembled for Business Support's review, but no context-map row carries the spend report from Payables to Business Support's Financial Advisory (the row to Business Support is to its own Team budget & profit-share allocation; "Team books and actuals" reach Product economics & profit participation from Accounting & financial reporting). Whether the team passes its own report on, or the advisor reads it, is not recorded.
5. **Personal data.** An expense claim belongs to an employee and a company card to a card holder. Whether a team's report shows which person claimed or spent is not recorded. The contract flags the report as personal data until it is decided; Data Management & Security (Business Support) would need to review it.
6. **The Management Team's own report.** The graph names the Management Team's Team budget & profit-share allocation subdomain as a destination; it sits in another domain (Team Management) and no context-map row carries the report there.
7. **What the report shows beyond spend.** Whether it is grouped by kind of spend, by supplier or by budget line, and whether it marks spend beyond the budget, is not recorded. Nothing is recorded about what follows when spend goes beyond a team's budget; that would sit with the team.
8. **How it relates to the product P&L.** Business Support's Product P&L reporting is built from the same books; whether the spend report and the P&L must agree for the same period is not recorded.
