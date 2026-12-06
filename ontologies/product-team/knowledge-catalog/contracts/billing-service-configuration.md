---
id: pt:catalog/contract/billing-service-configuration
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/billing-service-configuration
graph_nodes: [pt:capability/billing-service-configuration]
sources:
  - pt:catalog/capability/billing-service-configuration
  - pt:catalog/specification/billing-service-configuration
  - pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/price-setting
  - pt:catalog/contract/plan-and-subscription-design
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
---

# Billing service configuration (Product Team): capability contract

Promises customers and the team that what the billing service charges is what the team agreed: the plans and prices set up are the agreed ones, and nothing changes in billing until a person has approved the setup. It states no law, and does not draw the line with the Management Team's capability of the same name. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The product's plans | The plans the team has agreed and what each includes | Pricing & subscriptions (Plan and subscription design) | no | always |
| The product's prices | The prices the team has agreed | Pricing & subscriptions (Price setting) | no | always |
| The setup as it stands | What is set up in the billing service now | Pricing & subscriptions, through the embedded billing integration (DevOps) | no | always |
| The approval or the decline | The Pricing steward's decision on a proposed setup | Pricing steward | no | for a setup to take effect |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The proposed setup | How the agreed plans and prices would be set up, and what would change | Pricing steward | no |
| The plans and prices as set up in the billing service | What can be ordered and at what price | Pricing & subscriptions (Subscription order handling); DevOps (the Delivery engineer, for the integration). Open: Revenue collection & billing operations (question 1) | no |

## Preconditions

1. The team has agreed the plans and prices to be set up (`pt:capability/consensus-decision-making`, on proposals from `pt:capability/price-setting` and `pt:capability/plan-and-subscription-design`; scenario "Agreed plans and prices are set up in the billing service").
2. The embedded billing integration is running (`pt:capability/billing-integration-operation`; graph: "running of the embedded billing integration").
3. For a setup to take effect: the Pricing steward has approved the proposed setup (same scenario).

## Guarantees

1. The plans and prices set up in the billing service are the ones the team agreed ("Agreed plans and prices are set up in the billing service").
2. Nothing changes in the billing service until the Pricing steward approves the proposed setup ("A proposed setup changes nothing until it is approved").
3. A declined proposal leaves the billing service unchanged and does not stand ("A declined setup does not stand").
4. Nothing is set up for a price or plan the team has not agreed; configuration sets no price and designs no plan ("Only what the team has agreed is set up").

## Error behaviour

`pt.provider-unavailable.billing-service-not-reachable` is also defined with the contracts of *Winning a customer*; `pt.not-ready.prices-and-plans-not-agreed` is defined with the Price setting contract; the other codes are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A setup is asked for a price or plan the team has not agreed | `pt.not-ready.prices-and-plans-not-agreed` | Nothing is set up (guarantee 4) | Takes the price or plan to the team's consensus decision |
| A setup is to take effect, or is relied on, and the Pricing steward has not approved it | `pt.not-ready.billing-setup-not-approved` | The billing service is as it was (guarantee 2) | Takes the proposed setup to the Pricing steward |
| The Pricing steward declined the proposed setup | `pt.declined.billing-setup-not-accepted` | The billing service is unchanged (guarantee 3) | Corrects the proposal and proposes it again |
| A proposed setup, or the setup of a plan, is looked for and none is recorded | `pt.not-found.billing-setup-not-found` | Nothing is returned | Has a setup proposed |
| Configuration is asked to set or change a price, or to define a plan | `pt.not-permitted.billing-setup-sets-no-prices` | No price or plan is set here (guarantee 4) | Takes it to Price setting or Plan and subscription design |
| It must be known whether a part of the billing service's setup is the team's or Revenue collection & billing operations' | `pt.undecided.billing-configuration-split-with-central-billing` | Nothing outside plans and prices is changed on an assumption | Stops and raises the open question (entry, open question 1) |
| A changed price or plan is to take effect for existing subscribers | `pt.undecided.revised-price-for-existing-subscribers` | No existing subscriber's price or plan is changed on an assumption | Stops and raises the open question (entry, open question 3) |
| The billing service cannot be reached | `pt.provider-unavailable.billing-service-not-reachable` | Nothing is set up or changed | Tries again; tells the Delivery engineer |

## Rules enforced

- `pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit` (point 1): precondition 1, guarantees 1 and 4.
- `pt:catalog/invariant/consensus-not-voting`: precondition 1 (a reading: see Price setting, open question 3).
- Guarantees 2 and 3 rest on the graph's mode (candidate).

## Related capabilities

Edges to capabilities of `pt:journey/price-and-plan-change`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Billing service configuration (Product Team) | requires | Consensus decision-making (`pt:capability/consensus-decision-making`) | Only plans and prices the team has agreed are set up (precondition 1) |
| Billing service configuration (Product Team) | requires | Billing integration operation (`pt:capability/billing-integration-operation`) | The setup is made through the embedded billing integration (precondition 2) |
| Billing service configuration (Product Team) | parallel_with | Billing service configuration (`mgmt:capability/billing-service-configuration`) | Both are stage 6 and the split between them is not drawn |
| Subscription order handling (`pt:capability/subscription-order-handling`) | requires | Billing service configuration (Product Team) | An order is activated only on a plan and price set up in the billing service (that contract's precondition 2) |
| Billing service configuration (Product Team) | precedes | Revenue expectation forecasting (`pt:capability/revenue-expectation-forecasting`) | Stage 6 before stage 8; the forecast rests on the prices and plans the team set, not on the setup |

## Links

- Capability entry: [`../capabilities/billing-service-configuration.md`](../capabilities/billing-service-configuration.md)
- Specification: [`../specifications/billing-service-configuration.feature`](../specifications/billing-service-configuration.feature)
- Rules: [`../policies/prices-and-plans-within-the-team-pricing-limit.md`](../policies/prices-and-plans-within-the-team-pricing-limit.md), [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions: none on the split
- Cross-domain contracts it relies on: none. The billing data that follows from subscriptions crosses under [`pricing-subscriptions-to-revenue-collection-billing-operations-billing-data`](pricing-subscriptions-to-revenue-collection-billing-operations-billing-data.md); no row carries a plan's setup to Revenue collection & billing operations or to DevOps.

## Open questions

1. The split with `mgmt:capability/billing-service-configuration` (entry, open question 1). Needs agreement from `mgmt-finance-investor-relations`.
2. Whether anything is needed from central billing before a setup is live (entry, open question 2).
3. Existing subscribers (entry, open question 3).
4. A setup found wrong after billing (entry, open question 4).
5. No context-map row carries the setup between Pricing & subscriptions and DevOps; the two are in different domains of the team. Needs agreement from `pt-product-development`.
