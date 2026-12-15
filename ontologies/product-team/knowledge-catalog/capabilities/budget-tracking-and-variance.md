---
id: pt:catalog/capability/budget-tracking-and-variance
status: accepted
steward: pt:role/team-finance-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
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
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 9)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 10)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 6)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-055)
---

# Budget tracking and variance

Comparing actual spend and revenue with the budget, including the expense and company-card spend reported back from Payables and the cost of service credits and refunds, and flagging variances for the team to decide on. Revenue and cost actuals come back from the Management Team's books, and the remaining budget is worked out from the latest actuals (steward survey, Finance 8). In the journey "Revising the budget for an unplanned need" it shows, at stage 1, whether the agreed budget covers a need that has arisen and its cost.

## Where it sits

Subdomain **Team budget & P&L**, in the Product Team's **Finance** domain (`pt:subdomain/team-budget-pl`). The domain map: "The team's operating budget and its product P&L, with Business Support's advice. The Management Team keeps the books."

The graph relates the capability to six other subdomains:

- **Purchasing & outside services** (Product Team, same domain): destination of the spend-within-budget constraint; source of purchase reports (context-map row "Team budget & P&L | Purchasing & outside services | spend within budget").
- **Service usage & demand reporting** (Business Support Team): source of usage reports on Business Support services (row "Team budget & P&L | usage reports | Into the Product Team"; cross-domain contract `bss:catalog/contract/service-usage-demand-reporting-to-team-budget-pl-usage-reports`).
- **Payables** (Management Team): reports of expense, company-card and supplier spend back against the team's budget (row "Expense, company-card and supplier spend reported against the team's budget"; cross-domain contract `mgmt:catalog/contract/payables-to-team-budget-pl-spend-against-budget`).
- **Revenue collection & billing operations** (Management Team): issue of the service credits and refunds whose cost the team tracks. Once issued, their cost reaches the team from the books, as a cost that reduces net subscription profit (Finance 10).
- **Customer success & accounts** (Product Team, Customer Experience): decisions on the service credits and refunds whose cost the team tracks. The decision itself does not carry the cost here; the issued cost comes from the books (Finance 10).
- **Accounting & financial reporting** (Management Team): the books, which receive the team's agreed budget and send back revenue and cost actuals (Finance 8). Context-map rows "The team's agreed budget, registered" (out) and "Actuals from the books, including issued credits and refunds as costs" (in).

## Roles

Candidates from the graph. None is agreed.

- **Accountable:** Team finance steward (`pt:role/team-finance-steward`).
- **Contributing:**
  - Team purchasing coordinator (`pt:role/team-purchasing-coordinator`): reports of purchase spend against the budget.
  - Membership coordinator (`pt:role/membership-coordinator`): checking of planned hires against the remaining budget.
- **In "Revising the budget for an unplanned need", stage 1:** Team finance steward and Team purchasing coordinator.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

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
- For an unplanned need: the need and its cost are stated, and the team knows whether what remains of the agreed budget, worked out from the latest actuals, covers it (`pt:journey/budget-revision`, stage 1; Finance 8). A shortfall is made known to the team (Finance 9).
- When the team defers or refuses a need, the deferral or refusal is recorded here (Finance 9).

The capability does not decide. What the team does about a variance or an uncovered need is its own decision: a revised draft budget goes to the team's consensus, and extra funding is a separate funding request to Product portfolio management (Management Team), which decides with Capital planning (Finance 9). This capability sends that request for a running team's shortfall (decided 9 December 2026, pt-055; no new capability, and the request is no longer carried "for now"). Operating budget planning sends it for a new product's first budget.

## Exceptions

- **No agreed budget.** There is nothing to compare with (see [`operating-budget-planning`](operating-budget-planning.md)).
- **A report has not arrived.** The spend report or the usage report has not been issued for the period; the comparison cannot show what the reports do not hold.
- **The spend report is not an approval.** It is a service, not a gate ([`spend-reported-back-to-each-team`](../../../management/knowledge-catalog/policies/spend-reported-back-to-each-team.md), point 4).
- **Usage is not a charge.** A usage report shows the team's use of Business Support's services; no charge is worked out from it ([`usage-is-not-a-basis-for-charging`](../../../business-support/knowledge-catalog/policies/usage-is-not-a-basis-for-charging.md)). What a usage report adds to a comparison of spend with budget is therefore open (question 4).
- **Advice on a variance.** Business Support's expense advice is advice; the team decides ([`financial-advice-is-advisory`](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md)). Business Support's credit and refund advice is not part of tracking (Finance 10).
- **A credit or refund decided but not yet issued.** Its cost is not in the comparison until it is issued and reaches the team from the books (Finance 10).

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
3. Settled (Finance 8 and 10): revenue and cost actuals, including the cost of issued credits and refunds, come back from the books in Accounting & financial reporting. The context-map row "Actuals from the books, including issued credits and refunds as costs" carries them; no cross-domain contract is written yet.
4. **What the usage report adds**, given that usage is never a basis for charging a team.
5. Settled in part (Finance 8): the agreed budget goes to Accounting & financial reporting, and the team works out its remaining budget from the latest actuals. Settled (conflict 6): the team registers its agreed budget once, in Accounting & financial reporting; Payables reads it there and compares all spend, supplier spend included, against it, and does not hold the budget.
6. **Whether people costs are in the comparison.** Supplier spend is (context-map row "Expense, company-card and supplier spend reported against the team's budget"). Payroll cost against the budget is not carried by any row.
7. **Personal data.** If the spend report shows which person claimed or spent, the comparison holds personal data (open in the spend report's contract, question 4).
8. **Whether unspent profit-share funds carry over** (journey gap), and whether those funds are tracked inside the operating budget or beside it.
9. **Who states an unplanned need**: any member, or the Team finance steward only.
