---
id: pt:catalog/capability/price-setting
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/price-setting]
sources:
  - ontologies/product-team/domain-models/domain-map.md (Go-to-Market; delegated and reserved; Decisions from review, credits and refunds)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/contract/pricing-advice
  - bss:catalog/contract/delegated-limits-publication
---

# Price setting

Sets and revises the product's prices within the Management Team's pricing limits. (Graph description; candidate capability, `props.basis: map`.)

## Where it sits

Pricing & subscriptions subdomain, Go-to-Market domain, Product Team. (A subdomain says where the responsibility lives; it does not act.) Advice on pricing comes from Pricing, budgeting & expense advisory (Business Support Team), "with the decision left to the team"; the team pricing limit is set in Governance (Management Team) and published in the service catalog by Service catalog & service levels (Business Support Team); Customer success & accounts decides service credits and refunds under the same limit (graph).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Pricing steward (`pt:role/pricing-steward`).
- Contributing: Business analyst (`pt:role/business-analyst`): "Market, customer and usage findings for price proposals".
- In the journey, the Pricing and budget advisor (`bss:role/pricing-and-budget-advisor`, Business Support Team) advises at the team's request.

## How it is done

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: prices drive the team's profit and are agreed by consensus; AI analyses options and checks them against the pricing limits.

## Starts when

A new product, a market or cost change, analysis findings or a launch calls for new or revised prices (trigger of *Introducing or changing prices and plans*), or the team pricing limit is set or changed (*Responding to a change in the team pricing limit*, stage 2).

## Ends when

The team has agreed the prices and they stand as the product's prices, within the team pricing limit; or the proposal is dropped. Agreed prices are then set up in billing ([Billing service configuration](billing-service-configuration.md)) and feed [Revenue expectation forecasting](revenue-expectation-forecasting.md).

## Exceptions

Settled by a recorded rule ([policy](../policies/prices-and-plans-within-the-team-pricing-limit.md)):

- A price outside the team pricing limit is not set by the team.
- Business Support's pricing advice is advice; the team decides.
- The team does not set, change or waive the limit.

Not settled; each is an open question:

- What follows when the team's preferred price falls outside the limit (journey gap, stage 4).
- The limit has no value, and what it measures is not defined.
- A revised price for existing subscribers (journey gap, stage 7).
- The team cannot reach consensus on a price: the general route applies ([Consensus decision-making](consensus-decision-making.md)); nothing specific to prices is recorded.

## Rules it depends on

- [The team sets its own prices and plans, within the team pricing limit](../policies/prices-and-plans-within-the-team-pricing-limit.md) (Product Team, draft).
- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team, draft): the journey has the team agree prices and plans (stage 5).
- [The Management Team sets the delegated limits; Business Support publishes them](../../../business-support/knowledge-catalog/policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md) (Business Support Team, draft).
- [Financial advice is advisory](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md) (Business Support Team, draft).

## Used by

- `pt:journey/price-and-plan-change` (*Introducing or changing prices and plans*), stage 3, "Setting of prices with pricing advice".
- Product Team journey map: *Responding to a change in the team pricing limit*, stage 2, "Review of current prices and plans against it".
- Business Support journey map: the pricing advice journey (stage 5, "Decision on prices by the team") and the limit change journey (stage 4, "Adjustment of prices or budgets by the teams").
- Management journey map: the plan and price journey of Revenue collection & billing operations, stage 1, "Design of the plan and price".

## Specification

[`../specifications/price-setting.feature`](../specifications/price-setting.feature)

## Contract

[`../contracts/price-setting.md`](../contracts/price-setting.md) (draft)

## Open questions

1. The team pricing limit has no value and nothing says what it measures (Product Team domain map, open question 1). Until it does, no check against it can give a result.
2. What happens when the preferred price falls outside the limit: no request route to Governance is described (journey gap; `bss.undecided.price-outside-pricing-limit`).
3. Whether every price is agreed by the team's consensus, or the Pricing steward may set some alone. The graph's mode reason and the journey say prices are agreed by the team; no domain-map line or decision says which.
4. No context-map row lands pricing advice or the published limit in Pricing & subscriptions: the advice row lands in Team budget & P&L, the service catalog row in Purchasing & outside services, and the Management row on limits in Consensus decisions & escalation.
5. How a revised price applies to existing subscribers (journey gap, stage 7), and what law governs price changes and how prices are shown to customers (US federal and the customers' states, which are not listed; then Canada). Not in the RAG; no rule is stated.
6. Whether a price needs anything from the Management Team on sales tax (the journey "leads to" sales tax oversight on new plans).
