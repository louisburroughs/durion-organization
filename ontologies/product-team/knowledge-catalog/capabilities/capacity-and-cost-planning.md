---
id: pt:catalog/capability/capacity-and-cost-planning
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/capacity-and-cost-planning]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/revenue-and-cost-forecasting
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 7)
---

# Capacity and cost planning

Forecasting production load, planning the infrastructure capacity to meet it and tracking what that capacity costs. In the journey "Setting the team's operating budget" it supplies the forecast cost of running the product in production, which enters the planned spend gathered at stage 1.

This is a candidate capability (`props.status: candidate`, `basis: proposal` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **DevOps**, in the Product Team's **Product Development** domain (`pt:subdomain/devops`). The domain map gives the subdomain "Deploying and running the product in production, including its pipelines and embedded billing integration", and says of the domain: "The team builds, deploys and runs its product; the Technical Team supplies practices and tooling but runs nothing."

The graph relates the capability to three other subdomains:

- **SRE** (Product Team, Product Development): source of load and reliability measurements. Same domain, which shares a model ("Release, environment, incident"; context map, section 2). The context map's row between the two runs the other way ("DevOps | SRE | operational signals").
- **Business analytics** (Product Team, Go-to-Market): source of usage trends. No context-map row carries usage trends to DevOps (open question 5).
- **Team budget & P&L** (Product Team, Finance): destination of infrastructure cost forecasts for the budget. No context-map row carries them (open question 5; the same gap is recorded in `pt:catalog/capability/revenue-and-cost-forecasting`, open question 6).

The capacity planned here is bought from **Cloud & technology providers**, an external party the context map connects to DevOps ("hosting, services", two-way). Buying it is not part of this capability: in "Planning production capacity and its cost" the purchase is stage 4 (`pt:capability/product-purchasing`) and the adjustment of production capacity is stage 5 (`pt:capability/production-infrastructure-operation`).

## Roles

All roles are candidates from the graph. None is agreed.

- **Accountable:** Delivery engineer (`pt:role/delivery-engineer`).
- **Contributing:** Site reliability engineer (`pt:role/site-reliability-engineer`): load and reliability measurements for the forecast.
- **Named on the journey stages that use it, without a graph edge to the capability:** Business analyst (`pt:role/business-analyst`; usage trends, "Planning production capacity and its cost", stage 1) and Team finance steward (`pt:role/team-finance-steward`; "Input to the budget and forecast", stage 3).

Stage 1 of "Setting the team's operating budget" names the Site reliability engineer and not the Delivery engineer (open question 7).

## How it is done

Candidate, from the graph:

- **Mode:** AI-led and human-approved, with deterministic as the secondary mode.
- **Provider:** in-house.
- **Reason given in the graph:** "Autoscaling and cost tracking are rule-based and AI forecasts load; a role approves plans that commit the team's budget."

## Starts when

Drawn from the triggers of the journeys that use the capability (candidates):

- The team prepares its budget, or usage trends change (`pt:journey/capacity-and-cost-cycle`).
- A new budget period approaches, or the current budget no longer fits the product's plans (`pt:journey/operating-budget-setting`, stage 1).
- Budget planning begins, or prices, plans, usage or infrastructure costs change materially (`pt:journey/revenue-and-cost-forecast`, stage 2).
- A Product Team plans growth, a launch or a cost review (`tech:journey/capacity-planning-practice-adoption`, stage 2).

## Ends when

- A capacity plan for the expected production load, with the load forecast it rests on and the forecast of what the capacity costs, has been approved by the accountable role and is available in DevOps (graph description and mode reason).
- In "Setting the team's operating budget": the production and infrastructure cost forecast is at hand for the planned spend and the forecast of revenue and costs (`pt:catalog/contract/revenue-and-cost-forecasting`, precondition 2).

The outcome of "Planning production capacity and its cost" is "Capacity is planned for expected load and its cost is in the team's budget and forecast". Putting the cost into the budget is Operating budget planning's work, and the budget is agreed only by the team's consensus; this capability ends with the approved plan and its cost forecast.

## Exceptions

- **The draft is not approved.** A drafted capacity plan the accountable role does not approve is not the plan, and its cost forecast is not given to the budget; the draft does not stand (graph mode reason; candidate).
- **Measurements are missing.** Without load and reliability measurements there is nothing to forecast load from (graph edge to SRE).
- **The plan would cost more than the agreed budget allows.** The graph has a role approve "plans that commit the team's budget"; the budget itself is agreed only by consensus. Settled (Finance 7): the plan stands on the accountable role's approval, and nothing in it commits spend until the agreed budget holds it; the capacity cost reaches the draft budget only through Revenue and cost forecasting (Finance 6). Business Support's journey "Finding a viable path when a plan does not fit the budget" uses this capability at its stage 1.
- **Usage trends change.** A change in usage trends is a trigger for a new plan (journey trigger). What happens to the earlier approved plan is not recorded (open question 4).

## Rules it depends on

- [Consensus, never voting](../invariants/consensus-not-voting.md) (`pt`, invariant): a capacity plan and its cost forecast are not the operating budget; the budget is agreed only by the team's consensus (see [`operating-budget-planning`](operating-budget-planning.md)).

Recorded statements this capability rests on, for which no catalog rule entry exists and which this entry does not turn into rules:

- "Purchases stay within the team budget" (Product Team context map, row Team budget & P&L to Purchasing & outside services, "spend within budget"). Capacity is bought through Product purchasing, not here.
- "The Technical Team runs nothing for the team. It provides practices, tooling, reusable assets and people" (Product Team context map, section 4). Practice for capacity planning is offered, not imposed (`tech:journey/capacity-planning-practice-adoption`).
- "The Management Team keeps the books" (Product Team domain map, Team budget & P&L). A cost forecast is a projection, not the books.

No rule is recorded for what a capacity plan must contain, the periods it covers, or how much spare capacity it holds (open question 2). The tracked cost is read from the providers' own figures and reconciled with the budget in Team budget & P&L (open question 3, settled).

## Used by

Product Team journeys:

| Journey | Stage |
| --- | --- |
| `pt:journey/operating-budget-setting`, Setting the team's operating budget | 1, Gathering of revenue expectations and planned spend |
| `pt:journey/capacity-and-cost-cycle`, Planning production capacity and its cost | 2, Forecast of capacity and its cost |
| `pt:journey/revenue-and-cost-forecast`, Forecasting the product's revenue and costs | 2, Collection of production and infrastructure cost forecasts |

Other teams' journeys (from their graphs; not examined for this draft):

| Journey | Stage |
| --- | --- |
| `bss:journey/plan-does-not-fit`, Finding a viable path when a plan does not fit the budget | 1, Statement of the plan and the shortfall |
| `tech:journey/capacity-planning-practice-adoption`, Adopting capacity planning practice | 2, Forecasting and capacity planning by the team |

## Specification

[`../specifications/capacity-and-cost-planning.feature`](../specifications/capacity-and-cost-planning.feature)

## Contract

[`../contracts/capacity-and-cost-planning.md`](../contracts/capacity-and-cost-planning.md) (draft)

## Open questions

1. **What the role's approval commits.** The graph's mode reason has "a role" approve "plans that commit the team's budget". The operating budget is agreed only by the team's consensus, and purchases stay within it. Settled (Finance 7): a capacity plan stands on the Delivery engineer's approval alone; only the budget and any change to it are agreed by consensus, and nothing commits spend until the agreed budget holds it.
2. **What a capacity plan must contain and the periods it covers.** Neither is recorded, nor how the periods relate to the budget period (itself not recorded; `operating-budget-planning`, open question 7).
3. **Where the tracked cost comes from.** The graph says the capability tracks "what that capacity costs" and that cost tracking is rule-based. Whether the tracked cost is read from the provider's own figures, or from the spend the Management Team reports back against the team's budget (context-map row "Expense and company-card spend reported against the team's budget", into Team budget & P&L), was not recorded; nor was where tracked cost is compared with the budget (Budget tracking and variance sits in Team budget & P&L). Settled (third open register, pt3-047, 10 December 2026, consented by `pt-finance`): DevOps reads the providers' own figures; reconciling them with the budget is Team budget & P&L's work. `pt.undecided.capacity-cost-tracking-source-undefined` is retired.
4. **What happens to an approved plan when a new one is approved**, and how long plans are kept. The retention schedule reaches "the records each team keeps itself" (domain map, Decisions from review); no period is set.
5. **No context-map row carries** usage trends from Business analytics to DevOps, or the production and infrastructure cost forecast from DevOps to Team budget & P&L, though the graph and three journeys show both. Both cross a domain boundary inside the team. No link is invented here. Needs agreement from `pt-go-to-market` and `pt-finance`.
6. **Autoscaling.** The mode reason names autoscaling as rule-based. Whether automatic adjustment of capacity belongs to this capability or to Production infrastructure operation (stage 5 of "Planning production capacity and its cost") is not recorded; this entry treats adjustment as outside it.
7. **Roles on the journey stage.** Stage 1 of "Setting the team's operating budget" names the Site reliability engineer, not the accountable Delivery engineer. The roles are candidates; who holds them is a role question, parked in the Management domain map's open questions.
8. **Two meanings of "capacity".** Here it is the product's production infrastructure capacity. Stage 2 of the same journey uses Commitment and capacity matching (members' capacity, Project management), and the context map's Management row for Product roadmap & improvement carries "funding, capacity". No glossary separates them yet.
