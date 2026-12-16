---
id: mgmt:catalog/contract/team-spend-reporting
status: accepted
steward: mgmt:role/payables-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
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
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 17)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 8)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 11)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development other 16)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 5)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 6)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (Confirmation 16)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-047)
---

# Team spend reporting: capability contract

Promises each team that the supplier, expense and company-card spend that belongs to it is reported back to it against its budget in one report, in agreement with the team's books, as information only, and that the report goes to the team alone, which may share it with Business Support's Financial Advisory when it requests advice (Finance & Investor Relations 1 as reworded by conflict 5). It never approves, refuses or changes a team's budget or spending, and never changes the books. Written for `bss:journey/budget-planning-advice`, stage 2; the capability's other journeys were not examined (capability entry, "Used by").

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's accounts in the books | That the team has its own accounts (domain map: "per-team and consolidated accounts") | Accounting & financial reporting (same domain) | no | always |
| The team's recorded spend | Supplier, expense and company-card spend that belongs to the team, as recorded in its books (Finance & Investor Relations 1) | Accounting & financial reporting (same domain); the spend arises in Payables | Only the minimum needed (Finance & Investor Relations other 17); *Proposed:* flagged yes until Data Management & Security reviews it (entry, open question 5). Held in Payables and in the books | when a report is issued |
| The team's budget | The agreed budget the spend is set against, as registered once in the team's books (Finance 8; Team Management 11; Talent Development other 16; conflict 6). Read there; Payables holds no copy | Accounting & financial reporting (same domain; registered by `mgmt:capability/team-and-consolidated-bookkeeping`) | no | when a report is issued |
| *Proposed.* The period the report covers | Open (entry, open question 3) | Open | no | always |
| A team's wish to read its spend report | That the team the report is about reads it; an input fact, not a request that is approved | The team's own budget subdomain (Team budget & P&L in a Product Team); Team finance steward (`pt:role/team-finance-steward`) | no | when a report is read |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The spend report | The team's supplier, expense and company-card spend for the period covered, set against its budget, in one report | Team budget & P&L (Product Team); Team budget & profit-share allocation (Business Support Team; Technical Team) (context-map rows) | Aggregates or the minimum needed (Finance & Investor Relations other 17); *Proposed:* flagged yes until reviewed (entry, open question 5) |
| *Proposed.* The Management Team's own spend report | The same, for the Management Team | Team budget & profit-share allocation (Management Team; graph). Open: no context-map row carries it (entry, open question 6) | As above |
| (none to Financial Advisory) | Removed by conflict 5: no standing copy goes to Financial Advisory. The team shares the report with it when it requests advice; that act is the team's, not an output of this capability | None; no context-map row is drawn | n/a |

## Preconditions

1. The team has its accounts in the books (domain map, Accounting & financial reporting; made true by `mgmt:capability/team-and-consolidated-bookkeeping`; specification, "A team's expense and company-card spend is reported back to it against its budget", first Given).
2. The spend that belongs to the team is recorded in its books (context map, Payables to Accounting & financial reporting: "Every payment is recorded"; graph descriptions of `mgmt:capability/employee-expense-reimbursement` and `mgmt:capability/company-card-administration`; same scenario, second Given).
3. For the comparison against the budget: the team's budget is available to set the spend against (same scenario, third Given). Made true by the team's agreed budget registered once in its books (`mgmt:capability/team-and-consolidated-bookkeeping`, guarantee 8; Finance 8; conflict 6); the report reads it there and Payables holds no register. *Proposed:* A team with no agreed budget registered yet still has its report, with the spend only (guarantee 9).
4. For reading: a spend report has been issued for the team and the period asked for (specification, "A team drafting its budget has its recorded spend to hand", first Given).

## Guarantees

1. The supplier, expense and company-card spend that belongs to a team is reported back to that team against its budget, in one report ("A team's supplier, expense and company-card spend is reported back to it against its budget"; policy, points 1, 2 and 5).
2. The spend in the report is the spend recorded in the team's books ("The spend report agrees with the team's books").
3. Every team is reported its own spend: a Product Team, the Business Support Team and the Technical Team ("Every team is reported its own spend"; policy, point 3).
4. The report is information. It never approves or refuses a team's spending, and what to do about the spend remains the team's decision ("The spend report is information and decides nothing for the team"; policy, point 4).
5. Issuing or reading a report never changes the books or a team's budget ("The spend report agrees with the team's books"; "The spend report is information and decides nothing for the team").
6. A team that drafts or revises its operating budget has the spend report issued to it to hand, and the decision on the budget remains the team's ("A team drafting its budget has its recorded spend to hand").
7. The report goes to the team only. Financial Advisory sees it when the team shares it with its request for advice; no standing copy goes to Financial Advisory ("The spend report goes to the team, which shares it with Financial Advisory"; policy, point 6).
8. The report carries only aggregates or the minimum personal data needed, including when the team passes it on ("The spend report passes on only aggregates or the minimum needed"; policy, point 7).
9. *Proposed.* For a team that has not yet registered an agreed budget in its books, the report goes out with the spend only and states that no agreed budget is registered; nothing is shown as a budget the team has not set (Proposal, resting on SS Finance & Investor Relations 1 and conflict 6; second confirmation cycle, Q-047, 10 December 2026; "A team with no registered budget is reported its spend only").

## Error behaviour

Codes are defined in [`errors.md`](errors.md). No scenario covers any of these. The refusal to anyone other than the team rests on conflict 5 and Confirmation 16; the other rows are *Proposed:* shape only, and the `undecided` one stops and raises the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The team has no accounts in the books | `mgmt.not-ready.team-accounts-not-opened` | No report is issued for the team | Has the accounts opened in Accounting & financial reporting, then starts again |
| *Proposed.* A report is to be issued or read for a period no rule defines, or for a period that is not closed | `mgmt.undecided.spend-reporting-period` | Open | Stops and raises the open question (entry, open question 3) |
| *Proposed.* A team asks for its spend report and none has been issued for that period | `mgmt.not-found.spend-report-not-issued` | Nothing is returned as a report; the books are unchanged | Asks again once the report has been issued |
| A team's spend report is asked for by someone other than that team | `mgmt.not-permitted.spend-report-to-other-than-the-team` (draft name; open register 2, Confirmations 16 and 17) | Nothing is given; the team's own report stays available to it (guarantee 7) | Asks the team, which may share its report (conflict 5) |

## Rules enforced

- `mgmt:catalog/policy/spend-reported-back-to-each-team`: guarantees 1, 3, 4, 7 and 8.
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

1. Supplier spend is in the report (Finance & Investor Relations 1). The context-map rows name supplier spend; Team spend reporting `requires` Team purchase payment (team purchase payment contract, Related capabilities).
2. *Settled* (Finance 8; Team Management 11; Talent Development other 16; conflict 6; second confirmation cycle, Q-047): each team's agreed budget is written to the books, and the report reads it there (precondition 3). For a team that has not yet registered one, the report goes out with the spend only and says so (guarantee 9, a Proposal resting on Finance & Investor Relations 1 and conflict 6). `mgmt.undecided.team-budget-not-available-for-spend-report` is retired with no replacement. If a recorded decision is found that a report to a team not yet registered must be withheld, the code comes back (Q-047 condition).
3. The schedule and the period, and spend of a period that is not closed (entry, open question 3). The funding envelope contract's `mgmt.not-ready.period-not-closed` is not reused here because no source says a spend report waits for the close.
4. *Settled (conflict 5):* Financial Advisory gets the report from the team with its request for advice, not from Payables; no row or cross-domain contract is needed. Anyone other than the team who asks Payables for it is refused (`mgmt.not-permitted.spend-report-to-other-than-the-team`, which replaces the retired `mgmt.undecided.spend-report-readers`; open register 2, Confirmation 16). `bss:catalog/contract/budget-planning-advice` takes the draft budget and the product results as inputs, not the spend report; that is for `bss-financial-advisory`.
5. Whether the minimum personal data in a report ever includes who claimed or spent (entry, open question 5). The personal-data cells stay flagged until it is reviewed.
6. The Management Team's own report crosses from Finance & Investor Relations to Team Management with no context-map row (entry, open question 6).
7. Precondition 1's code is the one the funding envelope contract already uses.
