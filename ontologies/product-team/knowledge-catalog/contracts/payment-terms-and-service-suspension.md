---
id: pt:catalog/contract/payment-terms-and-service-suspension
status: accepted
steward: pt:role/pricing-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/payment-terms-and-service-suspension
graph_nodes: [pt:capability/payment-terms-and-service-suspension]
sources:
  - pt:catalog/capability/payment-terms-and-service-suspension
  - pt:catalog/specification/payment-terms-and-service-suspension
  - pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 3)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 5)
---

# Subscription payment terms: capability contract

Promises the corporation that every subscription is set up to be paid by card on file or prepayment and never on credit, and promises the customer and central billing that the Product Team does not stop or resume service for non-payment. It states no law. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The subscription order | Which subscription the terms are for | Pricing & subscriptions (Subscription order handling) | no | always |
| The way of paying | Card on file or prepayment, and that the customer has given what it needs. Never the payment details themselves | External party: customers, through the embedded billing integration | *Proposed:* Open: the payment details are financial data, and personal data where the customer is a person; where they are held is open (entry, open question 4) | always |
| The status of service for non-payment | That service was stopped or resumed for a customer | Revenue collection & billing operations (Management Team); the context-map row lands in Customer support | no | to show the status |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The subscription's payment terms | That the subscription is to be paid by card on file, or by prepayment | Pricing & subscriptions (Subscription order handling) | no |
| The status of service for non-payment, as central billing reports it | Stopped or resumed | Customer support (context-map row). *Proposed:* Open: Customer success & accounts (graph only) | no |

## Preconditions

1. A subscription order has been taken (`pt:capability/subscription-order-handling`; scenario "A subscription is set up to be paid by card on file or prepayment").
2. The customer has given a card to keep on file or has chosen prepayment (same scenario).
3. The embedded billing integration is running (`pt:capability/billing-integration-operation`; graph: "running of the embedded billing integration").

## Guarantees

1. The subscription is set up to be paid by card on file or by prepayment ("A subscription is set up to be paid by card on file or prepayment").
2. No subscription is set up on customer credit ("No subscription is set up on credit").
3. This capability never stops or resumes service for non-payment and never tells the customer: the stop or resumption is set, and the customer told, in Revenue collection & billing operations, and the product's billing integration applies it automatically and reports back; activating a subscription is Subscription order handling's ("The team does not stop or resume service for non-payment"; steward survey, Finance & Investor Relations 5).
4. The status of service stopped or resumed for non-payment, as central billing reports it, can be seen by the team and is never changed here ("The team can see what has happened to its customer").

## Error behaviour

`pt.declined.customer-credit-not-agreed` exists; the other codes are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Payment terms are to be set up and no subscription order has been taken | `pt.not-ready.no-subscription-order` | Nothing is set up | Takes the order first (Subscription order handling) |
| The customer has given no card and chosen no prepayment, or what was given cannot be used | `pt.not-ready.payment-method-not-given` | No payment terms are set up; the order stays taken and not active, and Subscription order handling tells Customer success & accounts (steward survey, Go-to-Market 3) | Asks the customer for a card on file or prepayment |
| Payment on credit is asked for | `pt.declined.customer-credit-not-agreed` | No credit is set up (guarantee 2) | Offers card on file or prepayment |
| The team is asked to stop or resume service for non-payment, or to tell the customer | `pt.not-permitted.service-stop-sits-in-central-billing` | Nothing is stopped, resumed or sent here (guarantee 3) | It is done in Revenue collection & billing operations (Management Team); the team reads the status |
| *Proposed.* Payment terms, or a stopped-service status, are looked for and none is recorded | `pt.not-found.subscription-payment-terms-not-found` | Nothing is returned | Checks whether the order was taken |
| *Proposed.* The billing service cannot be reached | `pt.provider-unavailable.billing-service-not-reachable` | Nothing is set up or changed | Tries again; tells the Delivery engineer |

## Rules enforced

- `pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment`: guarantees 1 and 2 (points 1 and 2), guarantees 3 and 4 (points 3 and 4), and the declined and not-permitted errors.

## Related capabilities

Edges to capabilities of `pt:journey/lead-to-signed-contract`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Subscription payment terms | parallel_with | Subscription order handling (`pt:capability/subscription-order-handling`) | Both are stage 7: the terms are set up after the order is taken, and the order is activated only with them (that contract's guarantees 6 and 7; steward survey, Go-to-Market 3) |
| Subscription payment terms | requires | Billing integration operation (`pt:capability/billing-integration-operation`) | The terms are a setting in the billing service, reached through the embedded integration (precondition 3) |

## Links

- Capability entry: [`../capabilities/payment-terms-and-service-suspension.md`](../capabilities/payment-terms-and-service-suspension.md)
- Specification: [`../specifications/payment-terms-and-service-suspension.feature`](../specifications/payment-terms-and-service-suspension.feature)
- Rules: [`../policies/subscription-fees-by-card-on-file-or-prepayment.md`](../policies/subscription-fees-by-card-on-file-or-prepayment.md)
- Decisions: Product Team domain map, Decisions from review, "Who decides customer credit and what happens on non-payment?"; "Who stops and resumes service on non-payment, and who tells the customer?"; Product Team `decisions-steward-survey.md` (Go-to-Market 3); Management `decisions-steward-survey.md` (Finance & Investor Relations 5)
- Cross-domain contracts it relies on: none written. The status row ("Status of service stopped or resumed for non-payment, for the team to see") is owned on the Management side and lands in Customer support.

## Open questions

1. Settled (steward survey, Finance & Investor Relations 5): Revenue collection & billing operations sets the stop or resumption, the product's billing integration applies it and reports back, and Pricing & subscriptions activates subscriptions (guarantee 3). `pt.undecided.payment-terms-split-with-central-billing` is no longer used here.
2. Where the team reads the status (entry, open question 2). Needs agreement from `pt-customer-experience`. No code stands for it now; the read operation stays open on this point.
3. A later change of payment method (entry, open question 3). Settled (steward survey, Go-to-Market 3): with no usable method the order stays taken and not active.
4. Payment details: where held, and the law and standards that apply; no law is stated (entry, open question 4).
