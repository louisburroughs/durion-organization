---
id: mgmt:catalog/contract/non-payment-service-stop
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: mgmt:capability/non-payment-service-stop
graph_nodes: [mgmt:capability/non-payment-service-stop]
sources:
  - mgmt:catalog/capability/non-payment-service-stop
  - mgmt:catalog/specification/non-payment-service-stop
  - mgmt:catalog/policy/non-payment-stops-service-in-central-billing
  - mgmt:catalog/policy/billing-and-collection-through-the-standard-billing-service
  - pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment
  - mgmt:catalog/contract/overdue-payment-follow-up
  - mgmt:catalog/contract/billing-operations
  - mgmt:catalog/contract/revenue-collection-billing-operations-to-customer-support-stopped-service-status
  - pt:catalog/contract/payment-terms-and-service-suspension
  - pt:catalog/contract/account-health-monitoring
  - pt:catalog/contract/customer-off-boarding
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
---

# Non-payment service stop: capability contract

Promises the corporation, the customer and the Product Team that a subscription still unpaid after follow-up has its service stopped by the same rule for every customer, that service is resumed once the overdue fee is collected and never before, that the customer is told mostly in-app, and that the team can see the status without acting on it. Written for `mgmt:journey/non-payment-stop-and-resume`, stages 3 and 5. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The follow-up outcome | That follow-up of a failed payment ended without the overdue fee being paid | Revenue collection & billing operations (failed payment follow-up; same subdomain) | yes where the customer is a person | for a stop |
| The collected payment | That the overdue fee of a stopped subscription has been collected (Management glossary, "Collected payment") | Revenue collection & billing operations (billing operations or failed payment follow-up; same subdomain) | as above | for a resumption |
| The billing record of the subscription | What has been invoiced, collected or failed on it (billing operations contract, Outputs) | Revenue collection & billing operations (held in the standard billing service) | as above | always |
| The confirmation that the stop or resumption took effect | That the product's embedded billing integration applied it. *Proposed:* shape only; the graph relates the capability to DevOps for "the billing integration through which service is stopped and resumed" | Open: no context-map row carries it from the product | Open | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The stop or the resumption of service | That a customer's service was stopped, or resumed, for non-payment | The product, through its embedded billing integration. Open: no context-map row carries it (open question 3) | as above |
| The notice to the customer | That service has stopped, or resumed, for non-payment; mostly in-app. Content open (entry, open question 4) | External party: customers | as above |
| The stopped-service status | That a customer's service was stopped or resumed for non-payment, for the team to see (Product Team glossary, "Stopped-service status") | Customer support (Product Team), over the cross-domain contract for the row "Status of service stopped or resumed for non-payment, for the team to see" | yes where the customer is a person |

## Preconditions

1. For a stop: failed payment follow-up has ended without the overdue fee being paid (`mgmt:capability/overdue-payment-follow-up`, guarantee 3; scenario "Service is stopped when a failed payment is still unpaid after follow-up", Given).
2. For a resumption: the subscription's service is stopped for non-payment and the overdue fee has been collected (scenario "Service is resumed once payment is received", Given and When).
3. The product runs the standard billing service embedded in it, through which service is stopped and resumed (billing policy, point 2; graph edge to DevOps).

## Guarantees

1. A subscription still unpaid when follow-up ends has its service stopped ("Service is stopped when a failed payment is still unpaid after follow-up"; non-payment policy, points 1 and 2).
2. The customer is told, mostly in-app, when service stops and when it resumes ("Service is stopped ..." and "Service is resumed once payment is received"; policy, point 3).
3. Every stop and every resumption is there for the Product Team to see as the stopped-service status ("Service is stopped ..." and "Service is resumed ..."; policy, point 4; context-map row).
4. Service is resumed once the overdue fee is collected, and never before: no credit is given and no later payment is agreed to resume it ("Service is resumed once payment is received"; "Service is not resumed without payment"; billing policy, point 4).
5. Stopping and resuming follow the same rule for every customer; the Product Team neither stops nor resumes service nor tells the customer ("The stop is not a case-by-case decision and the Product Team does not act on it"; policy, points 1 and 4).
6. Nothing here ends a subscription or off-boards a customer, and no stopped subscription is passed to off-boarding on an assumed period (entry, Exceptions; no scenario).

## Error behaviour

Codes marked *new* are proposed in this run's notes. No scenario covers the `undecided`, `not-found` and `provider-unavailable` ones.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A stop is asked for while follow-up of the failed payment has not ended | `mgmt.not-ready.failed-payment-follow-up-not-ended` (*new*) | Service is not stopped | Waits for failed payment follow-up to end |
| Resumption is asked for before the overdue fee is collected | `mgmt.not-ready.overdue-fee-not-collected` (*new*) | Service stays stopped; no credit is given (guarantee 4) | The customer pays by card on file or prepayment |
| An exception for one customer is asked for: a stop held back, or service resumed without payment | `mgmt.not-permitted.case-by-case-non-payment-exception` (*new*) | Nothing changes (guarantee 5) | None; the rule applies |
| Payment later, on credit, is asked for to resume service | `mgmt.not-permitted.customer-credit-in-billing` (existing) | No credit is given (guarantee 4) | Offers card on file or prepayment |
| The product's embedded billing integration does not apply the stop or the resumption | `mgmt.provider-unavailable.stop-or-resumption-not-applied` (*new*) | Nothing is reported to the customer or the team as stopped or resumed that has not taken effect | Applies it again; raises it with the product's DevOps (Open: no row carries it) |
| The status of a subscription is asked for and it has never been stopped for non-payment | `mgmt.not-found.stopped-service-status-not-found` (*new*) | Nothing is returned | Checks which customer account is meant |
| It must be known how this capability and the Product Team's subscription payment terms divide the work | `mgmt.undecided.service-stop-split-with-payment-terms` (*new*) | The Product Team still does not act on non-payment (guarantee 5) | Stops and raises the open question (entry, open question 1) |
| A stopped subscription is to end and pass to off-boarding | `mgmt.undecided.stopped-subscription-end-not-defined` (*new*) | Nothing is ended or passed on (guarantee 6) | Stops and raises the open question (entry, open question 2) |
| It must be known what a stop withholds from the customer | `mgmt.undecided.what-a-stop-withholds` (*new*) | Nothing is withheld beyond what is decided | Stops and raises the open question (entry, open question 3) |
| A notice is to be sent and its content, or the channel beside in-app, is not defined | `mgmt.undecided.non-payment-notice-not-defined` (*new*) | No notice is sent on assumed content | Stops and raises the open question (entry, open question 4) |

## Rules enforced

- `mgmt:catalog/policy/non-payment-stops-service-in-central-billing`: guarantees 1, 2, 3 and 5, and the case-by-case error.
- `mgmt:catalog/policy/billing-and-collection-through-the-standard-billing-service`: precondition 3 (point 2) and guarantee 4 (point 4).
- `pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment`: guarantees 4 and 5.

## Related capabilities

Edges to other capabilities of the journey *Stopping and resuming service for non-payment* (`mgmt:journey/non-payment-stop-and-resume`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Non-payment service stop | requires | Failed payment follow-up (`mgmt:capability/overdue-payment-follow-up`) | Precondition 1 holds only because follow-up ended unpaid (its guarantee 3) |
| Non-payment service stop | precedes | Account health monitoring (`pt:capability/account-health-monitoring`) | Order only: a stop is visible in account health only after it is made (stage 3 before stage 4; that contract's guarantee 4) |
| Non-payment service stop | parallel_with | Central revenue collection (`mgmt:capability/central-revenue-collection`) | Stage 5: once the overdue fee is collected, the resumption and the attribution of the payment to the earning team both follow; neither needs the other's result |

No edge is claimed to `pt:capability/payment-terms-and-service-suspension` (how the two divide is open), to `pt:capability/customer-off-boarding` (when a stopped subscription passes to it is open) or to `pt:capability/stopped-service-customer-handling` (its contract is written in the same run by `pt-customer-experience`).

## Links

- Capability entry: [`../capabilities/non-payment-service-stop.md`](../capabilities/non-payment-service-stop.md)
- Specification: [`../specifications/non-payment-service-stop.feature`](../specifications/non-payment-service-stop.feature)
- Rules: [`../policies/non-payment-stops-service-in-central-billing.md`](../policies/non-payment-stops-service-in-central-billing.md), [`../policies/billing-and-collection-through-the-standard-billing-service.md`](../policies/billing-and-collection-through-the-standard-billing-service.md), [`subscription-fees-by-card-on-file-or-prepayment`](../../../product-team/knowledge-catalog/policies/subscription-fees-by-card-on-file-or-prepayment.md) (Product Team)
- Decisions: Management domain map, Decisions from review, "Who decides customer credit and what happens on non-payment?", "Who stops and resumes service on non-payment, and who tells the customer?", "Which subdomains hold customer off-boarding in each team?"
- Cross-domain contracts it relies on: [`revenue-collection-billing-operations-to-customer-support-stopped-service-status`](revenue-collection-billing-operations-to-customer-support-stopped-service-status.md) (written with this contract).

## Open questions

1. The split with the Product Team's subscription payment terms (entry, open question 1). Needs agreement from `pt-go-to-market`.
2. When a stopped subscription ends and passes to off-boarding, and on whose call (entry, open question 2). Guarantee 6 holds until it is decided. Needs agreement from `pt-customer-experience`.
3. How the stop and the resumption reach the product, and how their taking effect comes back: the graph relates the capability to DevOps, and no context-map row carries it (the output and the input are open).
4. What a stop withholds and what the notice says (entry, open questions 3 and 4).
5. Where the team reads the status: Customer support (context-map row) or also Customer success & accounts (graph; Product Team account health contract).
