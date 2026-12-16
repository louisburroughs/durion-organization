---
id: pt:catalog/contract/pricing-subscriptions-to-team-budget-pl-revenue-expectations
status: accepted
steward: pt:role/pricing-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/pricing-subscriptions
  to: pt:subdomain/team-budget-pl
  carries: revenue expectations
  maps: [ontologies/product-team/domain-models/context-map.md]
graph_nodes: [pt:subdomain/pricing-subscriptions, pt:subdomain/team-budget-pl]
sources: [ontologies/product-team/domain-models/context-map.md, ontologies/product-team/domain-models/domain-map.md, ontologies/product-team/domain-models/journey-map.md, ontologies/product-team/knowledge-graph/graph.yaml, pt:catalog/capability/revenue-expectation-forecasting, pt:catalog/specification/revenue-expectation-forecasting, pt:catalog/contract/revenue-and-cost-forecasting, pt:catalog/contract/operating-budget-planning, pt:catalog/invariant/consensus-not-voting]
---

# Pricing & subscriptions to Team budget & P&L, revenue expectations: cross-domain contract

Promises Team budget & P&L (Product Team, Finance) that the revenue expectations it is given are the ones the accountable role in Pricing & subscriptions has approved. The link is inside one team but between two of its domains (Go-to-Market and Finance), so only an agreed message crosses.

## Context-map link realized

- Product Team context map, section 1, Subdomain connections: "Pricing & subscriptions | Team budget & P&L | revenue expectations | Prices drive revenue expectations" (`ontologies/product-team/domain-models/context-map.md`).
- The same map, section 2, Between domains: "Go-to-Market → Finance | Customer–supplier | Prices drive revenue expectations and the budget."

The graph gives the same link as the capability's relation to Team budget & P&L: "destination of the revenue expectations".

## Owner

Pricing & subscriptions (Product Team, Go-to-Market) owns the meaning of "revenue expectations". Team budget & P&L is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The revenue expectations | What the product is expected to earn, calculated from the team's prices, plans and subscription numbers, with the assumptions it rests on | no. *Proposed:* Open if broken down by customer (capability contract, question 3) | When the Pricing steward has approved them (`pt:catalog/contract/revenue-expectation-forecasting`, guarantees 1 and 2) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing recorded | The map shows nothing flowing back. The journeys' triggers name the start of the team's budget or forecast cycle; whether Team budget & P&L tells Pricing & subscriptions that a cycle has started, or which periods it needs, is Open (question 1) | no | Open |

## Permitted interactions

An **agreed message** between two domains of one team (customer–supplier in the context map).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Pricing & subscriptions | Make the approved revenue expectations available, and new ones when prices or plans change | Draft, change or agree the operating budget or the forecast; give a draft as the revenue expectations |
| Team budget & P&L | Use the revenue expectations in the forecast (Revenue and cost forecasting), through which alone they reach the draft operating budget (steward survey, Finance 6) | Change the revenue expectations, a price or a plan. *Proposed:* Whether it may use its own figures in their place is Open (question 2) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Revenue expectations | Product Team | In the glossary, "definition to be confirmed with pt-go-to-market"; a confirmed wording is proposed in the notes of this run |
| Operating budget | Product Team | In the glossary |
| Forecast (of revenue and costs) | Product Team | In the glossary; candidate term |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| Only a draft exists that the Pricing steward has not approved | `pt.not-ready.revenue-expectations-not-approved` | Waits; a draft is not the revenue expectations |
| *Proposed.* No revenue expectations exist for the product | `pt.not-found.revenue-expectations-not-found` | Asks for them to be prepared; on its own side Revenue and cost forecasting stops with `pt.not-ready.revenue-expectations-not-available` |
| *Proposed.* Revenue expectations are needed for a stated period | `pt.undecided.revenue-expectation-periods-undefined` | Stops and raises the open question (question 1) |

## Links

- Capability contracts on each side: [`revenue-expectation-forecasting.md`](revenue-expectation-forecasting.md); [`revenue-and-cost-forecasting.md`](revenue-and-cost-forecasting.md); [`operating-budget-planning.md`](operating-budget-planning.md).
- Specifications: [`../specifications/revenue-expectation-forecasting.feature`](../specifications/revenue-expectation-forecasting.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions: Product Team `decisions-steward-survey.md` (Finance 6 and 7); Business Support `decisions-steward-survey.md` (Marketing & Analytics Enablement other 18); third open register pt3-027.

## Open questions

1. Whether anything flows back: a request, the start of a budget or forecast cycle, or the periods needed. The context map shows one direction only, and neither the budget period nor the periods of revenue expectations are recorded.
2. Settled in part (Product Team steward survey, Finance 6; Business Support steward survey, Marketing & Analytics Enablement other 18): the forecast takes the single revenue expectation, and the draft operating budget requires only the forecast, so the revenue expectations reach the draft budget only through it and never enter it directly. Still open: whether Team budget & P&L must use the approved revenue expectations as they are, or may adjust or set them aside in the forecast. `pt:catalog/contract/revenue-and-cost-forecasting` requires them (precondition 1). Needs agreement from `pt-finance`.
3. The journey "Forecasting the product's revenue and costs" "leads to" price setting, so the forecast would flow back to Pricing & subscriptions; no context-map row carries it (already open in `revenue-and-cost-forecasting`, question 4).
