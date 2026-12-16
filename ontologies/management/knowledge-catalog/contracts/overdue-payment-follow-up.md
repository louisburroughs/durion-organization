---
id: mgmt:catalog/contract/overdue-payment-follow-up
status: accepted
steward: mgmt:role/billing-operations-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/overdue-payment-follow-up
graph_nodes: [mgmt:capability/overdue-payment-follow-up]
sources:
  - mgmt:catalog/capability/overdue-payment-follow-up
  - mgmt:catalog/specification/overdue-payment-follow-up
  - mgmt:catalog/policy/non-payment-stops-service-in-central-billing
  - mgmt:catalog/policy/billing-and-collection-through-the-standard-billing-service
  - pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment
  - mgmt:catalog/contract/billing-operations
  - mgmt:catalog/contract/central-revenue-collection
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
---

# Failed payment follow-up: capability contract

Promises the corporation and the earning Product Team that every failed card payment or exhausted prepayment is followed up, by the same rule for every customer and never by giving credit, until the fee is collected or follow-up ends and the failed payment passes to the non-payment service stop. Written for `mgmt:journey/non-payment-stop-and-resume`, stage 2. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The failed payment | That a card payment failed or a prepayment is exhausted when a fee was collected (Management glossary, "Failed payment") | Revenue collection & billing operations (billing operations; same subdomain) | yes where the customer is a person | always |
| The billing record of the subscription | What has been invoiced, collected or failed on it (billing operations contract, Outputs) | Revenue collection & billing operations (held in the standard billing service) | as above | always |
| The result of a retry | That the retried card payment or draw-down was collected or failed (context map: "Invoicing, card payments, sales tax") | Billing service provider (external party, through an anti-corruption layer) | as above | when a retry is made |
| *Proposed.* The retry schedule | How many retries, and when. Open: not decided (journey gap, stage 2) | Open | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The collected payment | That the overdue fee was collected on follow-up (Management glossary, "Collected payment") | Revenue collection & billing operations (central revenue collection; same subdomain) | yes where the customer is a person |
| The follow-up outcome | Paid, or follow-up ended unpaid. *Proposed:* shape only | Revenue collection & billing operations (non-payment service stop; same subdomain) | as above |
| *Proposed.* A payment reminder to the customer | Open: whether one is sent, how and when (entry, open question 3) | External party: customers | as above |

## Preconditions

1. Billing operations has detected the failed payment and passed it on for follow-up (`mgmt:capability/billing-operations`, guarantee 4; scenario "A failed payment is followed up until it is paid", Given).
2. The subscription is set up to be paid by card on file or by prepayment (`pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment`, point 1; scenario "No credit is given while a payment is followed up").

## Guarantees

1. A failed payment is followed up until the overdue fee is collected or follow-up ends; when it is collected, follow-up ends and the collected payment is passed to central revenue collection ("A failed payment is followed up until it is paid").
2. No customer credit is given and no later payment is agreed during follow-up ("No credit is given while a payment is followed up"; policy, point 4 of the billing policy).
3. A fee still unpaid when follow-up ends is passed to the non-payment service stop; follow-up itself stops no service and tells the customer of no stop ("A payment still unpaid when follow-up ends goes to the service stop"; non-payment policy, points 1 to 3).
4. Follow-up runs by the same rule for every customer, and the Product Team takes no part in it ("Follow-up is not a case-by-case decision"; non-payment policy, points 1 and 4).
5. *Proposed.* Nothing is treated as collected that the billing service provider has not reported as collected (entry, How it is done; no scenario).

## Error behaviour

Codes marked *new* are proposed in this run's notes. No scenario covers the `undecided`, `not-found` and `provider-unavailable` ones.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A retry fails | `mgmt.declined.payment-not-collected` (existing) | The fee is not treated as collected and no credit is given (guarantees 2 and 5) | *Proposed:* Follow-up continues, or ends as the schedule says (Open) |
| The subscription has no card on file and no prepayment to draw on | `mgmt.not-ready.no-payment-method-for-billing` (existing) | Nothing is charged; no credit is given (guarantee 2) | The customer gives a card or a prepayment through the product |
| Payment later, on credit, is asked for | `mgmt.not-permitted.customer-credit-in-billing` (existing) | No credit is given (guarantee 2) | Offers card on file or prepayment |
| An exception for one customer is asked for, to hold back or extend follow-up | `mgmt.not-permitted.case-by-case-non-payment-exception` (*new*) | Follow-up runs as for every customer (guarantee 4) | None; the rule applies |
| *Proposed.* The billing service provider does not complete a retry | `mgmt.provider-unavailable.billing-run-not-completed` (existing) | Nothing is treated as collected (guarantee 5) | Runs it again; raises it through billing provider management |
| *Proposed.* A failed payment is asked for and none is being followed up for that subscription | `mgmt.not-found.failed-payment-not-found` (*new*) | Nothing is returned or changed | Checks which subscription is meant |
| *Proposed.* A retry is to be made, or follow-up to end, and the number and timing of retries are not decided | `mgmt.undecided.payment-retry-schedule-not-defined` (*new*) | No retry is made and no follow-up ended on an assumed schedule | Stops and raises the open question (entry, open question 1) |
| *Proposed.* A follow-up is to end as resolved other than by payment | `mgmt.undecided.failed-payment-resolution-not-defined` (*new*) | Nothing is closed on an assumed resolution | Stops and raises the open question (entry, open question 2) |
| *Proposed.* A reminder is to be sent to the customer during follow-up | `mgmt.undecided.payment-reminder-not-defined` (*new*) | No reminder is sent on assumed content or timing | Stops and raises the open question (entry, open question 3) |
| *Proposed.* A customer's payment question is to be answered by AI and its limits are not defined | `mgmt.undecided.payment-question-answer-limits` (*new*) | No answer is given on assumed limits | Stops and raises the open question (entry, open question 4) |

## Rules enforced

- `mgmt:catalog/policy/non-payment-stops-service-in-central-billing`: guarantees 3 and 4, and the case-by-case error.
- `mgmt:catalog/policy/billing-and-collection-through-the-standard-billing-service`: guarantee 2 (point 4) and guarantee 5.
- `pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment`: precondition 2 and guarantee 2.

## Related capabilities

Edges to other capabilities of the journey *Stopping and resuming service for non-payment* (`mgmt:journey/non-payment-stop-and-resume`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Failed payment follow-up | requires | Billing operations (`mgmt:capability/billing-operations`) | Precondition 1 holds only because billing operations detects the failed payment and passes it on (its guarantee 4) |
| Non-payment service stop (`mgmt:capability/non-payment-service-stop`) | requires | Failed payment follow-up | The stop's precondition 1 holds only because follow-up ended unpaid (guarantee 3) |

## Links

- Capability entry: [`../capabilities/overdue-payment-follow-up.md`](../capabilities/overdue-payment-follow-up.md)
- Specification: [`../specifications/overdue-payment-follow-up.feature`](../specifications/overdue-payment-follow-up.feature)
- Rules: [`../policies/non-payment-stops-service-in-central-billing.md`](../policies/non-payment-stops-service-in-central-billing.md), [`../policies/billing-and-collection-through-the-standard-billing-service.md`](../policies/billing-and-collection-through-the-standard-billing-service.md), [`subscription-fees-by-card-on-file-or-prepayment`](../../../product-team/knowledge-catalog/policies/subscription-fees-by-card-on-file-or-prepayment.md) (Product Team)
- Decisions: Management domain map, Decisions from review, "Who decides customer credit and what happens on non-payment?", "Who stops and resumes service on non-payment, and who tells the customer?"
- Cross-domain contracts it relies on: none.

## Open questions

1. The retry schedule (entry, open question 1). Guarantee 1 has no end except payment until it is decided.
2. What "resolved" means beside paid (entry, open question 2).
3. Reminders to the customer during follow-up (entry, open question 3): the output is listed and open.
4. The limits on AI answers to payment questions and how they divide from the Product Team's stopped-service customer handling (entry, open question 4). Needs agreement from `pt-customer-experience`.
