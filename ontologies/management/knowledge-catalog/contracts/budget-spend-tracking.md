---
id: mgmt:catalog/contract/budget-spend-tracking
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: mgmt:capability/budget-spend-tracking
graph_nodes: [mgmt:capability/budget-spend-tracking]
sources:
  - mgmt:catalog/capability/budget-spend-tracking
  - mgmt:catalog/specification/budget-spend-tracking
  - mgmt:catalog/policy/spend-reported-back-to-each-team
  - mgmt:catalog/contract/team-spend-reporting
  - mgmt:catalog/contract/team-spending-decisions
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
---

# Budget spend tracking: capability contract

Promises the Management Team's members that the team's reported spending is compared with its own operating budget and that a drift is made known, and promises everyone else that the tracking changes no budget and no books and follows no other team's spend. It promises nothing about what counts as drift: that is not set. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The Management Team's operating budget | The agreed budget | Team budget & profit-share allocation (`mgmt:capability/operating-budget-planning`) | no | always |
| The Management Team's own spend report | The team's expense and company-card spend for the period, against its budget | Payables (`mgmt:capability/team-spend-reporting`; graph relation). No context-map row | Open; flagged yes until decided (Team spend reporting contract) | always |
| The team's actuals from the books | The team's recorded spending | Accounting & financial reporting (graph relation). No context-map row | Open; flagged yes until decided | Open: whether beside the report or only through it |
| What counts as drift | The measure by which spending has departed from the budget | Open: not set | no | Open |
| The team's usage report for the period | What the Management Team used of Business Support's services, counted per team and per service, as information and never as a charge; event `bss:event/team-usage-reporting/usage-report` | Service usage & demand reporting, Business Support Team, under `bss:catalog/contract/service-usage-demand-reporting-to-mgmt-team-budget-usage-reports`; read by the Management budget steward (R-09) | no | when issued (fifth open register bss5-024; bss4-015) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The budget position | The team's spending for the period compared with its operating budget, and what is left | Team budget & profit-share allocation (Team spending decisions; Operating budget planning); Management Team budget steward | no |
| The drift | That spending has drifted from the budget, and by how much | Management Team budget steward; Project management (`mgmt:capability/team-work-planning`), same domain, where plans are adjusted | no |
| The matter, returned as not for this capability | That the spend is another team's | The requester | no |

## Preconditions

1. The Management Team has an operating budget ("The Management Team's spending is followed against its operating budget", Given; `mgmt:capability/operating-budget-planning`).
2. The team's spend for the period has been reported to it (same scenario; `mgmt:journey/mgmt-operating-budget-cycle`, stage 4; made true by `mgmt:capability/team-spend-reporting`).

## Guarantees

1. The Management Team's reported spending for a period is compared with its operating budget ("The Management Team's spending is followed against its operating budget").
2. The comparison shows only spend that was reported and a budget the team has set; nothing is estimated in their place (same scenario; `mgmt:catalog/contract/team-spend-reporting`, guarantees 2 and 5).
3. A drift that is found is made known to the Management Team budget steward, and plans are adjusted in the team's work planning, not by the tracking ("Drift is made known so that plans are adjusted"; graph description and mode reason). It promises nothing about what counts as drift (open question 2).
4. The tracking changes neither the operating budget nor the books; a change to the budget remains the team's consensus decision ("Tracking changes neither the budget nor the books"; Management domain map, Decisions from review, 5 December 2026).
5. Another team's spend is never tracked here; a Product Team follows its own spend in its own budget tracking ("A Product Team's spend is not tracked here"; graph description; `mgmt:catalog/policy/spend-reported-back-to-each-team`, point 4).

## Error behaviour

Codes marked (exists) are in the team's [`errors.md`](errors.md); the others are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The Management Team has no operating budget | `mgmt.not-ready.operating-budget-missing` (exists) | Nothing is compared (guarantee 2) | Sets the budget first, in the team's own budget journey |
| No spend report has been issued to the Management Team for the period | `mgmt.not-found.spend-report-not-issued` (exists) | Nothing is compared | Asks again once the report has been issued |
| The spend is another team's (for example a Product Team's purchase) | `mgmt.not-permitted.not-management-team-spend` | Guarantee 5 | The team follows it in its own budget tracking; its report comes from Team spend reporting, in Payables |
| The tracking is asked to change the budget or the books | `mgmt.not-permitted.tracking-changes-no-budget` | Guarantee 4 | Takes a budget change to the team's consensus decision; a correction of the books to Accounting & financial reporting |
| It must be known whether spending has drifted, or what follows a drift | `mgmt.undecided.budget-drift-not-defined` | Open; the budget position is still given | Stops and raises the open question (open question 2) |
| Spend against the corporation's own capital spending plan is to be tracked | `mgmt.undecided.capital-plan-spend-tracking` | Open | Stops and raises the open question (open question 4) |
| The period to track is not closed, or no period is defined | `mgmt.undecided.spend-reporting-period` (exists) | Open | Stops and raises the open question |

## Rules enforced

- `mgmt:catalog/policy/spend-reported-back-to-each-team`: where the spend comes from (points 1 and 2), and guarantee 5 with point 4.
- `pt:catalog/invariant/consensus-not-voting`, through the Management Team's consensus decision-making: guarantee 4 (a budget change is the team's).

Guarantees 1 and 3 rest on the graph's description, mode and mode reason, which are candidates.

## Related capabilities

Edges to capabilities of `pt:journey/product-purchase-to-payment` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Budget spend tracking | (none) | | |

None is reported. The journey places this capability in stage 7 beside the Product Team's Budget tracking and variance (`pt:capability/budget-tracking-and-variance`), after the payment of the supplier (stage 6). By guarantee 5 this capability compares nothing for a Product Team, so no source shows that anything it produces is needed by, starts or is ordered with another capability of the journey (open question 1).

## Links

- Capability entry: [`../capabilities/budget-spend-tracking.md`](../capabilities/budget-spend-tracking.md)
- Specification: [`../specifications/budget-spend-tracking.feature`](../specifications/budget-spend-tracking.feature)
- Rules: [`../policies/spend-reported-back-to-each-team.md`](../policies/spend-reported-back-to-each-team.md)
- Decisions: Management domain map, Decisions from review: "Who owns employee expenses, company cards and financial fraud?"; 5 December 2026, "Is a budget confirmation a condition of opening a vacancy or of handing a selected hire over?" (the budget and any change to it are agreed by the team's consensus)
- Cross-domain contracts it relies on: none exists for the Management Team's own report. [`payables-to-team-budget-pl-spend-against-budget`](payables-to-team-budget-pl-spend-against-budget.md) carries the report to Product Teams only; Payables is the side that exposes it.

## Open questions

1. Whether `pt:journey/product-purchase-to-payment`, stage 7, and `pt:journey/budget-tracking-and-variance`, stage 1, should use this capability at all, or Team spend reporting (entry, open question 1). Guarantee 5 follows the graph description.
2. What counts as drift, who is told and when, and whether the capability itself adjusts plans (description) or work planning does (mode reason).
3. No context-map row carries the Management Team's own spend report or its actuals to this subdomain; the tool design has no event.
4. Whether spend against the corporation's own capital spending plan is tracked here (`mgmt:journey/mgmt-corporate-capital-spending`, stage 7).
5. Whether supplier spend is in what is reported, the reporting schedule and period, and whether the report names a person: all open in Team spend reporting.
6. What an AI agent may do: the secondary mode has AI explain drift; no scenario covers it.
