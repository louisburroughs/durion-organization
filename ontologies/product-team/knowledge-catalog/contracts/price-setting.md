---
id: pt:catalog/contract/price-setting
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/price-setting
graph_nodes: [pt:capability/price-setting]
sources:
  - pt:catalog/capability/price-setting
  - pt:catalog/specification/price-setting
  - pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/contract/pricing-advice
  - bss:catalog/contract/delegated-limits-publication
  - bss:catalog/policy/financial-advice-is-advisory
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 5)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 14)
---

# Price setting: capability contract

Promises the team that the product's prices are the ones it has agreed by consensus, and promises the corporation that they are within the team pricing limit, that a price outside it goes to Governance only as a request, and that prices which stood while the limit had no value are re-checked once it has one. It states no law and no value of the limit. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The plans to be priced | The plans and what each includes | Pricing & subscriptions (Plan and subscription design) | no | always |
| Findings for the proposal | Market, customer and usage findings | Business analytics (Business analyst) | no; findings are about the customer base, not a named person | when available |
| Pricing advice | Options and their financial effect, as advice | Pricing, budgeting & expense advisory (Business Support Team). Open: the context-map row lands in Team budget & P&L | no | when the team asked for it |
| The team pricing limit | The limit as published, or that it has no value | Service catalog & service levels (Business Support Team). Open: no row lands it in Pricing & subscriptions; its value is not defined | no | always |
| The team's agreement | That the team has agreed the proposal by consensus | Consensus decisions & escalation (team decision record) | no | for prices to stand |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The price proposal | Proposed prices and what they rest on | The team (Consensus decision-making); Pricing steward | no |
| The product's prices | The prices the team has agreed (Product Team glossary, "Plans and prices") | Sales & customer contracts (context map: "plans & prices"); Pricing & subscriptions (Billing service configuration; Revenue expectation forecasting) | no |

## Preconditions

1. The plans to be priced are defined (`pt:capability/plan-and-subscription-design`; scenario "The team sets the product's prices within the team pricing limit").
2. The team pricing limit is published (`bss:capability/delegated-limits-publication`; same scenario). Open: the limit has no value.

## Guarantees

1. The product's prices are within the team pricing limit; a price outside it is not the product's price ("The team sets the product's prices within the team pricing limit"; "A price outside the team pricing limit is not set by the team").
2. A price is the product's price only once the team has agreed it by consensus; a proposal is not ("A proposed price is not the product's price until the team has agreed it").
3. Pricing advice remains advice; the decision is the team's ("Pricing advice remains advice").
4. A price proposal is prepared with a person: an AI agent analyses options and checks them against the limit, and never sets a price alone (rests on the candidate mode; no scenario).
5. Price setting changes nothing in the billing service and agrees no terms with a customer (entry, "Ends when"; no scenario).

## Error behaviour

`bss.undecided.price-outside-pricing-limit`, `bss.undecided.delegated-limit-values` and `bss.not-found.limit-not-published` exist; the other codes are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A price is to be proposed and the plans to be priced are not defined | `pt.not-ready.plans-not-defined` | No proposal is recorded | Has the plans defined (Plan and subscription design) |
| The product's prices are asked for, or are to be passed on, and the team has not agreed them | `pt.not-ready.prices-and-plans-not-agreed` | A proposal is not given as the product's prices (guarantee 2) | Takes the proposal to the team's consensus decision |
| A price proposal or the product's prices are looked for and none is recorded | `pt.not-found.price-proposal-not-found` | Nothing is returned | Has a proposal prepared |
| A proposed price falls outside the published team pricing limit | `pt.declined.price-outside-team-pricing-limit` | The price is not the product's price (guarantee 1) | Changes the proposal; for the route to Governance see the next row |
| The team still prefers a price outside the limit | `bss.undecided.price-outside-pricing-limit` | Nothing is assumed about where it goes | Stops and raises the open question (entry, open question 2) |
| No team pricing limit is published | `bss.not-found.limit-not-published` | No check result is given | Asks Service catalog & service levels |
| The limit has no value, or nothing says what it measures | `bss.undecided.delegated-limit-values` | Nothing is assumed about the limit; no price is recorded as within it | Stops and raises the open question (entry, open question 1) |
| Pricing advice or the published limit is to arrive in Pricing & subscriptions and no context-map row carries it there | `pt.undecided.pricing-inputs-handover-not-agreed` | Nothing is assumed | Stops and raises the open question (entry, open question 4) |
| A revised price is to apply to existing subscribers | `pt.undecided.revised-price-for-existing-subscribers` | No existing subscriber's price is changed on an assumption | Stops and raises the open question (entry, open question 5) |

## Rules enforced

- `pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit`: precondition 2, guarantees 1 and 3, the declined error.
- `pt:catalog/invariant/consensus-not-voting`: guarantee 2 (a reading: see entry, open question 3).
- `bss:catalog/policy/financial-advice-is-advisory`: guarantee 3.
- Guarantee 4 rests on the graph's mode (candidate).

## Related capabilities

Edges to capabilities of `pt:journey/price-and-plan-change`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Price setting | requires | Plan and subscription design (`pt:capability/plan-and-subscription-design`) | Prices are proposed for defined plans (precondition 1) |
| Price setting | requires | Delegated limits publication (`bss:capability/delegated-limits-publication`) | A price can be found within the limit only when the limit is published (precondition 2) |
| Price setting | parallel_with | Pricing advice (`bss:capability/pricing-advice`) | Both are stage 3; advice is given while the proposal is prepared and binds nothing |
| Price setting | precedes | Consensus decision-making (`pt:capability/consensus-decision-making`) | The proposal comes before the team's agreement (stages 3 and 5) |

## Links

- Capability entry: [`../capabilities/price-setting.md`](../capabilities/price-setting.md)
- Specification: [`../specifications/price-setting.feature`](../specifications/price-setting.feature)
- Rules: [`../policies/prices-and-plans-within-the-team-pricing-limit.md`](../policies/prices-and-plans-within-the-team-pricing-limit.md), [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md), [`../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md`](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md)
- Decisions: Product Team domain map, "What the team decides, and what is reserved"; Decisions from review, "Is there a separate delegated limit for service credits and refunds?"
- Cross-domain contracts it relies on: [`pricing-budgeting-expense-advisory-to-team-budget-pl-advice`](../../../business-support/knowledge-catalog/contracts/pricing-budgeting-expense-advisory-to-team-budget-pl-advice.md) for the advice (it lands in Team budget & P&L). None carries the limit to Pricing & subscriptions.

## Open questions

1. The limit's value and what it measures (entry, open question 1).
2. A preferred price outside the limit (entry, open question 2). Needs agreement from `mgmt-strategy-governance`.
3. Whether every price needs the team's consensus (entry, open question 3).
4. No rows land the advice or the limit in Pricing & subscriptions (entry, open question 4). Needs agreement from `bss-financial-advisory` and `bss-service-management`.
5. Existing subscribers and the law on price changes; no law is stated (entry, open question 5).
