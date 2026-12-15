---
id: pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment
status: accepted
steward: pt:role/pricing-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [pt:capability/payment-terms-and-service-suspension, pt:subdomain/pricing-subscriptions]
rule_kind: application-policy
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
---

# Subscription fees are paid by card on file or prepayment; non-payment stops service, and central billing does the stopping

## Statement

1. Customers pay subscription fees by card on file or prepayment. There is no customer credit.
2. Non-payment stops service. Neither customer credit nor what happens on non-payment is a case-by-case decision.
3. Stopping and resuming service on non-payment, and telling the customer, are done in Revenue collection & billing operations (Management Team); the process is mostly automated and the customer is told mostly in-app.
4. The Product Team does not act on non-payment, but can see what has happened to its customers.

## Where it comes from

- Product Team domain map, Decisions from review: "Who decides customer credit and what happens on non-payment? Neither is a case-by-case decision. Customers pay subscription fees by **card on file or prepayment**, so there is no customer credit, and **non-payment stops service**." (`ontologies/product-team/domain-models/domain-map.md`)
- Same table: "Who stops and resumes service on non-payment, and who tells the customer? The process is mostly automated and **Revenue collection & billing operations** does all of it, including telling the customer, mostly in-app. The Product Team does not act but can see what has happened to its customers."
- Context maps: "Customer support | Status of service stopped or resumed for non-payment, for the team to see | Into the Product Team" (Product Team); "Product Teams | Revenue collection & billing operations | Status of service stopped or resumed for non-payment, for the team to see | Out to the team" (Management).
- The graph places the team's part as the candidate capability `pt:capability/payment-terms-and-service-suspension` (label "Subscription payment terms").

## Standing of this entry

A policy, not an invariant: Durion's choice of how customers pay and where the stopping of service sits, recorded in a domain map that is itself `status: draft`. A later decision could change it. It states no law.

## What this entry does not say

- When a payment counts as missed, how long before service stops, or what resumes it. Those sit with Revenue collection & billing operations.
- What law applies to taking and keeping a customer's payment method, to renewing a subscription automatically or to stopping a service (US federal and the customers' states, which are not listed; then Canada). None is in the RAG.
- Whether a customer under a negotiated contract may be invoiced: by point 1, no.

## Governs

- [`../capabilities/payment-terms-and-service-suspension.md`](../capabilities/payment-terms-and-service-suspension.md)
- Used by [`../capabilities/customer-terms-negotiation.md`](../capabilities/customer-terms-negotiation.md) (no customer credit is agreed) and [`../capabilities/subscription-order-handling.md`](../capabilities/subscription-order-handling.md).
