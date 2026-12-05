---
id: pt:catalog/capability/budget-tracking-and-variance
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/budget-tracking-and-variance]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/invariant/consensus-not-voting
  - mgmt:catalog/policy/spend-reported-back-to-each-team
  - mgmt:catalog/contract/payables-to-team-budget-pl-spend-against-budget
  - bss:catalog/contract/service-usage-demand-reporting-to-team-budget-pl-usage-reports
  - bss:catalog/policy/usage-is-not-a-basis-for-charging
  - bss:catalog/policy/financial-advice-is-advisory
---

# Budget tracking and variance

Comparing actual spend and revenue with the budget, including the expense and company-card spend reported back from Payables and the cost of service credits and refunds, and flagging variances for the team to decide on. In the journey "Revising the budget for an unplanned need" it shows, at stage 1, whether the agreed budget covers a need that has arisen and its cost.

This is a candidate capability (`props.status: candidate`, `basis: proposal` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **Team budget & P&L**, in the Product Team's **Finance** domain (`pt:subdomain/team-budget-pl`). The domain map: "The team's operating budget and its product P&L, with Business Support's advice. The Management Team keeps the books."

The graph relates the capability to five other subdomains:

- **Purchasing & outside services** (Product Team, same domain): destination of the spend-within-budget constraint; source of purchase reports (context-map row "Team budget & P&L | Purchasing & outside services | spend within budget").
- **Service usage & demand reporting** (Business Support Team): source of usage reports on Business Support services (row "Team budget & P&L | usage reports | Into the Product Team"; cross-domain contract `bss:catalog/contract/service-usage-demand-reporting-to-team-budget-pl-usage-reports`).
- **Payables** (Management Team): reports of expense and company-card spend back against the team's budget (row "Expense and company-card spend reported against the team's budget"; cross-domain contract `mgmt:catalog/contract/payables-to-team-budget-pl-spend-against-budget`).
- **Revenue collection & billing operations** (Management Team): issue of the service credits and refunds whose cost the team tracks. No context-map row carries their cost into Team budget & P&L (open question 3).
- **Customer success & accounts** (Product Team, Customer Experience): decisions on the service credits and refunds whose cost the team tracks. No context-map row carries them into Team budget & P&L (open question 3).

## Roles

Candidates from the graph. None is agreed.

- **Accountable:** Team finance steward (`pt:role/team-finance-steward`).
- **Contributing:**
  - Team purchasing coordinator (`pt:role/team-purchasing-coordinator`): reports of purchase spend against the budget.
  - Membership coordinator (`pt:role/membership-coordinator`): checking of planned hires against the remaining budget.
- **In "Revising the budget for an unplanned need", stage 1:** Team finance steward and Team purchasing coordinator.

## How it is done

Candidate, from the graph:

- **Mode:** deterministic, with AI-autonomous as the secondary mode.
- **Provider:** in-house.
- **Reason given in the graph:** "Comparing actuals with budget is arithmetic against thresholds; AI adds the explanation of flagged variances for the team."

No threshold is recorded (open question 1).

## Starts when

From the triggers of the journeys that use it (candidates):

- Spend and revenue reports arrive for the current budget period (Product Team journey map, "Tracking spend against the budget and acting on variances").
- A member or domain identifies a need the agreed budget does not cover, or a variance requires a change (`pt:journey/budget-revision`, trigger and stage 1).
- A purchase, a planned hire, a vendor renewal, a service credit or refund, or a committed profit-share fund is to be set against the budget (journeys listed under "Used by").

## Ends when

- The comparison of actuals with the budget for the period is available in Team budget & P&L and the variances are known to the team (outcome of the tracking journey: "Variances are known").
- For an unplanned need: the need and its cost are stated, and the team knows whether what remains of the agreed budget covers it (`pt:journey/budget-revision`, stage 1).

The capability ends there. What the team does about a variance or an uncovered need is its own decision, by consensus, in the stages that follow.

## Exceptions

- **No agreed budget.** There is nothing to compare with (see [`operating-budget-planning`](operating-budget-planning.md)).
- **A report has not arrived.** The spend report or the usage report has not been issued for the period; the comparison cannot show what the reports do not hold.
- **The spend report is not an approval.** It is a service, not a gate ([`spend-reported-back-to-each-team`](../../../management/knowledge-catalog/policies/spend-reported-back-to-each-team.md), point 4).
- **Usage is not a charge.** A usage report shows the team's use of Business Support's services; no charge is worked out from it ([`usage-is-not-a-basis-for-charging`](../../../business-support/knowledge-catalog/policies/usage-is-not-a-basis-for-charging.md)). What a usage report adds to a comparison of spend with budget is therefore open (question 4).
- **Advice on a variance.** Business Support's expense advice is advice; the team decides ([`financial-advice-is-advisory`](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md)).

## Rules it depends on

- [Consensus, never voting](../invariants/consensus-not-voting.md) (`pt`, invariant): a comparison changes no budget; a change to the budget is agreed only by the team's consensus.
- [Spend is reported back to each team against its budget](../../../management/knowledge-catalog/policies/spend-reported-back-to-each-team.md) (`mgmt`, policy).
- [Usage is for planning capacity, never a basis for charging a team](../../../business-support/knowledge-catalog/policies/usage-is-not-a-basis-for-charging.md) (`bss`, policy).
- [Financial advice is advisory](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md) (`bss`, policy).

Recorded statements with no catalog rule entry, not turned into rules here:

- "The Management Team keeps the books" (domain map, Team budget & P&L). The comparison reads actuals; it is not the books.
- "Purchases stay within the team budget" (context map, row Team budget & P&L to Purchasing & outside services).
- Service credits and refunds are decided in Customer success & accounts within the team pricing limit and issued through central billing (domain map, Decisions from review).

## Used by

Product Team journeys (journey map):

| Journey | Stage |
| --- | --- |
| Tracking spend against the budget and acting on variances | 3, Comparison of actuals with budget |
| `pt:journey/budget-revision`, Revising the budget for an unplanned need | 1, Statement of the unplanned need and its cost |
| Identifying and reporting the product's financial risks | 1 |
| Committing profit-share funds to marketing and R&D | 3, Inclusion of the funds in budget tracking |
| Buying for the product, from need to payment | 1 and 7 |
| Reviewing and renewing a team vendor | 2 |
| The Customer Experience journey on a service credit or refund | 7, Tracking of the cost against the budget |
| The Management-domain journey on planning the team's work | 5, Reporting of trade-offs and decision by consensus |

Other teams' journeys:

| Journey | Stage |
| --- | --- |
| Management Team, reporting spend and results to each team against its budget | 4, Use by each team in its own budget tracking |
| Business Support Team, variance and shortfall advice | 1 and 5 |

## Specification

[`../specifications/budget-tracking-and-variance.feature`](../specifications/budget-tracking-and-variance.feature)

## Contract

[`../contracts/budget-tracking-and-variance.md`](../contracts/budget-tracking-and-variance.md) (draft)

## Open questions

1. **What counts as a variance worth the team's decision.** The graph speaks of "thresholds"; none is set, and the tracking journey records the gap ("no thresholds are set (and none are proposed here)"). Nor does any rule say when a variance becomes a matter for the Management Team (gap in Business Support's variance journey).
2. **The budget period and the reporting period** are not recorded (the same gap as in `operating-budget-planning` and in the spend report's contract).
3. **Where revenue actuals and the cost of service credits and refunds come from.** No context-map row carries revenue actuals, commercial results, or the cost of credits and refunds into Team budget & P&L. Needs agreement from `pt-go-to-market`, `pt-customer-experience` and `mgmt-finance-investor-relations`.
4. **What the usage report adds**, given that usage is never a basis for charging a team.
5. **How the team's agreed budget reaches Payables** so that spend is set against it (open in the spend report's cross-domain contract, question 1). Until then, whether the comparison is made by Payables, by the team, or by both is not settled.
6. **Whether supplier spend and people costs are in the comparison.** The context-map row names "expense and company-card spend"; the graph adds purchase reports. Payroll cost against the budget is not carried by any row.
7. **Personal data.** If the spend report shows which person claimed or spent, the comparison holds personal data (open in the spend report's contract, question 4).
8. **Whether unspent profit-share funds carry over** (journey gap), and whether those funds are tracked inside the operating budget or beside it.
9. **Who states an unplanned need**: any member, or the Team finance steward only.
