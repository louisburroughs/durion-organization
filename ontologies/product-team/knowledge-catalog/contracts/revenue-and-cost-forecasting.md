---
id: pt:catalog/contract/revenue-and-cost-forecasting
status: accepted
steward: pt:role/team-finance-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/revenue-and-cost-forecasting
graph_nodes: [pt:capability/revenue-and-cost-forecasting]
sources:
  - pt:catalog/capability/revenue-and-cost-forecasting
  - pt:catalog/specification/revenue-and-cost-forecasting
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/financial-advice-is-advisory
  - bss:catalog/contract/pricing-budgeting-expense-advisory-to-team-budget-pl-advice
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 7)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 5)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 7)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement other 18)
---

# Revenue and cost forecasting: capability contract

Promises a Product Team, and whoever reviews its draft budget with it, that a forecast of the product's revenue and costs is a projection from revenue expectations and planned spend whose assumptions the accountable role has approved, and that a forecast decides nothing by itself. Written for `bss:journey/budget-planning-advice`, stage 2 ("Assembly of results, forecasts and recorded spend"); the capability's other seven journeys were read for inputs and triggers only. The capability sits in **Team budget & P&L** (`pt:subdomain/team-budget-pl`). It is a draft of a candidate capability; all roles named are candidates, and the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Revenue expectations | What the product is expected to earn, from prices, plans and subscriptions | Pricing & subscriptions; Pricing steward (context-map row "revenue expectations"; `pt:capability/revenue-expectation-forecasting`). The single revenue expectation is the only commercial input; agreed sales targets never come here directly (Marketing & Analytics Enablement other 18) | no | always (spec scenario 1) |
| Planned spend | What the team plans to spend, with the expected cost of outside goods and services | Team budget & P&L; Team purchasing coordinator (Purchasing & outside services, same domain) | no | always (spec scenario 1) |
| Production and infrastructure cost forecast | The forecast cost of running the product in production | DevOps (graph edge; `pt:capability/capacity-and-cost-planning`). Open: no context-map row carries it | no | always: the forecast includes the cost of running the product in production (graph description) |
| Usage and customer analysis | How customers use the product and how the customer base is changing | Business analytics (graph edge). Open: no context-map row carries it | *Proposed:* no: the graph describes analysis of segments and patterns. Whether it can identify a customer or a person is not recorded | *Proposed:* Open |
| The agreed roadmap as it stands | The roadmap the team has agreed, as input to the forecast (Finance 6) | Product roadmap & improvement (`pt:capability/roadmap-prioritization`). Open: no context-map row carries it | no | always (Finance 6) |
| The people the work needs | The people the planned work needs, for the forecast's people costs (Finance 6) | Membership & hiring; Membership coordinator. Open: no context-map row carries it, and whether it shows a member's own pay is not recorded | *Proposed:* Open (question 3) | always (Finance 6) |
| The approval of the forecast | That the accountable role approves or declines the drafted forecast and its assumptions | Team finance steward | no | always, before a draft is the forecast |
| Advice on the forecast | Business Support's advice, defined by `bss:catalog/contract/budget-planning-advice` | Pricing, budgeting & expense advisory (Business Support Team) | no | when the team asks for it (entry, open question 5) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The forecast | The product's projected revenue and costs for the coming periods, including the cost of running it in production, with the assumptions it rests on | Team budget & P&L (for Operating budget planning, whose only input to the draft it is (Finance 6), and Budget tracking and variance, same subdomain); the Team finance steward | no. Whether a forecast includes people costs in a form that shows a member's own pay is not recorded (open question 3) |
| The forecast, for the review of the draft budget | The same fact, which the team assembles with its product results and recorded spend and shares with its request for budget or expense advice (Financial Advisory 7). Used when it exists; advice without it is partial advice naming it as missing (Financial Advisory 5) | Pricing, budgeting & expense advisory (Business Support Team), over the row "expense, budget and funding advice" (narrowed under Q-089, 10 December 2026). Business Support reads nothing directly | no |

The journeys also show the forecast used in Product succession & continuity, in Pricing & subscriptions and by the Management Team for capital allocation. No context-map row carries it to any of them, so none is an output here (open question 4).

## Preconditions

1. Revenue expectations are available from Pricing & subscriptions (spec scenario "A forecast is prepared from revenue expectations and planned spend and approved"; made true by `pt:capability/revenue-expectation-forecasting`; context-map row "revenue expectations").
2. The planned spend, with the forecast of production and infrastructure costs, has been supplied (same scenario; graph description; the cost forecast is made true by `pt:capability/capacity-and-cost-planning`).
3. Before a draft is the forecast: the Team finance steward has approved it and its assumptions (scenario "A drafted forecast is not the forecast until the Team finance steward has approved it"; rests on the candidate mode and its reason in the graph, and on Finance 7). No consensus decision of the team is needed.
4. The agreed roadmap as it stands and the people the work needs have been supplied (scenario "A forecast is prepared from revenue expectations and planned spend and approved"; Finance 6).

## Guarantees

1. An approved forecast projects the product's revenue and costs for the coming periods, includes the cost of running the product in production, and states the assumptions it rests on (scenario "A forecast is prepared from revenue expectations and planned spend and approved"; graph description).
2. A draft is never given as the forecast before the Team finance steward has approved it, and a declined draft does not stand; an earlier approved forecast is unchanged by a declined draft (scenarios "A drafted forecast is not the forecast until the Team finance steward has approved it" and "A draft the Team finance steward declines does not stand").
3. A forecast decides nothing: it does not change the team's operating budget, which only the team's consensus agrees; it changes no price or plan; and it is not a record in the books the Management Team keeps (scenario "An approved forecast changes neither the budget nor the prices"; `pt:catalog/invariant/consensus-not-voting`; Product Team domain map, Team budget & P&L and Pricing & subscriptions).
4. Advice on the forecast never approves or refuses it; the forecast changes only when a new draft is approved by the Team finance steward (scenario "Advice on the forecast leaves the forecast with the team"; `bss:catalog/policy/financial-advice-is-advisory`).
5. The approved forecast stands on the Team finance steward's approval, without a consensus decision of the team, and is the one way the draft operating budget receives cost, roadmap and people inputs (scenarios "A forecast is prepared from revenue expectations and planned spend and approved" and "The approved forecast is the one input to the draft operating budget"; Finance 6 and 7).
6. Commercial plans reach the forecast only as the revenue expectation; agreed sales targets are never taken in directly (scenario "Sales targets reach the forecast only as the revenue expectation"; Marketing & Analytics Enablement other 18).
7. When the team asks for budget or expense advice, it shares the approved forecast, where one exists, with its product results and recorded spend; a missing forecast does not stop the request (scenario "The team shares its forecast with a request for advice when it has one"; Financial Advisory 5 and 7).

It promises nothing about which periods a forecast covers, what else it contains, or how close it comes to the actuals (open questions 2 and 3).

## Error behaviour

Codes are proposed in the notes for the team's `contracts/errors.md`. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A forecast is to be drafted and no revenue expectations are available (precondition 1) | `pt.not-ready.revenue-expectations-not-available` | No forecast is drafted; an earlier approved forecast is unchanged | Have the revenue expectations prepared in Pricing & subscriptions (Revenue expectation forecasting), then start again |
| *Proposed.* A forecast is to be drafted and the planned spend, or the forecast of production and infrastructure costs, has not been supplied (precondition 2) | `pt.not-ready.planned-spend-not-available` | No forecast is drafted; an earlier approved forecast is unchanged | Have the missing input supplied (Team purchasing coordinator; Capacity and cost planning), then start again |
| The forecast is asked for and only a draft exists that the Team finance steward has not approved (precondition 3) | `pt.not-ready.forecast-not-approved` | The draft is not given as the forecast (guarantee 2) | Take the draft to the Team finance steward |
| The Team finance steward declines the drafted forecast | `pt.declined.forecast-not-accepted` | The draft does not stand; an earlier approved forecast is unchanged (guarantee 2) | Change the draft or its assumptions and propose it again |
| *Proposed.* A forecast is looked for and none exists for the product | `pt.not-found.forecast-not-found` | Nothing is returned as a forecast | Have one prepared |
| *Proposed.* The caller asks for a forecast for a stated period or budget period | `pt.undecided.forecast-periods-undefined` | Open: no rule says which periods a forecast covers | Stop and raise the open question (open question 2) |
| *Proposed.* The forecast is to pass to the Management Team, to Product succession & continuity or to Pricing & subscriptions | `pt.undecided.forecast-handover-not-agreed` | Open: no context-map row carries it; nothing is passed on an unrecorded link | Stop and raise the open question (open question 4) |

Failures of the advice itself are defined by `bss:catalog/contract/budget-planning-advice`, not here.

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: guarantee 3 (a forecast is not an agreed budget).
- `bss:catalog/policy/financial-advice-is-advisory` (Business Support's rule; honoured from the team's side): guarantee 4.
- Precondition 3 and guarantee 2 rest on the candidate mode in the graph and on Finance 7, not on a catalog rule. Precondition 4 and guarantee 5 rest on Finance 6 and 7.

## Related capabilities

Edges within `bss:journey/budget-planning-advice` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/service-request-intake` | precedes | `pt:capability/revenue-and-cost-forecasting` | Stage 1 before stage 2. Mere order: the forecast does not depend on the request |
| `pt:capability/revenue-and-cost-forecasting` | parallel_with | `bss:capability/product-p-l-reporting` | Both in stage 2, "Assembly of results, forecasts and recorded spend"; no source shows either using the other's output |
| `pt:capability/revenue-and-cost-forecasting` | parallel_with | `mgmt:capability/team-spend-reporting` | Both in stage 2; no source shows either using the other's output |
| `pt:capability/revenue-and-cost-forecasting` | precedes | `bss:capability/budget-planning-advice` | Stage 2 before stage 3. Not `requires`: Business Support's contract names no forecast among its preconditions (open question 5) |
| `pt:capability/revenue-and-cost-forecasting` | precedes | `bss:capability/expense-advice` | Stage 2 before stage 3 |

Outside this journey: `pt:capability/operating-budget-planning` `requires` `pt:capability/revenue-and-cost-forecasting` (Finance 6; that contract's precondition 4). In the graph.

## Links

- Capability entry: [`../capabilities/revenue-and-cost-forecasting.md`](../capabilities/revenue-and-cost-forecasting.md)
- Specification: [`../specifications/revenue-and-cost-forecasting.feature`](../specifications/revenue-and-cost-forecasting.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md); [`financial-advice-is-advisory`](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md)
- Decisions (domain map "Decisions from review" row, ADR or DDR): Product Team steward survey, Finance 6 and 7; Business Support steward survey, Financial Advisory 5 and 7 and Marketing & Analytics Enablement other 18.
- Cross-domain contracts it relies on: [`pricing-budgeting-expense-advisory-to-team-budget-pl-advice`](../../../business-support/knowledge-catalog/contracts/pricing-budgeting-expense-advisory-to-team-budget-pl-advice.md) (Business Support's; carries the advice). None is written for the row "Pricing & subscriptions | Team budget & P&L | revenue expectations": Pricing & subscriptions owns what is exposed there, so the contract is `pt-go-to-market`'s to write.

## Open questions

For the steward:

1. Settled (Finance 7): a forecast stands on the Team finance steward's approval alone.

Parked:

2. **The periods a forecast covers**, and their relation to the budget period (not recorded either).
3. **What a forecast must contain** beyond capacity cost, the agreed roadmap and the people the work needs (Finance 6): Business Support usage, service credits and refunds, profit participation. If people costs are included in a form that shows a member's own pay, the output is personal data and the tables above change.
4. **Hand-overs with no context-map row**: usage and customer analysis from Business analytics; production and infrastructure cost forecasts from DevOps; the agreed roadmap from Product roadmap & improvement and the people the work needs from Membership & hiring (Finance 6); the forecast to Product succession & continuity, to Pricing & subscriptions and to the Management Team for capital allocation. Needs agreement from `pt-go-to-market`, `pt-product-development`, `pt-product-evolution` and `mgmt-finance-investor-relations`.
5. Settled (Financial Advisory 5 and 7): the team assembles its product results, forecast and recorded spend and shares them with its request for advice; the forecast is used when it exists and is not required. Business Support's cross-domain contract for the row is still to name it.
6. **What happens to an approved forecast when a new one is approved**, and how long forecasts are kept (Records management & retention sets the rules; no period is recorded).
7. **A forecast for a product with no revenue yet** (domain map, open question 4).
