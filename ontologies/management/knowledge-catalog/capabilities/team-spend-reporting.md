---
id: mgmt:catalog/capability/team-spend-reporting
status: accepted
steward: mgmt:role/payables-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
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
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 17)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 8)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 11)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development other 16)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 5)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 6)
---

# Team spend reporting

Reports expense, card and supplier spend back to each team against its budget, in one spend report that goes to the team, which shares it with Financial Advisory when it requests advice (decided 7 December 2026, Finance & Investor Relations 1; reworded by conflict 5, confirmed 9 December 2026). The report is information for the team it is about: the team owns its budget and decides what to do with what it reads. Payables sends no standing copy to Business Support.

## Where it sits

Payables subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The books the report agrees with sit in Accounting & financial reporting, in the same domain.

## Roles

- Accountable: Payables specialist (`mgmt:role/payables-specialist`).
- Contributing: Financial controller (`mgmt:role/financial-controller`: the per-team books the spend reports agree with); Management Team budget steward (`mgmt:role/management-budget-steward`: receipt of the Management Team's spend against its own budget).
- On the receiving side, per the journey maps: Team finance steward (Product Team), Team budget steward (Technical Team), Business Support budget steward.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: reports of spend against budget are generated from the books and card data on a schedule.

## Starts when

Not settled by one source. The graph says the reports are generated "on a schedule"; the journey *Reporting spend and results to each team against its budget* (`mgmt:journey/team-spend-and-results-reporting`) starts when a period is closed. Which schedule, and whether spend of a period that is not closed is reported, is open (open question 3).

In `bss:journey/budget-planning-advice`, stage 2 ("Assembly of results, forecasts and recorded spend"), nothing is generated on request: a team that starts drafting or revising its operating budget reads the spend already reported to it.

## Ends when

Each team has its spend reported back to it against its budget (domain map, Payables). In `bss:journey/budget-planning-advice` the recorded spend is to hand, beside the product results and the forecast, for the review of the draft budget in stage 3.

## Exceptions

Settled by a recorded decision:

- Payables sends the report to the team only. Business Support's Financial Advisory sees it when the team shares it with its request for advice; there is no standing feed to Financial Advisory (Finance & Investor Relations 1 as reworded by conflict 5). Anyone else who asks is not given it on that decision.
- The team's agreed budget is registered once, in Accounting & financial reporting; this capability reads it there and holds no copy of it (conflict 6).
- A team that has not yet registered an agreed budget in its books is reported its spend only, with a statement that no agreed budget is registered (Proposal, resting on Finance & Investor Relations 1 and conflict 6; second confirmation cycle, Q-047; open question 2).

Not settled; each is an open question:

- Spend is asked for a period for which no report has been issued, or for a period that is not closed (open question 3).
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

1. **Supplier spend: settled.** One spend report holds supplier spend, expenses and card spend (Finance & Investor Relations 1, 7 December 2026). The three context-map rows still say "expense and company-card spend" and need updating; the graph has Team purchase payment only `precedes` this capability.
2. **Where the team's budget comes from: settled.** Each team's agreed budget is registered once in the books the Management Team keeps (Accounting & financial reporting), so spend is reported against it; the team still owns and changes its budget by consensus (Product Team Finance 8; Business Support Team Management 11; Technical Talent Development other 16; conflict 6). The report reads it from the books; Payables holds no register of its own. Before a team has registered one, its report goes out with the spend only and says that no agreed budget is registered; `mgmt.undecided.team-budget-not-available-for-spend-report` is retired (second confirmation cycle, Q-047, 10 December 2026; the spend-only behaviour is a Proposal resting on Finance & Investor Relations 1 and conflict 6, not a decision in its own words).
3. **The schedule and the period.** How often a report is issued, which period it covers, and whether spend of a period that is not closed may be reported.
4. **Who may read a team's report besides that team: settled for Financial Advisory (conflict 5).** Payables sends the report to the team only; the team shares it with Financial Advisory when it requests advice. No standing Payables-to-Pricing, budgeting & expense advisory row is drawn, so no row is needed.
5. **Personal data: partly settled.** The report passes on only aggregates or the minimum needed, and Finance records carry no more personal data than a payment or a fraud finding needs (Finance & Investor Relations other 17). Whether the minimum for a spend report ever includes who claimed or spent is not stated; the flags stay set until Data Management & Security (Business Support) reviews them.
6. **The Management Team's own report.** The graph names the Management Team's Team budget & profit-share allocation subdomain as a destination; it sits in another domain (Team Management) and no context-map row carries the report there.
7. **What the report shows beyond spend.** Whether it is grouped by kind of spend, by supplier or by budget line, and whether it marks spend beyond the budget, is not recorded. Nothing is recorded about what follows when spend goes beyond a team's budget; that would sit with the team.
8. **How it relates to the product P&L.** Business Support's Product P&L reporting is built from the same books; whether the spend report and the P&L must agree for the same period is not recorded.
