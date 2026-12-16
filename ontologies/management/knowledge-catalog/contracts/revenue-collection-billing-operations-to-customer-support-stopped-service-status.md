---
id: mgmt:catalog/contract/revenue-collection-billing-operations-to-customer-support-stopped-service-status
status: accepted
steward: mgmt:role/billing-operations-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/revenue-collection-billing-operations
  to: pt:subdomain/customer-support
  carries: "Status of service stopped or resumed for non-payment, for the team to see"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/revenue-collection-billing-operations
  - pt:subdomain/customer-support
  - mgmt:capability/non-payment-service-stop
sources:
  - ontologies/management/domain-models/context-map.md (section 3, Other Durion teams, Product Teams and Revenue collection & billing operations)
  - ontologies/product-team/domain-models/context-map.md (Management Team, Customer support row)
  - ontologies/management/domain-models/domain-map.md (Decisions from review, "Who stops and resumes service on non-payment, and who tells the customer?")
  - ontologies/product-team/knowledge-catalog/glossary.md (Stopped-service status)
  - mgmt:catalog/capability/non-payment-service-stop
  - mgmt:catalog/specification/non-payment-service-stop
  - mgmt:catalog/contract/non-payment-service-stop
  - mgmt:catalog/policy/non-payment-stops-service-in-central-billing
  - pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment
  - pt:catalog/contract/payment-terms-and-service-suspension
  - pt:catalog/contract/account-health-monitoring
---

# Status of service stopped or resumed for non-payment: cross-domain contract

Promises a Product Team that every stop and every resumption of a customer's service for non-payment is there for it to see, so that it knows what has happened to its customers. The team sees; it does not act on non-payment, and nothing on this link asks it to.

## Context-map link realized

| Team | Subdomain | What flows | Direction |
| --- | --- | --- | --- |
| Product Teams | Revenue collection & billing operations | Status of service stopped or resumed for non-payment, for the team to see | Out to the team |

Shown in [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 3) and in [`ontologies/product-team/domain-models/context-map.md`](../../../product-team/domain-models/context-map.md), which names the receiving subdomain: "Customer support | Status of service stopped or resumed for non-payment, for the team to see | Into the Product Team". The two maps word what flows the same way. The Management graph also relates the capability to Customer success & accounts ("visibility of which customer accounts are stopped and resumed"); no context-map row carries the status there (open question 1).

## Owner

Revenue collection & billing operations subdomain, Finance & Investor Relations domain, Management Team. It owns the stop, the resumption and their status (Decisions from review, "Who stops and resumes service on non-payment, and who tells the customer?"). Customer support (Product Team) is its customer. A subdomain says where the responsibility lives; the accountable role is a separate question.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The stopped-service status | That a customer's service was stopped, or resumed, for non-payment, or that the customer has paid and resumption is pending ("paid, resumption pending"; Management steward survey, Finance & Investor Relations 6; Product Team glossary, "Stopped-service status") | yes where the customer is a person; it names the team's own customer account | When service is stopped or resumed (non-payment service stop contract, guarantee 3) |
| *Proposed.* Why service stopped and what restores it | That the overdue fee was not paid, and that collecting it resumes service. *Proposed:* shape only, drawn from the capability's guarantees 1 and 4 | as above | Open: whether this is part of the status (open question 2) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing is required from the Product Team on this link | The row is one-way | no | n/a |

## Permitted interactions

Kind of interface: an agreed message, published by the owner for the team to read. It is not an approval gate and asks nothing of the team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Revenue collection & billing operations | Stop and resume service for non-payment, tell the customer, and publish the status to the team | Leave a stop or a resumption unreported to the team; ask the team to approve or act on a stop |
| Customer support (Product Team) | See the status of its own customers; use it to answer a customer who asks | Stop or resume service for non-payment, tell the customer of a stop in central billing's place, or change the status (Product Team policy, points 3 and 4) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Stopped-service status | Product Team | Defined in the Product Team glossary only; proposed for the Management glossary with the same meaning (run notes) |
| Failed payment | Management | Why a stop is made |
| Card on file; Prepayment | Product Team | What restores service is payment by one of them |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* The team asks for the status of a customer account that has never been stopped for non-payment | `mgmt.not-found.stopped-service-status-not-found` | Checks which account is meant |
| The team is asked, or offers, to stop or resume service or to tell the customer | `pt.not-permitted.service-stop-sits-in-central-billing` | Leaves it to Revenue collection & billing operations and reads the status |
| A stop or resumption did not take effect in the product | `mgmt.provider-unavailable.stop-or-resumption-not-applied` | Nothing is shown as stopped or resumed until it has taken effect |

## Links

- Capability contracts on each side: Revenue collection & billing operations: [`non-payment-service-stop`](non-payment-service-stop.md). Product Team: [`payment-terms-and-service-suspension`](../../../product-team/knowledge-catalog/contracts/payment-terms-and-service-suspension.md) and [`account-health-monitoring`](../../../product-team/knowledge-catalog/contracts/account-health-monitoring.md) read the status, and [`stopped-service-customer-handling`](../../../product-team/knowledge-catalog/contracts/stopped-service-customer-handling.md) reads the status to answer customers.
- Specifications: [`../specifications/non-payment-service-stop.feature`](../specifications/non-payment-service-stop.feature)
- Rules: [`../policies/non-payment-stops-service-in-central-billing.md`](../policies/non-payment-stops-service-in-central-billing.md), [`subscription-fees-by-card-on-file-or-prepayment`](../../../product-team/knowledge-catalog/policies/subscription-fees-by-card-on-file-or-prepayment.md) (Product Team)
- Decisions: Management and Product Team domain maps, Decisions from review, "Who stops and resumes service on non-payment, and who tells the customer?"

## Open questions

1. Where in the Product Team the status lands: Customer support (both context maps) or also Customer success & accounts (Management graph; the Product Team's account health contract reads it there). Settled on the Product Team side: the status lands in Customer support, which tells Customer success & accounts within the Customer Experience domain (`pt:journey/stopped-service-enquiry`, stage 3).
2. What the status carries beside stopped, resumed and, for a paid-but-not-resumed customer, "paid, resumption pending" (Finance & Investor Relations 6): why, since when, and what restores it. The Product Team's stopped-service enquiry journey points customers "to what restores it".
3. Whether the status also says that a stopped subscription has passed to off-boarding (gap in `mgmt:journey/non-payment-stop-and-resume`, stage 5) (the hand-over itself is decided: Finance & Investor Relations 6).
4. How soon after a stop or resumption the status is there, and how long it is kept.
