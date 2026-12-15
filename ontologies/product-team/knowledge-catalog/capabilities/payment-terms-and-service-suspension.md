---
id: pt:catalog/capability/payment-terms-and-service-suspension
status: accepted
steward: pt:role/pricing-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/payment-terms-and-service-suspension]
sources:
  - ontologies/product-team/domain-models/domain-map.md (Go-to-Market; Decisions from review, customer credit, non-payment)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 5)
---

# Subscription payment terms

Sets up each subscription to be paid by card on file or prepayment, leaving the stopping and resuming of service on non-payment to central billing. (Graph description; candidate capability, `props.basis: proposal`. The graph id still ends in `payment-terms-and-service-suspension`; the label is "Subscription payment terms".)

## Where it sits

Pricing & subscriptions subdomain, Go-to-Market domain, Product Team. (A subdomain says where the responsibility lives; it does not act.) Collecting the payments, setting the stop or resumption of service on non-payment and telling the customer sit in Revenue collection & billing operations (Management Team); the product's billing integration applies the stop or resumption automatically and reports back; activating a subscription sits in Pricing & subscriptions (Subscription order handling) (steward survey, Finance & Investor Relations 5). This capability sets up payment terms only; it suspends nothing. The embedded billing integration it works through is run in DevOps.

## Roles

- Accountable: Pricing steward (`pt:role/pricing-steward`).
- Contributing: Delivery engineer (`pt:role/delivery-engineer`): "Payment method setup in the embedded billing integration".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic. Provider: in-house, on a bought billing service (steward survey, Go-to-Market 4). Reason given in the graph: card on file or prepayment is a fixed setting applied to each subscription by the billing service. A self-service first fee by card or prepayment runs with no person from Durion present (Go-to-Market 4).

## Starts when

A subscription order has been taken on a signed contract in the register, or on a self-service sign-up: payment terms are set after the order is taken and before activation (steward survey, Go-to-Market 3; *Winning a customer*, stage 7, "Activation of the subscription"; *Self-service sign-up to an active subscription*, stage 3, "Taking of the order and payment method").

## Ends when

The subscription is set up to be paid by card on file or by prepayment. From then on, collection and any stopping or resuming of service are central billing's; the team sees the status.

## Exceptions

Settled by a recorded decision ([policy](../policies/subscription-fees-by-card-on-file-or-prepayment.md)):

- A customer asks to pay on credit: no customer credit is set up.
- Service is to be stopped or resumed for non-payment, or the customer told: not done here. Revenue collection & billing operations does all of it; the Product Team does not act but can see what has happened.
- A customer gives no payment method, or the one given cannot be used: the subscription is not activated; the order stays taken and not active, and Customer success & accounts is told (steward survey, Go-to-Market 3; carried out in [Subscription order handling](subscription-order-handling.md)).

Not settled; each is an open question:

- A customer changes its payment method later.

## Rules it depends on

- [Subscription fees are paid by card on file or prepayment; non-payment stops service, and central billing does the stopping](../policies/subscription-fees-by-card-on-file-or-prepayment.md) (Product Team, draft).

## Used by

- `pt:journey/lead-to-signed-contract` (*Winning a customer*), stage 7, "Activation of the subscription".
- Product Team journey map: *Self-service sign-up to an active subscription*, stage 3; the Customer Experience journey that starts with "Visibility of the stopped-service status" (stage 1).
- Management journey map: the non-payment journey, stage 3, "Stop of service and in-app notice to the customer", with the gap that this capability sits in the Product Team graph although the stop is done in Revenue collection & billing operations.

## Specification

[`../specifications/payment-terms-and-service-suspension.feature`](../specifications/payment-terms-and-service-suspension.feature)

## Contract

[`../contracts/payment-terms-and-service-suspension.md`](../contracts/payment-terms-and-service-suspension.md) (draft)

## Open questions

1. Settled (steward survey, Finance & Investor Relations 5): The stop or resumption is set in Revenue collection & billing operations, the product's billing integration applies it automatically and reports back, and subscriptions are activated in Pricing & subscriptions. This capability is the setting-up of payment terms and the team's view of the status only; it does no service suspension. The graph id still names suspension; ids are stable.
2. Where the team sees the status: the context-map row lands in Customer support; the graph relates this capability to Customer support and to Customer success & accounts. No row lands in Pricing & subscriptions or Customer success & accounts.
3. Settled (steward survey, Go-to-Market 3): no subscription is active without a usable payment method; the order stays taken and not active. A later change of payment method is still open.
4. A customer's payment method is financial data and, for a person, personal data. Where it is held (the billing service provider, an external party) and what law and standards apply to taking and keeping it (US federal and the customers' states, which are not listed; then Canada) are not in the RAG. No rule is stated.
5. The capability's slug no longer matches its label; ids are stable, so only the label changed.
