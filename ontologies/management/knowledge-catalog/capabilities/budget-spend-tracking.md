---
id: mgmt:catalog/capability/budget-spend-tracking
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/budget-spend-tracking]
sources:
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - mgmt:catalog/policy/spend-reported-back-to-each-team
  - mgmt:catalog/capability/team-spending-decisions
  - mgmt:catalog/capability/operating-budget-planning
  - mgmt:catalog/contract/team-spend-reporting
---

# Budget spend tracking

Following the Management Team's spending against its operating budget and adjusting plans when it drifts.

**Proposal.** The capability is in the graph as a candidate (`basis: proposal`) and is not agreed.

It tracks the Management Team's **own** spending only. A Product Team follows its own spend in its own capability (Budget tracking and variance, `pt:capability/budget-tracking-and-variance`), and the report every team receives is made in Payables ([spend reporting policy](../policies/spend-reported-back-to-each-team.md)).

## Where it sits

Subdomain **Team budget & profit-share allocation** (`mgmt:subdomain/team-budget`), in the Management Team's **Team Management** domain: the team's own self-management. A subdomain says where the responsibility sits; it does not act.

The graph relates the capability to two subdomains of Finance & Investor Relations:

- **Accounting & financial reporting:** "source of the team's actuals from the books".
- **Payables:** "reporting of the team's expense and company-card spend back against its budget".

No context-map row carries either to this subdomain (Open questions, 2).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Management Team budget steward (`mgmt:role/management-budget-steward`).
- **Contributing:** the graph names none for this capability.
- **In the journeys' stages:** Payables specialist (`mgmt:role/payables-specialist`), who issues the report the tracking starts from, in Payables' own capability.

## How it is done

Candidate, from the graph: mode **deterministic**, with an AI-autonomous secondary mode; provider **in-house**. Reason given there: "Comparing actual spending with budget is calculation; AI can explain drift, and adjusting plans falls to work planning."

## Starts when

The Management Team's spend for a period is reported against its budget (`mgmt:journey/mgmt-operating-budget-cycle`, stage 4 before stage 5; `mgmt:journey/mgmt-team-spending`, stage 4; `mgmt:journey/team-spend-and-results-reporting`, stage 4, "Use by each team in its own budget tracking").

## Ends when

The team's spending for the period stands compared with its operating budget, and, where it has drifted, the drift is known to the team so that plans are adjusted in its work planning (graph description and mode reason; `mgmt:journey/mgmt-operating-budget-cycle`, Outcome).

## Exceptions

Settled by a source:

- **Another team's spend is not tracked here.** By the graph description the capability follows the Management Team's spending. A Product Team's spend is followed by that team (Product Team journey map, Budget tracking and variance), and the report to it is a service from Payables, never an approval gate (spend reporting policy, point 4).
- **Tracking changes neither the budget nor the books.** The budget, and any change to it, is agreed by the team's consensus (Management domain map, Decisions from review, 5 December 2026, "Is a budget confirmation a condition of opening a vacancy ...": "The budget itself, and any change to it, is still agreed by the team's consensus"). The books are kept in Accounting & financial reporting.
- **No budget, no comparison.** Nothing is shown as a budget the team has not set (Team spend reporting contract, guarantees 2 and 5).

Not settled; each is an open question:

- What counts as drift, and what the team must then do.
- Whether the corporation's own capital spending is tracked here against its plan.
- No spend report has reached the team for the period.

## Rules it depends on

No new rule is written.

- [Spend is reported back to each team against its budget](../policies/spend-reported-back-to-each-team.md) (Management Team, draft): where the reported spend comes from; the policy notes that no context-map row carries the report to the Management Team's own budget.
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft), through the Management Team's [Consensus decision-making](consensus-decision-making.md): a change to the budget is the team's decision, not the tracking's.

## Used by

- `pt:journey/product-purchase-to-payment`, "Buying for the product, from need to payment", stage 7, Report of the spend against the team's budget. By its graph description this capability does not track a Product Team's spend: see Open questions, 1.
- `pt:journey/budget-tracking-and-variance`, stage 1. The same question.
- `mgmt:journey/mgmt-operating-budget-cycle`, stage 5, Tracking of spend and adjustment of plans.
- `mgmt:journey/mgmt-team-spending`, stage 4, Reporting of the spend against the budget.
- `mgmt:journey/mgmt-corporate-capital-spending`, stage 7, Tracking of spend against the plan.
- `mgmt:journey/team-spend-and-results-reporting`, stage 4, Use by each team in its own budget tracking.

Only the first has been taken through this run. All are candidates.

## Specification

[`../specifications/budget-spend-tracking.feature`](../specifications/budget-spend-tracking.feature)

## Contract

[`../contracts/budget-spend-tracking.md`](../contracts/budget-spend-tracking.md) (draft)

## Personal data

Open, flagged until decided: whether the reported spend shows which person claimed an expense or used a company card (Team spend reporting contract, open question 5). If it does, that is personal data of members, held in Payables and seen here. Nothing about a person is stored in this repository.

## Open questions

1. **Product Team journeys use this capability.** `pt:journey/product-purchase-to-payment` (stage 7, with the Payables specialist as the Management role) and `pt:journey/budget-tracking-and-variance` (stage 1) use it for a Product Team's spend. The capability follows the Management Team's own budget; the report of every team's spend is Team spend reporting (`mgmt:capability/team-spend-reporting`), in Payables. Whether those stages should use Team spend reporting instead is for the steward. Needs agreement from `pt-finance` and `mgmt-finance-investor-relations`.
2. **No context-map row** carries the Management Team's own spend report from Payables, or its actuals from Accounting & financial reporting, to this subdomain (spend reporting policy, open questions; Team spend reporting contract, open question 6). Both cross a domain boundary inside the team. No cross-domain contract was written.
3. **Drift.** No source says how far spending must depart from the budget to count as drift, who is told, or when.
4. **Adjusting plans.** The description gives the capability "adjusting plans"; the mode reason says "adjusting plans falls to work planning" (Team work planning, in Project management, same domain). Which holds is not settled; this entry takes the mode reason's reading, that the drift is made known and plans are adjusted in work planning.
5. **Capital spending.** `mgmt:journey/mgmt-corporate-capital-spending`, stage 7, tracks spend "against the plan" here; the description speaks of the operating budget only.
6. **Supplier spend.** Whether supplier spend is part of what is reported back is open in the spend reporting policy; the tracking can compare only what reaches it.
7. **How often, and for which period,** the spend is tracked follows the reporting, which has no schedule (spend reporting policy, open questions).
8. **Role question, parked:** who holds the budget steward role (Management domain map, open question 7).
