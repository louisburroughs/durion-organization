---
id: pt:catalog/contract/subscription-order-handling
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/subscription-order-handling
graph_nodes: [pt:capability/subscription-order-handling]
sources:
  - pt:catalog/capability/subscription-order-handling
  - pt:catalog/specification/subscription-order-handling
  - pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment
  - pt:catalog/contract/payment-terms-and-service-suspension
  - pt:catalog/contract/customer-terms-negotiation
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
---

# Subscription order handling: capability contract

Promises a customer that an agreed order becomes an active subscription on the plan and price agreed, and that later changes follow the plan's rules; and promises the team and the corporation that order handling sets no price, agrees no term, decides no refund and activates nothing without card on file or prepayment. It states no law. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The agreed order | Which customer, which plan, on what agreed terms | Sales & customer contracts (graph: "source of the agreed order and terms"); for self-service, external party: customers | Open: yes where the customer is a person or a contact person is named | to activate |
| The plans and prices as set up in the billing service | What can be ordered | Pricing & subscriptions (Billing service configuration) | no | always |
| The subscription's payment terms | Card on file or prepayment | Pricing & subscriptions (Subscription payment terms) | no | to activate |
| A change asked for | An upgrade, a downgrade, a cancellation, a renewal or an expansion | External party: customers; Customer success & accounts (graph only; Open: no context-map row) | Open, as above | for a change |
| That the customer is off-boarded, or the product retired | A fact about the customer or the product | Customer success & accounts; Product succession & continuity (graph only; Open: no context-map row) | Open, as above | to end the subscription |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The active subscription, or the subscription as changed or ended | The customer's subscription and its state | Pricing & subscriptions (held in the billing service); Sales & customer contracts and Customer success & accounts for their own work (Open: no row to the latter) | Open, as above |
| Billing data | The subscription facts central billing bills and collects on | Revenue collection & billing operations (Management Team) (context map: "billing data") | Open, as above |

## Preconditions

1. An order has been agreed with the customer (`pt:capability/customer-terms-negotiation` and signature for a negotiated contract; Open for self-service: entry, open question 2).
2. The plan and price ordered are set up in the billing service (`pt:capability/billing-service-configuration`).
3. The subscription is set up to be paid by card on file or prepayment (`pt:capability/payment-terms-and-service-suspension`, guarantee 1).
4. The embedded billing integration is running (`pt:capability/billing-integration-operation`).
5. For a change or an ending: the customer has a subscription.

## Guarantees

1. An agreed order is activated as a subscription on the plan and price agreed ("An agreed order becomes an active subscription").
2. A change to a subscription is carried out as the plan's rules say; nothing is decided case by case ("A change to a subscription follows the plan's rules").
3. Order handling sets no price, agrees no term and decides no service credit or refund ("Order handling sets no price and decides no refund").
4. When a customer is off-boarded, the customer's subscription is ended ("The subscription is ended when the customer is off-boarded").
5. The subscription's billing data reaches Revenue collection & billing operations ("An agreed order becomes an active subscription"; [cross-domain contract](pricing-subscriptions-to-revenue-collection-billing-operations-billing-data.md)).
6. No subscription is activated without card on file or prepayment ("No subscription is activated without card on file or prepayment").

## Error behaviour

`pt.not-ready.payment-method-not-given`, `pt.provider-unavailable.billing-service-not-reachable`, `pt.undecided.self-service-terms-in-register` and `pt.undecided.terms-before-screening-result` exist or are defined with the payment-terms contract; the other codes are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An order is to be taken and none has been agreed with the customer | `pt.not-ready.no-agreed-order` | No subscription is activated | Has the terms agreed and the contract signed, or the standard terms accepted |
| The plan or price ordered is not set up in the billing service | `pt.not-ready.plan-not-configured-in-billing` | No subscription is activated | Has the plan and price set up (Billing service configuration) |
| The subscription has no card on file and no prepayment | `pt.not-ready.payment-method-not-given` | No subscription is activated (guarantee 6) | Has the payment terms set up |
| A subscription is looked for, or is to be changed or ended, and the customer has none | `pt.not-found.subscription-not-found` | Nothing is changed | Checks which customer is meant |
| A price, a term, a service credit or a refund is asked of order handling | `pt.not-permitted.order-handling-sets-no-terms-or-prices` | None is agreed (guarantee 3) | Customer terms negotiation for terms; the team for prices and plans; Customer success & accounts for a credit or refund |
| A change is asked for that the plan's rules do not cover | `pt.undecided.subscription-change-outside-plan-rules` | The subscription is unchanged | Stops and raises the open question |
| Existing subscribers are to be told of a price or plan change, or moved between plans | `pt.undecided.subscriber-notice-and-migration` | No subscriber is moved or told on an assumption | Stops and raises the open question (entry, open question 1) |
| A change or an ending is to arrive from Customer success & accounts or Product succession & continuity and no context-map row carries it | `pt.undecided.subscription-change-handover-not-agreed` | Nothing is assumed about how it arrives | Stops and raises the open question (entry, open question 3) |
| A self-service customer's acceptance of standard terms is needed as the agreed order | `pt.undecided.self-service-terms-in-register` | Nothing is assumed | Stops and raises the open question (entry, open question 2) |
| An order is to be activated and trade screening has not cleared the prospect | `pt.undecided.terms-before-screening-result` | Nothing is assumed | Stops and raises the open question (entry, open question 5) |
| The billing service cannot be reached | `pt.provider-unavailable.billing-service-not-reachable` | Nothing is activated, changed or ended | Tries again; tells the Delivery engineer |

## Rules enforced

- `pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment` (point 1): precondition 3 and guarantee 6.
- `pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit`: guarantee 3 (prices and plans are the team's).
- Product Team domain map, Decisions from review ("Which subdomains hold customer off-boarding in each team?"): guarantee 4. ("Which Product Team subdomain decides a service credit or refund for a customer?"): guarantee 3. Not yet catalog rules.
- Guarantee 2 rests on the graph's mode reason (candidate).

## Related capabilities

Edges to capabilities of `pt:journey/lead-to-signed-contract`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Customer contract register (`pt:capability/customer-contract-register`) | precedes | Subscription order handling | Stage 6 before stage 7; no rule makes a register entry a condition of activation |
| Subscription order handling | requires | Billing integration operation (`pt:capability/billing-integration-operation`) | The order passes through the embedded billing integration (precondition 4) |

The edge with Subscription payment terms (`parallel_with`) is in that capability's contract. The edge to Billing service configuration (`requires`, precondition 2) belongs to `pt:journey/price-and-plan-change` and is reported there.

## Links

- Capability entry: [`../capabilities/subscription-order-handling.md`](../capabilities/subscription-order-handling.md)
- Specification: [`../specifications/subscription-order-handling.feature`](../specifications/subscription-order-handling.feature)
- Rules: [`../policies/subscription-fees-by-card-on-file-or-prepayment.md`](../policies/subscription-fees-by-card-on-file-or-prepayment.md), [`../policies/prices-and-plans-within-the-team-pricing-limit.md`](../policies/prices-and-plans-within-the-team-pricing-limit.md)
- Decisions: Product Team domain map, Decisions from review: off-boarding subdomains; credits and refunds; customer credit and non-payment
- Cross-domain contracts it relies on: [`pricing-subscriptions-to-revenue-collection-billing-operations-billing-data`](pricing-subscriptions-to-revenue-collection-billing-operations-billing-data.md)

## Open questions

1. Notice to and migration of existing subscribers (entry, open question 1). Would need a capability or a decision that this one covers it.
2. The agreed order for a self-service customer (entry, open question 2).
3. No rows for changes and endings arriving from Customer success & accounts or Product succession & continuity (entry, open question 3). Needs agreement from `pt-customer-experience` and `pt-product-evolution`.
4. Law on cancellation, renewal and price changes; no law is stated (entry, open question 4).
5. Preconditions 1 to 3 make activation wait on three other capabilities; whether a subscription can be activated first and the register entry made afterwards is not stated.
6. Personal data in a subscription (entry, open question 7).
