---
id: mgmt:catalog/contract/team-spend-reporting
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: mgmt:capability/team-spend-reporting
graph_nodes: [mgmt:capability/team-spend-reporting]
sources:
  - mgmt:catalog/capability/team-spend-reporting
  - mgmt:catalog/specification/team-spend-reporting
  - mgmt:catalog/policy/spend-reported-back-to-each-team
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
---

# Team spend reporting: capability contract

Promises each team that the expense and company-card spend that belongs to it is reported back to it against its budget, in agreement with the team's books, as information only. It never approves, refuses or changes a team's budget or spending, and never changes the books. Written for `bss:journey/budget-planning-advice`, stage 2; the capability's other journeys were not examined (capability entry, "Used by").

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's accounts in the books | That the team has its own accounts (domain map: "per-team and consolidated accounts") | Accounting & financial reporting (same domain) | no | always |
| The team's recorded spend | Expense and company-card spend that belongs to the team, as recorded in its books. Open: whether supplier spend is included (entry, open question 1) | Accounting & financial reporting (same domain); the spend arises in Payables | Open; flagged yes until decided: a claim belongs to an employee and a card to a card holder (entry, open question 5). Held in Payables and in the books | when a report is issued |
| The team's budget | The budget the spend is set against. Open: no agreed message carries it (entry, open question 2) | Open (each team's own budget subdomain holds it) | no | when a report is issued |
| The period the report covers | Open (entry, open question 3) | Open | no | always |
| A team's wish to read its spend report | That the team the report is about reads it; an input fact, not a request that is approved | The team's own budget subdomain (Team budget & P&L in a Product Team); candidate role Team finance steward | no | when a report is read |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The spend report | The team's expense and company-card spend for the period covered, set against its budget | Team budget & P&L (Product Team); Team budget & profit-share allocation (Business Support Team; Technical Team) (context-map rows) | Open; flagged yes until decided (entry, open question 5) |
| The Management Team's own spend report | The same, for the Management Team | Team budget & profit-share allocation (Management Team; graph). Open: no context-map row carries it (entry, open question 6) | Open; flagged yes until decided |
| The recorded spend, for the review of a draft budget | Open: no context-map row carries the spend report to Business Support's Financial Advisory (entry, open question 4) | Open | Open |

## Preconditions

1. The team has its accounts in the books (domain map, Accounting & financial reporting; made true by `mgmt:capability/team-and-consolidated-bookkeeping`; specification, "A team's expense and company-card spend is reported back to it against its budget", first Given).
2. The spend that belongs to the team is recorded in its books (context map, Payables to Accounting & financial reporting: "Every payment is recorded"; graph descriptions of `mgmt:capability/employee-expense-reimbursement` and `mgmt:capability/company-card-administration`; same scenario, second Given).
3. The team's budget is available to set the spend against (same scenario, third Given). Open: nothing recorded makes this true (entry, open question 2).
4. For reading: a spend report has been issued for the team and the period asked for (specification, "A team drafting its budget has its recorded spend to hand", first Given).

## Guarantees

1. The expense and company-card spend that belongs to a team is reported back to that team against its budget ("A team's expense and company-card spend is reported back to it against its budget"; policy, points 1 and 2).
2. The spend in the report is the spend recorded in the team's books ("The spend report agrees with the team's books").
3. Every team is reported its own spend: a Product Team, the Business Support Team and the Technical Team ("Every team is reported its own spend"; policy, point 3).
4. The report is information. It never approves or refuses a team's spending, and what to do about the spend remains the team's decision ("The spend report is information and decides nothing for the team"; policy, point 4).
5. Issuing or reading a report never changes the books or a team's budget ("The spend report agrees with the team's books"; "The spend report is information and decides nothing for the team").
6. A team that drafts or revises its operating budget has the spend report issued to it to hand, and the decision on the budget remains the team's ("A team drafting its budget has its recorded spend to hand").

## Error behaviour

Codes are defined in [`errors.md`](errors.md). No scenario covers any of these; the handling is *Proposed:* shape only, and the `undecided` ones stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has no accounts in the books | `mgmt.not-ready.team-accounts-not-opened` | No report is issued for the team | Has the accounts opened in Accounting & financial reporting, then starts again |
| The team's budget is not available to set the spend against | `mgmt.undecided.team-budget-not-available-for-spend-report` | Nothing is shown as a budget that the team has not set (guarantees 2 and 5). Open: whether spend is then reported without a comparison | Stops and raises the open question (entry, open question 2) |
| A report is to be issued or read for a period no rule defines, or for a period that is not closed | `mgmt.undecided.spend-reporting-period` | Open | Stops and raises the open question (entry, open question 3) |
| A team asks for its spend report and none has been issued for that period | `mgmt.not-found.spend-report-not-issued` | Nothing is returned as a report; the books are unchanged | Asks again once the report has been issued |
| A team's spend report is asked for by someone other than that team | `mgmt.undecided.spend-report-readers` | The team's own report stays available to it; nothing is given on an unrecorded link | Stops and raises the open question (entry, open question 4) |

## Rules enforced

- `mgmt:catalog/policy/spend-reported-back-to-each-team`: guarantees 1, 3 and 4.
- "Every payment is recorded" (Management context map; no catalog entry yet): precondition 2 and guarantee 2.

## Related capabilities

Edges to other capabilities of the journey *Advising a team on its budget* (`bss:journey/budget-planning-advice`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Team spend reporting | parallel_with | Product P&L reporting (`bss:capability/product-p-l-reporting`) | Both are in stage 2, "Assembly of results, forecasts and recorded spend"; no source makes one wait for the other |
| Team spend reporting | parallel_with | Revenue and cost forecasting (`pt:capability/revenue-and-cost-forecasting`) | Same stage; no source makes one wait for the other |
| Team spend reporting | precedes | Budget planning advice (`bss:capability/budget-planning-advice`) | Order only: stage 2 before stage 3. The advice contract's inputs do not name the spend report, so no `requires` is reported |
| Team spend reporting | precedes | Expense advice (`bss:capability/expense-advice`) | Order only: stage 2 before stage 3 |

## Links

- Capability entry: [`../capabilities/team-spend-reporting.md`](../capabilities/team-spend-reporting.md)
- Specification: [`../specifications/team-spend-reporting.feature`](../specifications/team-spend-reporting.feature)
- Rules: [`../policies/spend-reported-back-to-each-team.md`](../policies/spend-reported-back-to-each-team.md)
- Decisions: Management domain map, Decisions from review, "Who owns employee expenses, company cards and financial fraud?"
- Cross-domain contracts it relies on: [`payables-to-team-budget-pl-spend-against-budget`](payables-to-team-budget-pl-spend-against-budget.md) (Product Teams). The identical rows to the Business Support Team and the Technical Team have no cross-domain contract yet.

## Open questions

1. Whether supplier spend is in the report (entry, open question 1). The guarantees name expense and company-card spend only, as the decision and the context-map rows do.
2. Precondition 3 has no source that makes it true: no agreed message carries a team's agreed budget to the Management Team (entry, open question 2). The code `mgmt.undecided.team-budget-not-available-for-spend-report` marks it.
3. The schedule and the period, and spend of a period that is not closed (entry, open question 3). The funding envelope contract's `mgmt.not-ready.period-not-closed` is not reused here because no source says a spend report waits for the close.
4. Who besides the team may read its report, and how the recorded spend reaches Business Support's review of a draft budget (entry, open question 4). `bss:catalog/contract/budget-planning-advice` takes the draft budget and the product results as inputs, not the spend report.
5. Whether the report shows which person claimed or spent (entry, open question 5). The personal-data cells follow from the answer.
6. The Management Team's own report crosses from Finance & Investor Relations to Team Management with no context-map row (entry, open question 6).
7. Precondition 1 names a capability with no catalog entry yet (Team and consolidated bookkeeping); its code here is the one the funding envelope contract already uses.
