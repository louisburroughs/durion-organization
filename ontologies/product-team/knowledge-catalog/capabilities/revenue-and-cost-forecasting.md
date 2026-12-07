---
id: pt:catalog/capability/revenue-and-cost-forecasting
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/revenue-and-cost-forecasting]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/financial-advice-is-advisory
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 7)
---

# Revenue and cost forecasting

Projecting the product's revenue and costs, including the cost of running it in production, for the coming periods from prices, subscriptions and planned spend. In the journey "Advising a team on its budget" it supplies the forecast that is assembled with the product's results and recorded spend before Business Support reviews the team's draft budget.

This is a candidate capability (`props.status: candidate` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **Team budget & P&L**, in the Product Team's **Finance** domain (`pt:subdomain/team-budget-pl`). The domain map gives the subdomain "the team's operating budget and its product P&L, with Business Support's advice. The Management Team keeps the books."

The graph relates the capability to four other subdomains:

- **Pricing & subscriptions** (Product Team, Go-to-Market): source of prices, plans and subscription expectations. The context map carries this as the row "Pricing & subscriptions | Team budget & P&L | revenue expectations".
- **Business analytics** (Product Team, Go-to-Market): source of usage and customer analysis. No context-map row carries it (open question 6).
- **DevOps** (Product Team, Product Development): source of production and infrastructure cost forecasts. No context-map row carries it (open question 6).
- **Pricing, budgeting & expense advisory** (Business Support Team): advice on the forecast, over the context-map row "Team budget & P&L | pricing, expense, budget and funding advice | Two-way".

## Roles

All roles are candidates from the graph. None is agreed.

- **Accountable:** Team finance steward (`pt:role/team-finance-steward`).
- **Contributing:**
  - Pricing steward (`pt:role/pricing-steward`): prices, plans and subscription expectations for the forecast.
  - Team purchasing coordinator (`pt:role/team-purchasing-coordinator`): expected cost of outside goods and services.
- **In "Advising a team on its budget", stage 2:** Team finance steward, beside the Product economics analyst (Business Support Team, `bss:role/product-economics-analyst`), who assembles the product's results.

## How it is done

Candidate, from the graph:

- **Mode:** AI-led and human-approved, with deterministic as the secondary mode.
- **Provider:** in-house.
- **Reason given in the graph:** "Projections compute from prices, subscriptions and planned spend, but the assumptions behind them need a role holder's judgement and approval."

## Starts when

Drawn from the triggers of the journeys that use the capability (candidates):

- Budget planning begins, or prices, plans, usage or infrastructure costs change materially (`pt:journey/revenue-and-cost-forecast`).
- A team starts drafting or revising its operating budget and asks Business Support for budget advice (`bss:journey/budget-planning-advice`, stages 1 and 2).
- A need arises that the agreed budget does not cover, and its cost is to be stated (`pt:journey/budget-revision`, stage 1).

## Ends when

- A forecast of the product's revenue and costs for the coming periods, with the assumptions it rests on, has been approved by the accountable role and is available in Team budget & P&L (graph mode reason; outcome of `pt:journey/revenue-and-cost-forecast`).
- In "Advising a team on its budget": the forecast is at hand, with the product's results and the recorded spend, for the review of the draft budget at stage 3.

The journey "Forecasting the product's revenue and costs" names its outcome "an agreed forecast" and ends with "Sharing of the forecast with the team", which uses Consensus decision-making. Whether a forecast stands on the accountable role's approval alone, or only once the team has agreed it by consensus, is not recorded (open question 1).

## Exceptions

- **The draft is not approved.** A drafted forecast whose assumptions the accountable role does not approve is not the forecast; the draft does not stand (graph mode reason; candidate).
- **An input is missing.** Without revenue expectations or planned spend there is nothing to project from (graph description).
- **The inputs change materially.** A change in prices, plans, usage or infrastructure costs is a trigger for a new forecast (journey trigger). What happens to the earlier approved forecast is not recorded (open question 4).
- **Business Support's advice differs from the forecast.** The advice is advice: Business Support advises and the team decides ([`financial-advice-is-advisory`](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md)).

## Rules it depends on

- [Financial advice is advisory](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md) (`bss`, policy): advice on the forecast never becomes an approval or a refusal.
- [Consensus, never voting](../invariants/consensus-not-voting.md) (`pt`, invariant): a forecast is not the operating budget; the budget is agreed only by the team's consensus (see [`operating-budget-planning`](operating-budget-planning.md)).

Recorded statements this capability rests on, for which no catalog rule entry exists and which this entry does not turn into rules:

- "The Management Team keeps the books" (Product Team domain map, Finance, Team budget & P&L). A forecast is a projection, not the books; the Management glossary sets "Actuals" against "a plan or a forecast".
- "Prices drive revenue expectations" (Product Team context map, row Pricing & subscriptions to Team budget & P&L). Prices are set in Pricing & subscriptions, not here.

No rule is recorded for what a forecast must contain, the periods it covers, or how often it is made (open questions 2 and 3).

## Used by

Product Team journeys:

| Journey | Stage |
| --- | --- |
| `pt:journey/revenue-and-cost-forecast`, Forecasting the product's revenue and costs | 3, Preparation of the forecast |
| `pt:journey/operating-budget-setting`, Setting the team's operating budget | 1, Gathering of revenue expectations and planned spend |
| `pt:journey/budget-revision`, Revising the budget for an unplanned need | 1, Statement of the unplanned need and its cost |
| `pt:journey/revenue-expectation`, Forecasting revenue expectations | 3, Handover to the budget and forecast |
| `pt:journey/capacity-and-cost-cycle`, Planning production capacity and its cost | 3, Input to the budget and forecast |
| `pt:journey/succession-decision` | 2, Preparation of the succession case and options |

Other teams' journeys (from their graphs):

| Journey | Stage |
| --- | --- |
| `bss:journey/budget-planning-advice`, Advising a team on its budget | 2, Assembly of results, forecasts and recorded spend |
| `mgmt:journey/portfolio-capital-allocation`, Allocating capital and funding envelopes across the product portfolio | 3, Intake of team budget proposals and funding options |

## Specification

[`../specifications/revenue-and-cost-forecasting.feature`](../specifications/revenue-and-cost-forecasting.feature)

## Contract

[`../contracts/revenue-and-cost-forecasting.md`](../contracts/revenue-and-cost-forecasting.md) (draft)

## Open questions

1. **Approval by the role, or agreement by the team.** The graph's mode reason gives approval of the assumptions to a role holder; the journey "Forecasting the product's revenue and costs" has "an agreed forecast" as its outcome and a last stage that uses Consensus decision-making. Whether a forecast may be used (for the budget, for advice, for the Management Team) on the role's approval alone is not recorded. For the steward.
2. **The periods a forecast covers** ("the coming periods") and how they relate to the budget period are not recorded; the budget period itself is not recorded (`operating-budget-planning`, open question 7).
3. **What a forecast must contain.** Whether it includes people costs (the cost of members and planned hires enters the budget at stage 2 of "Setting the team's operating budget", not through this capability), Business Support usage, service credits and refunds, or profit participation is not recorded. If people costs are included, whether a forecast can show any member's own pay, which would be personal data, is not recorded.
4. **What happens to an approved forecast when a new one is approved**, and whether earlier forecasts are kept, is not recorded. The retention schedule reaches "the records each team keeps itself" (Product Team domain map, Decisions from review); no period is set for a forecast.
5. **Whether advice on the forecast is required or optional.** Nothing requires a team to ask (Business Support's entry `budget-planning-advice`, open question 2).
6. **No context-map row carries** the usage and customer analysis from Business analytics, or the production and infrastructure cost forecasts from DevOps, into Team budget & P&L, though the graph and three journeys show both. Nor does a row carry the forecast to Product succession & continuity (`pt:journey/succession-decision`), back to Pricing & subscriptions (the journey "leads to" price setting), or to the Management Team for capital allocation (`mgmt:journey/portfolio-capital-allocation`, stage 3). No link is invented here.
7. **How the forecast reaches Business Support for the budget advice.** The context-map row for advice is two-way, but the cross-domain contract `bss:catalog/contract/pricing-budgeting-expense-advisory-to-team-budget-pl-advice` names only the request and the draft operating budget as what the team hands over, and Business Support's contract for the advice names no forecast as a precondition. Needs agreement from `bss-financial-advisory`.
8. **A product with no revenue yet.** Funding for products that are not yet profitable is open (domain map, open question 4); what a forecast for a newly authorized product rests on is not recorded.
9. **The role "Team finance steward" is a candidate.** Who holds it is a role question, parked in the Management domain map's open questions.
