---
id: bss:catalog/contract/budget-to-actuals-tracking
status: accepted
steward: bss:role/bss-budget-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/budget-to-actuals-tracking
graph_nodes: [bss:capability/budget-to-actuals-tracking]
sources:
  - bss:catalog/capability/budget-to-actuals-tracking
  - bss:catalog/specification/budget-to-actuals-tracking
  - bss:catalog/contract/operating-budget-management
  - bss:catalog/contract/team-work-planning
  - mgmt:catalog/contract/team-spend-reporting
  - mgmt:catalog/policy/spend-reported-back-to-each-team
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 10)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 11)
---

# Budget-to-actuals tracking: capability contract

Promises the Business Support Team that the spend reported back to it is compared with its own operating budget, that a divergence is passed on for the adjustment of the team's plans, and that the comparison itself approves no spending and changes neither the budget nor the work plan. Written for `bss:journey/operating-budget-cycle`, stages 4 and 5; the capability's other journeys were not examined. It sits in **Team budget & profit-share allocation** (Business Support Team, Team Management). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The spend report | The team's expense and company-card spend for the period covered, set against its budget (context-map row: "Supplier, expense and company-card spend reported against the team's budget") | Payables, Management Team (`mgmt:capability/team-spend-reporting`) | *Proposed:* Open; flagged yes until decided: whether the report shows which person claimed or spent (Team spend reporting contract, open question 5). The record stays in Payables and in the books | always |
| The team's other actuals from the books | All the team's actuals from the books beyond expense and card spend: payroll cost and supplier spend (steward survey, Team Management 11) | Accounting & financial reporting, Management Team (graph, "source of the team's actuals"). Context-map row: "All the team's actuals from the books (payroll cost, supplier, expense and card spend), from Accounting & financial reporting" | *Proposed:* Open: payroll cost may show a person's pay if not aggregated; flagged yes until decided | always |
| The team's operating budget | The budget the spend is compared with | Team budget & profit-share allocation (`bss:capability/operating-budget-management`); Business Support budget steward | no | always |
| *Proposed.* The period compared | Open (entry, open question 2) | Open | no | always |
| *Proposed.* What counts as a divergence | Open: no threshold, tolerance or measure is recorded (entry, open question 1) | Open | no | when a divergence is to be passed on |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The comparison | How the team's reported spend stands against its operating budget for the period the report covers | Team budget & profit-share allocation; Business Support budget steward; the team's members. For the team's risks: Project management (`bss:capability/team-risk-reporting`; not examined) | *Proposed:* Open; flagged yes until decided (entry, open question 8) |
| A divergence | That the team's spending diverges from its operating budget, and by how much | Project management (`bss:capability/team-work-planning`); Business Support work coordinator (journey stage 5) | no |

Both outputs stay inside Team Management, where subdomains may share a model. Nothing is passed back to the Management Team.

## Preconditions

1. The team has an operating budget to compare the spend with (specification, Background; made true by `bss:capability/operating-budget-management`; journey stages 1 and 2). Open: whether it must be the agreed budget for the period compared.
2. A spend report for the team has been received from the Management Team (specification, Background; made true by `mgmt:capability/team-spend-reporting`, guarantees 1 and 3; context-map row).
3. For passing a divergence on: a comparison has been made and shows a divergence ("A divergence is passed on for the adjustment of the team's plans", Given). Open: what counts as one.

## Guarantees

1. The team knows how its reported spend stands against its operating budget for the period the report covers ("The team's reported spend is compared with its operating budget").
2. The spend compared is the spend the Management Team reported; the comparison adds and alters no spend (same scenario; Team spend reporting contract, guarantee 2).
3. The comparison approves and refuses no spending of the team ("The comparison decides nothing for the team"; `mgmt:catalog/policy/spend-reported-back-to-each-team`).
4. The comparison changes neither the operating budget nor the team's work plan ("The comparison decides nothing for the team").
5. A divergence is passed on to Project management, where the work plan is adjusted under the team's usual planning agreement, and the team's current work plan stands until the team agrees a revision ("A divergence is passed on for the adjustment of the team's plans"; Team work planning contract, guarantee 2; steward survey, Team Management 10).
6. After a divergence the operating budget changes only by the team's consensus, in Team budget & profit-share allocation ("A change to the budget after a divergence is the team's decision"; Operating budget management contract, guarantees 4 and 8; steward survey, Team Management 10).
7. It promises nothing about when a divergence becomes a matter for the Management Team: no Durion rule says so (entry, Rules; no scenario).
8. The actuals compared are all the team's actuals from the books (payroll cost, supplier, expense and card spend), and the profit share is not among them: it stays outside the operating budget, in its own allocation ("The actuals compared are all the team's actuals from the books"; steward survey, Team Management 11; only the expense and card spend have a route today, open question 3).

## Error behaviour

All codes are new with this contract, except where marked (exists). `bss.undecided.own-plan-adjustment-after-divergence` is no longer used: which plans are adjusted and who agrees is settled (steward survey, Team Management 10). No scenario covers them; the handling is *Proposed:* shape only, and the `undecided` ones stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has no operating budget to compare the spend with | `bss.not-ready.own-operating-budget-missing` (exists) | No comparison is given | Set the budget first (`bss:journey/operating-budget-cycle`, stages 1 and 2) |
| No spend report for the team has been received for the period asked for | `bss.not-ready.own-spend-report-not-received` | No comparison is given; nothing is shown as spend that was not reported (guarantee 2) | Read the report from the Management Team (`mgmt:capability/team-spend-reporting`); if none was issued, see that contract |
| *Proposed.* A comparison is asked for and none has been made for that period | `bss.not-found.own-budget-comparison-not-found` | Nothing is returned as a comparison | Have the comparison made once the spend report is received |
| The comparison is asked to change the budget or the work plan, or to approve or refuse spending | `bss.declined.own-tracking-changes-no-budget-or-plan` | The budget and the work plan stay as they were (guarantees 3 and 4) | Take a budget change to Operating budget management and the team's consensus; take a plan revision to Team work planning |
| *Proposed.* A divergence is to be passed on and no rule says what counts as one | `bss.undecided.own-spend-divergence-not-defined` | The comparison stands; nothing is passed on as a divergence on the caller's assumption | Stops and raises the open question (entry, open question 1) |
| *Proposed.* The period to compare is not defined, or the report and the budget cover different periods | `bss.undecided.own-tracking-period-not-defined` | Open | Stops and raises the open question (entry, open question 2) |
| *Proposed.* The comparison is asked for another team's spend | `bss.undecided.own-tracking-of-another-teams-spend` | Only the Business Support Team's own spend is compared | Stops and raises the open question (entry, open question 7) |

## Rules enforced

- `mgmt:catalog/policy/spend-reported-back-to-each-team`: precondition 2 and guarantee 3 (the report is information and decides nothing for the team).
- `pt:catalog/invariant/consensus-not-voting` (as extended to this team): guarantee 6.
- No rule in a catalog states what a divergence is; guarantee 5 passes on only what a rule, once written, would define.

## Related capabilities

Edges to capabilities of `bss:journey/operating-budget-cycle`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Budget-to-actuals tracking | requires | Team spend reporting (`mgmt:capability/team-spend-reporting`) | Precondition 2: the spend compared is the spend that capability reported (its guarantees 1 and 3; context-map row) |
| Budget-to-actuals tracking | requires | Operating budget management (`bss:capability/operating-budget-management`) | Precondition 1: the budget the spend is compared with is set there (journey stages 1 and 2 before stage 4) |
| Budget-to-actuals tracking | triggers | Team work planning (`bss:capability/team-work-planning`) | Stage 5, "Adjustment of plans where spending diverges": a divergence is the occasion for a revision of the plan (guarantee 5). That contract now names a spending divergence among its inputs (steward survey, Team Management 10) |
| Budget-to-actuals tracking | requires | Team and consolidated bookkeeping (`mgmt:capability/team-and-consolidated-bookkeeping`) | Stage 4: budget-to-actuals holds all actuals from the books, payroll cost, supplier, expense and card spend (steward survey, Team Management 11; graph edge resting on it). Context-map row: all the team's actuals from the books, from Accounting & financial reporting |

No edge to Consensus decision-making: the budget's agreement is a precondition of the budget, carried by Operating budget management.

## Links

- Capability entry: [`../capabilities/budget-to-actuals-tracking.md`](../capabilities/budget-to-actuals-tracking.md)
- Specification: [`../specifications/budget-to-actuals-tracking.feature`](../specifications/budget-to-actuals-tracking.feature)
- Rules: [`spend-reported-back-to-each-team`](../../../management/knowledge-catalog/policies/spend-reported-back-to-each-team.md), [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md)
- Decisions: Management domain map, Decisions from review, "Who owns employee expenses, company cards and financial fraud?" ("Finance reports the spend back to the teams against their budgets"); Business Support domain map, Decisions from review, "How does Business Support run itself?".
- Cross-domain contracts it relies on: none exists. The row "Team budget & profit-share allocation | Supplier, expense and company-card spend reported against the team's budget | Into Business Support" (Management map: Business Support Team, Payables, out to the team) has no cross-domain contract; the Management Team owns what is exposed, so the contract is its to write (Team spend reporting contract, Links). The Product Team's identical row has [`payables-to-team-budget-pl-spend-against-budget`](../../../management/knowledge-catalog/contracts/payables-to-team-budget-pl-spend-against-budget.md).

## Open questions

1. What counts as a divergence (inputs; precondition 3; guarantee 5).
2. The period compared, and whether the budget must be the agreed one for that period (precondition 1).
3. Partly settled: all actuals from the books are compared, payroll cost, supplier, expense and card spend (steward survey, Team Management 11, 7 December 2026). Still open: whether payroll cost reaches the team aggregated or per person.
4. Partly settled: the agreed budget goes to the books as a fact the team owns (steward survey, Team Management 11; Operating budget management contract, guarantee 9). The context-map row to Accounting & financial reporting carries it; whether a contract realizes it is open (needs agreement from `mgmt-finance-investor-relations`).
5. Settled; no longer open: the work plan is adjusted in Project management under the team's usual planning agreement, and the budget itself changes only by the team's consensus (steward survey, Team Management 10).
6. Whether the comparison shows which person claimed or spent (personal-data cells).
7. Whether Financial Advisory uses this capability for other teams' spend (`bss:journey/spend-variance-advice`, stage 1).
8. Guarantee 7 has no scenario. The error rows have none either.
