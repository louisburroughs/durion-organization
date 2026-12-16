---
id: mgmt:catalog/contract/billing-operations
status: accepted
steward: mgmt:role/billing-operations-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/billing-operations
graph_nodes: [mgmt:capability/billing-operations]
sources:
  - mgmt:catalog/capability/billing-operations
  - mgmt:catalog/specification/billing-operations
  - mgmt:catalog/policy/billing-and-collection-through-the-standard-billing-service
  - pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment
  - pt:catalog/contract/pricing-subscriptions-to-revenue-collection-billing-operations-billing-data
  - pt:catalog/contract/subscription-order-handling
  - pt:catalog/contract/payment-terms-and-service-suspension
  - mgmt:catalog/contract/central-revenue-collection
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 5)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 4)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 5)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 15)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 3)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-30)
---

# Billing operations: capability contract

Promises a Product Team and the corporation that every fee due on a subscription is invoiced and collected through the one standard billing service, by card on file or prepayment and never on credit, at the plan and price the team set; and promises the team that billing changes no price, plan or term and refuses no order. Written for `pt:journey/self-service-subscription`, stage 3. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Billing data | The subscription facts central billing bills and collects on: that a subscription is active, changed or ended, on which plan and price, and how it is to be paid (Product Team's cross-domain contract, Exposed) | Pricing & subscriptions (Product Team), from the product's embedded billing; held in the standard billing service, in Revenue collection & billing operations | yes where the customer is a person | always |
| That a fee is due | A billing date has arrived, or a customer buys or tops up a prepayment (trigger of `mgmt:journey/subscription-billing-to-cash`). *Proposed:* Open: when fees fall due (entry, open question 5) | The standard billing service, on the plan's rules | no | always |
| The result of the charge or the draw-down | That the card payment was collected or failed, or the prepayment was drawn or is exhausted (context map: "Invoicing, card payments, sales tax") | Billing service provider (external party, through an anti-corruption layer) | as above | always |
| *Proposed.* The result of trade screening for the customer | Cleared or blocked | Compliance (Risk & Compliance). Open: no context-map row carries it to billing, and whether billing waits for it is not decided (entry, open question 3) | Open | Open |
| *Proposed.* The wish to know whether a subscription can be billed, or what has been billed | Which subscription; an input fact, not a request that is approved | Revenue collection & billing operations; Pricing & subscriptions and DevOps (Product Team). Open: no row carries the answer to the team (entry, open question 6) | no | when asked |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The invoice | The fee due on a subscription, as the plan and price give it (context map, Customers: "Invoices, payments") | External party: customers, through the standard billing service | yes where the customer is a person |
| The collected payment | That a customer's card payment or prepayment was collected (Management glossary, "Collected payment") | Revenue collection & billing operations (central revenue collection; same subdomain) | as above |
| The failed payment | That a card payment failed or a prepayment is exhausted | Revenue collection & billing operations (failed payment follow-up; same subdomain) | as above |
| *Proposed.* The billing record of a subscription | What has been invoiced, collected or failed. *Proposed:* shape only | Revenue collection & billing operations (held in the standard billing service) | as above |
| *Proposed.* That the subscription can be billed, or what is missing | Whether the billing data has arrived, the plan and price are set up and a way of paying is present. *Proposed:* shape only; an answer, never an approval | Revenue collection & billing operations. Open: the Product Team (entry, open question 6) | no |

## Preconditions

1. The subscription's billing data has reached Revenue collection & billing operations (`pt:capability/subscription-order-handling`, guarantee 5; the Product Team's cross-domain contract for billing data).
2. The subscription is set up to be paid by card on file or by prepayment (`pt:capability/payment-terms-and-service-suspension`, guarantee 1; specification, "A subscription fee is invoiced and collected through the standard billing service", Given).
3. The plan and price the subscription is on are set up in the standard billing service (`pt:capability/billing-service-configuration`; `mgmt:capability/billing-service-configuration`. the team publishes its prices and plans and hands them over; Revenue collection & billing operations configures them in the billing service as a service (Go-to-Market 5)).
4. A fee is due on the subscription (same scenario, When).

## Guarantees

1. A fee that falls due is invoiced through the standard billing service and collected from the card on file or drawn from the prepayment ("A subscription fee is invoiced and collected through the standard billing service").
2. Every product's fees are invoiced and collected through the one standard billing service; a Product Team does not invoice or collect them itself ("Every product is billed through the one standard billing service"; policy, points 1 and 2).
3. The fee invoiced is the one the subscription's plan and price give; billing changes no price, plan or agreed term and refuses no order ("Billing applies the team's plan and price and changes neither"; policy, point 6).
4. A payment that is not collected is detected and passed on for follow-up, and the fee is never left owing on customer credit ("A payment that is not collected is found and no credit is given"; policy, point 4).
5. Sales tax on a billed fee is handled by the billing provider ("Sales tax on a billed fee is handled by the billing provider"; policy, point 5).
6. Billing does not attribute revenue to a team, stop or resume service, or record anything in the books: those are other capabilities' (entry, Where it sits; no scenario).
7. A first fee the customer starts within the approved offering is collected with no person present. The cap on such an unattended first fee is the highest first-period price in the approved offering, with no fixed dollar figure (The Board, P-30, third open register item mgmt3-074, 10 December 2026, draft). A start outside the approved offering, and a first fee above the cap, are held for a person to decide ("A start outside the approved offering goes to a person"; "A first fee above the highest first-period price is held for a person"; point 3; P-30).

## Error behaviour

No scenario covers the `undecided`, `not-found` and `provider-unavailable` ones.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A fee is to be billed and no billing data for the subscription has reached central billing | `mgmt.not-ready.subscription-billing-data-not-received` | Nothing is invoiced or charged | The team's embedded billing supplies the data (Product Team's cross-domain contract), then billing starts again |
| The subscription has no card on file and no prepayment to draw on | `mgmt.not-ready.no-payment-method-for-billing` | Nothing is charged; no credit is given (guarantee 4) | The customer gives a card or a prepayment through the product (the team's payment terms capability) |
| *Proposed.* The plan or price the billing data names is not set up in the billing service | `mgmt.not-ready.plan-not-set-up-for-billing` | Nothing is invoiced at a guessed price (guarantee 3) | Has the plan and price set up (billing service configuration), then starts again |
| The card payment fails or the prepayment is exhausted | `mgmt.declined.payment-not-collected` | The fee is not treated as collected and is not left on credit; the failed payment is with failed payment follow-up (guarantee 4) | Failed payment follow-up takes it; what follows there is that capability's |
| *Proposed.* The billing service provider does not complete the invoicing or the charge | `mgmt.provider-unavailable.billing-run-not-completed` | Nothing is treated as invoiced or collected that the provider has not confirmed | Runs it again; raises it through billing provider management |
| A price, a plan or an agreed term is to be changed, or an order refused, in billing | `mgmt.not-permitted.price-or-terms-changed-in-billing` | Nothing is changed (guarantee 3) | Takes it to the Product Team (Pricing & subscriptions) |
| A fee is to be invoiced or collected outside the standard billing service | `mgmt.not-permitted.billing-outside-the-standard-billing-service` | Nothing is invoiced or collected that way (guarantee 2) | Bills it through the standard billing service |
| Payment later, on credit, is asked for | `mgmt.not-permitted.customer-credit-in-billing` | No credit is given (guarantee 4) | Offers card on file or prepayment |
| *Proposed.* It must be known what billing does when a self-service order and payment method are taken, or whether a subscription is active before its first fee is collected | `mgmt.undecided.billing-part-in-taking-an-order` | Nothing is assumed; the team's order handling and payment terms contracts stand | Stops and raises the open question (entry, open questions 1 and 2) |
| *Proposed.* A customer that trade screening has not cleared is to be billed | `mgmt.undecided.screening-handover-not-agreed` | Nothing is assumed about the screening result | Stops and raises the open question (entry, open question 3) |
| *Proposed.* It must be known when a fee falls due, what an invoice contains or how a part-period fee is worked out, and the plan's rules do not say | `mgmt.undecided.invoice-content-and-timing-not-defined` | Nothing is invoiced on an assumed rule | Stops and raises the open question (entry, open question 5) |
| *Proposed.* A fee is in a currency other than the US dollar | `mgmt.undecided.billing-in-another-currency` | Open | Stops and raises the open question (entry, open question 7) |
| *Proposed.* A billing record is asked for and the subscription has none | `mgmt.not-found.billing-record-not-found` | Nothing is returned | Checks which subscription is meant |

## Rules enforced

- `mgmt:catalog/policy/billing-and-collection-through-the-standard-billing-service`: guarantees 2 to 5 and the three `not-permitted` errors.
- `pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment`: precondition 2 and guarantee 4.
- `pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit`: guarantee 3 (prices and plans are the team's).
- Guarantee 1 rests on the decided scenario "A subscription fee is invoiced and collected through the standard billing service"; the mode (graph: "run on the billing service's rules with no judgement per case") is a candidate, not a rule.

## Related capabilities

Edges to other capabilities of the journey *Self-service sign-up to an active subscription* (`pt:journey/self-service-subscription`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Billing operations | requires | Subscription order handling (`pt:capability/subscription-order-handling`) | Precondition 1 holds only because order handling lets the subscription's billing data reach central billing (its guarantee 5) |
| Billing operations | requires | Subscription payment terms (`pt:capability/payment-terms-and-service-suspension`) | Precondition 2 holds only because that capability sets the subscription up for card on file or prepayment (its guarantee 1) |
| Billing operations | requires | Billing service configuration (`pt:capability/billing-service-configuration`) | Precondition 3: the plan and price billed are the ones set up in the billing service (stage 1) |
| Sanctions and export screening (`mgmt:capability/sanctions-and-export-screening`) | precedes | Billing operations | Order only: stage 2 before stage 3. Whether billing waits for the result is open (entry, open question 3) |
| Billing operations | precedes | Customer contract register (`pt:capability/customer-contract-register`) | Order only: stage 3 before stage 4 |

## Links

- Capability entry: [`../capabilities/billing-operations.md`](../capabilities/billing-operations.md)
- Specification: [`../specifications/billing-operations.feature`](../specifications/billing-operations.feature)
- Rules: [`../policies/billing-and-collection-through-the-standard-billing-service.md`](../policies/billing-and-collection-through-the-standard-billing-service.md), [`subscription-fees-by-card-on-file-or-prepayment`](../../../product-team/knowledge-catalog/policies/subscription-fees-by-card-on-file-or-prepayment.md) (Product Team)
- Decisions: Management domain map, Decisions from review, "Who decides customer credit and what happens on non-payment?", "Is the standard billing service part of the finance system?", "Who stops and resumes service on non-payment, and who tells the customer?"
- Cross-domain contracts it relies on: [`pricing-subscriptions-to-revenue-collection-billing-operations-billing-data`](../../../product-team/knowledge-catalog/contracts/pricing-subscriptions-to-revenue-collection-billing-operations-billing-data.md) (Product Team's; it names no Management-side capability contract yet: this is it). Exposed by this capability: [`revenue-collection-billing-operations-to-business-analytics-billing-and-revenue-data`](revenue-collection-billing-operations-to-business-analytics-billing-and-revenue-data.md) (pt3-048 row; fourth open register, pt4-028, with P-19 on card data), sent by the operation `hand-over-billing-and-revenue-data`, which rests on guarantee 6 (billing records nothing in the books).

## Open questions

1. What billing does when a self-service order and payment method are taken, and whether activation waits for the first collected fee (entry, open questions 1 and 2). Activation itself is the Product Team's Pricing & subscriptions, and billing runs in-house on a bought service (Finance & Investor Relations 5). The edge to order handling is `requires` one way; if activation waits on a collected payment the two depend on each other and the order must be decided.
2. Whether billing waits for the trade screening result (entry, open question 3): no precondition is claimed.
3. *Settled* (Go-to-Market 5): the team agrees and publishes its prices and plans in Pricing & subscriptions and hands them over; Revenue collection & billing operations configures them in the billing service as a service, without re-checking the price (entry, open question 4). Go-to-Market 4 also settles that a self-service first fee by card or prepayment runs with no person present, so invoicing and collection of it are unattended. Conflict 15 (confirmed 9 December 2026) confirms this and names Shared Operations 15: a person confirms any irreversible or outward effect beyond a customer-started first fee within the approved offering; a cap on unattended amounts is optional, no figure given. *Superseded in part* (The Board, P-30, third open register, 10 December 2026, draft): the cap is the highest first-period price in the approved offering, with no fixed dollar figure; above it a person decides.
4. When fees fall due and what an invoice contains (entry, open question 5).
5. Whether the team may read the billing record of its customers (entry, open question 6): the readiness and record queries are open to the team's roles only as a question.
6. Where payment details are held and which security and privacy policy binds billing data (entry, Personal data).
7. The Product Team's cross-domain contract asks (its open question 3) whether billing data crosses from the team at all or sits from the start in the billing service central billing configures. Not resolved here.
