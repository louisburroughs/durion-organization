---
id: mgmt:catalog/contract/team-and-consolidated-bookkeeping
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/team-and-consolidated-bookkeeping
graph_nodes: [mgmt:capability/team-and-consolidated-bookkeeping]
sources:
  - mgmt:catalog/capability/team-and-consolidated-bookkeeping
  - mgmt:catalog/specification/team-and-consolidated-bookkeeping
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/policy/spend-reported-back-to-each-team
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 10)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 11)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development other 16)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-027)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-002)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-004)
---

# Team and consolidated bookkeeping: capability contract

Promises every team and the corporation that the revenue, payments and payroll costs supplied for recording stand in the books of the team they belong to and in the consolidated accounts, and that the recording decides nothing about a team's budget or spending. Written for `pt:journey/operating-budget-setting`, stage 6, where it registers a team's agreed budget as a fact the team owns (Product Team decision Finance 8); the capability's other journeys were not examined (entry, "Used by").

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Revenue by team | Revenue collected centrally, with the team that earned it (context map: "Revenue by team") | Revenue collection & billing operations (same domain) | no | when revenue is recorded |
| A payment | A payment made, with the team it belongs to (context map: "Payments") | Payables (same domain) | *Proposed:* Open; flagged yes until decided: an expense belongs to an employee and a card to a card holder (entry, Personal data) | when a payment is recorded |
| Payroll costs | Payroll costs, with the team they belong to (context map: "Payroll costs") | Payroll & benefits (Human Resources) | *Proposed:* Open; flagged yes until decided: whether they arrive per person or per team (entry, open question 8). Held in Payroll & benefits | when payroll costs are recorded |
| The team's accounts in the books | That the team has its own accounts | Accounting & financial reporting. *Proposed:* Open: which capability opens them (entry, open question 2) | no | always |
| A team's agreed operating budget | The operating budget the team agreed by consensus and recorded, as an agreed message (Finance 8; Team Management 11; Talent Development other 16) | Team budget & P&L (Product Team; Team finance steward, `pt:role/team-finance-steward`; event `pt:event/operating-budget-planning/agreed-budget-handed-over`, emitted by `pt:operation/operating-budget-planning/hand-over-agreed-budget`, under the cross-domain contract on the row "The team's agreed budget, registered"; second open register, pt2-027); the Business Support, Technical and Management Teams' own budget subdomains | no | when a team has agreed or revised its budget |
| An issued service credit or refund | A credit or refund issued to a team's customer, with the team it belongs to | Revenue collection & billing operations (same domain) | no | when it is issued (Finance 10) |
| The wish to read a team's books and actuals | Which team and which period; an input fact, not a request that is approved | Product economics & profit participation (Business Support Team); subdomains of Finance & Investor Relations | no | when the books are read |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The entry in the team's books | The item as recorded in the accounts of the team it belongs to, and in the consolidated accounts | Accounting & financial reporting | follows the input |
| Team books and actuals | A team's books and its actuals (context map: "Team books and actuals, so Business Support can explain each team's numbers") | Product economics & profit participation (Business Support Team) | *Proposed:* Open; flagged yes until decided (entry, Personal data) |
| Actuals | Spending and results as recorded in the books (context map: "Actuals") | Capital planning (same domain) | no |
| The team's actuals | Revenue and cost actuals from the books: payroll cost, supplier, expense and card spend, and issued credits and refunds as costs that reduce net subscription profit (Finance 8 and 10; Team Management 11) | Team budget & P&L (Product Team); the Business Support, Technical and Management Teams' own budget subdomains | *Proposed:* Open; flagged yes until decided (entry, Personal data) |
| Financial records | The records filings come from (context map: "Financial records") | Tax & statutory filings (same domain) | *Proposed:* Open |
| Closed results for the confirmation | Each team's closed results for the period and the closed consolidated results, which a calculated profit participation allocation is tested against | Calculated allocation confirmation (same subdomain; `mgmt:capability/calculated-allocation-confirmation` `requires` this capability, second open register mgmt2-002 and mgmt2-004) | no |
| *Proposed.* Entries held for review at the close | Entries recorded without a posting rule | Financial controller | follows the input |

## Preconditions

1. The team the item belongs to has its accounts in the books (specification, "Revenue, payments and payroll costs are recorded in the books of the team they belong to", Given; domain map, "per-team and consolidated accounts"). Open: which capability makes this true (entry, open question 2).
2. The item is supplied by the subdomain where it arises, with the team it belongs to (context map, the three rows into Accounting & financial reporting; same scenario, When).
3. For reading: the team and the period asked for have entries in the books (specification, "Business Support has each team's books and actuals to explain the team's numbers", Given).
4. For registering a budget: the team agreed it by consensus and recorded the decision (specification, "A team's agreed operating budget is registered in the books as a fact the team owns", Given; Finance 8).

## Guarantees

1. Revenue that belongs to a team is recorded in that team's books ("Revenue, payments and payroll costs are recorded in the books of the team they belong to"; policy, point 3).
2. Every payment supplied is recorded (same scenario; policy, point 3).
3. Payroll costs are recorded in the books of the team they belong to (same scenario; policy, point 3).
4. Each team has its own accounts and the corporation has consolidated accounts kept from the same records ("The books are kept for each team and for the corporation as a whole"; policy, points 1 and 2).
5. *Proposed.* An entry recorded without a posting rule is reviewed by the accountable role holder at the close ("An entry that no rule posts is reviewed at the close"; rests on the capability's candidate mode).
6. The team books and actuals are available to Business Support's Product economics & profit participation ("Business Support has each team's books and actuals to explain the team's numbers"; policy, point 4).
7. Recording an item never approves or refuses a team's spending and never changes a team's budget ("Keeping the books decides nothing for a team"; policy, point 5).
8. A team's agreed operating budget is registered in its books as a fact the team owns; registering it never changes it, and only the team changes it, by consensus ("A team's agreed operating budget is registered in the books as a fact the team owns"; Finance 8; Team Management 11; Talent Development other 16).
9. The team's revenue and cost actuals go back to the team from the books, all of them (payroll cost, supplier, expense and card spend), and an issued credit or refund is among them as a cost that reduces net subscription profit ("A team's actuals come back from the books, credits and refunds included"; Finance 8 and 10; Team Management 11).

## Error behaviour

Codes marked *new* are proposed in this run's notes and are not in `errors.md` yet. No scenario covers any of these; the handling is *Proposed:* shape only, and the `undecided` ones stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The team the item belongs to has no accounts in the books | `mgmt.not-ready.team-accounts-not-opened` | Nothing is recorded against another team's accounts | Have the accounts opened in Accounting & financial reporting, then start again |
| *Proposed.* An item is supplied without the team it belongs to | `mgmt.not-ready.book-entry-team-not-stated` (*new*) | The item is not put in any team's accounts by guess | The supplying subdomain states the team, then supplies it again |
| *Proposed.* An item belongs to a period that is closed | `mgmt.undecided.entry-for-closed-period` (*new*) | The closed period's actuals are unchanged | Stops and raises the open question (entry, open question 3) |
| *Proposed.* A cost belongs to several teams, or to none | `mgmt.undecided.cost-attribution-across-teams` (*new*) | The cost is not split by guess | Stops and raises the open question (entry, open question 4) |
| *Proposed.* An item no rule posts is to be coded and the limits AI works within are not set | `mgmt.undecided.bookkeeping-ai-limits-not-set` (*new*) | Open | Stops and raises the open question (entry, open question 7) |
| *Proposed.* A team's books are asked for and the team or the period has no entries | `mgmt.not-found.team-books-not-found` (*new*) | Nothing is returned as that team's books | Checks the team and the period |
| *Proposed.* A team's actuals are asked for a period that is not closed | `mgmt.undecided.open-period-team-actuals` (*new*) | Open: no rule says whether they may be given, or how they are marked | Stops and raises the open question |
| *Proposed.* A team's books are asked for over a link no context map records (for example by the team itself) | `mgmt.undecided.team-books-readers` (*new*) | Nothing is given on an unrecorded link | Stops and raises the open question (entry, open question 5) |

## Rules enforced

- `mgmt:catalog/policy/books-kept-per-team-and-consolidated`: guarantees 1 to 4, 6 and 7.
- `mgmt:catalog/policy/spend-reported-back-to-each-team`: the spend report agrees with these books (its contract, guarantee 2); nothing added here.
- The retention rules and legal holds (Business Support, Records management & retention; graph edge and decision of record): no catalog entry in this team; no guarantee here states a retention period.

## Related capabilities

Edges to other capabilities of the journey *Setting the team's operating budget* (`pt:journey/operating-budget-setting`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Consensus decision-making (`pt:capability/consensus-decision-making`) | precedes | Team and consolidated bookkeeping | The budget is agreed at stage 5, the registration is stage 6. Precondition 4 now rests on the agreement (Finance 8); a change to `requires` is for the graph (pass 2 notes) |
| Team decision record (`pt:capability/team-decision-record`) | precedes | Team and consolidated bookkeeping | Stage 5 before stage 6; as above |
| Calculated allocation confirmation (`mgmt:capability/calculated-allocation-confirmation`) | requires | Team and consolidated bookkeeping | The calculated profit participation allocation is confirmed against the closed books (second open register, mgmt2-002) |

## Links

- Capability entry: [`../capabilities/team-and-consolidated-bookkeeping.md`](../capabilities/team-and-consolidated-bookkeeping.md)
- Specification: [`../specifications/team-and-consolidated-bookkeeping.feature`](../specifications/team-and-consolidated-bookkeeping.feature)
- Rules: [`../policies/books-kept-per-team-and-consolidated.md`](../policies/books-kept-per-team-and-consolidated.md), [`../policies/spend-reported-back-to-each-team.md`](../policies/spend-reported-back-to-each-team.md)
- Decisions: Management domain map, Responsibilities confirmed in review ("The books: per-team and consolidated accounts, the period close and financial statements"); Decisions from review, "Is the standard billing service part of the finance system?"
- Cross-domain contracts it relies on: [`accounting-financial-reporting-to-product-economics-profit-participation-team-books-and-actuals`](accounting-financial-reporting-to-product-economics-profit-participation-team-books-and-actuals.md) (written with this contract). The row "Payroll & benefits to Accounting & financial reporting, Payroll costs" is for Human Resources to write, as the owner of what is exposed.

## Open questions

1. *Settled* (Finance 8; Team Management 11; Talent Development other 16): the agreed budget is registered (guarantee 8). *Settled* (second open register, pt2-027): a Product Team's agreed budget arrives as the event `pt:event/operating-budget-planning/agreed-budget-handed-over` under one cross-domain contract on the existing row "The team's agreed budget, registered" (Product Team context map; Management context map). Rows now exist for the Product Teams' actuals and for Business Support's actuals and agreed budget (Management context map, section 3). Still open: the contracts on those rows, and the rows for the Technical and Management Teams' agreed budgets and actuals.
2. Precondition 1 has no capability recorded that makes it true (entry, open question 2).
3. The personal-data cells follow from what Payroll & benefits and Payables hand over, which is not stated (entry, Personal data and open question 8).
4. Guarantee 5 rests on the graph's reason for the candidate mode only; what the review tests is not recorded (entry, open question 6).
5. Who may read a team's books besides Business Support (entry, open question 5).
6. Whether the code `mgmt.not-ready.team-accounts-not-opened`, defined for the funding envelope contract, should name this contract as the one that raises it.
