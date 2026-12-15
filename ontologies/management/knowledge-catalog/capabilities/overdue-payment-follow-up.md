---
id: mgmt:catalog/capability/overdue-payment-follow-up
status: accepted
steward: mgmt:role/billing-operations-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/overdue-payment-follow-up]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Revenue collection & billing operations; Decisions from review, "Who decides customer credit and what happens on non-payment?", "Who stops and resumes service on non-payment, and who tells the customer?")
  - ontologies/management/domain-models/context-map.md (section 3, Customers and Billing service provider with Revenue collection & billing operations)
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/non-payment-stop-and-resume)
  - ontologies/management/knowledge-catalog/glossary.md (Failed payment; Collected payment)
  - mgmt:catalog/capability/billing-operations
  - mgmt:catalog/contract/billing-operations
  - mgmt:catalog/policy/billing-and-collection-through-the-standard-billing-service
  - mgmt:catalog/policy/non-payment-stops-service-in-central-billing
  - pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment
  - ontologies/management/knowledge-graph/graph.yaml (capability, role and journey)
---

# Failed payment follow-up

Follows up customers' failed card payments and exhausted prepayments until they are paid or resolved.

## Where it sits

Revenue collection & billing operations subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) It takes what [billing operations](billing-operations.md) leaves when a payment is not collected (its guarantee 4). A fee collected on follow-up goes on to [central revenue collection](central-revenue-collection.md); a fee still unpaid when follow-up ends goes on to the [non-payment service stop](non-payment-service-stop.md), which stops service and tells the customer. Both are in the same subdomain.

## Roles

- Accountable: Billing operations specialist (`mgmt:role/billing-operations-specialist`).
- Contributing: none named in the graph.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic, with AI-autonomous as a secondary mode. Provider: in-house. Reason given in the graph: retries and reminders follow a set schedule; AI answers customers' payment questions within limits, reviewed afterwards. The schedule and the limits are not defined (Open questions 1 and 3). The charge itself is made through the billing service provider, an external party (context map: "Invoicing, card payments, sales tax").

## Starts when

A customer's card payment fails or the prepayment runs out (trigger of `mgmt:journey/non-payment-stop-and-resume`), and billing operations has passed the failed payment on for follow-up (stage 1, "Detection of the failed payment"; billing operations contract, guarantee 4).

## Ends when

- The overdue fee is collected, and the collected payment goes to central revenue collection; or
- follow-up ends without the fee being paid, and the failed payment goes to the non-payment service stop (stage 2 to stage 3; policy, point 1).

When follow-up ends is not decided: "the number and timing of retries before service stops are not decided" (journey gap, stage 2). What other resolution the graph's "or resolved" covers is not stated (Open questions 2).

## Exceptions

Settled by a map, a decision or a catalog entry:

- No customer credit is given and no later payment is agreed while a fee is followed up: fees are paid by card on file or prepayment ([policy](../policies/billing-and-collection-through-the-standard-billing-service.md), point 4).
- Follow-up does not stop service and does not tell the customer of a stop: both are the non-payment service stop's ([policy](../policies/non-payment-stops-service-in-central-billing.md), points 2 and 3).
- What happens on non-payment is not a case-by-case decision (same policy, point 1).
- The Product Team does not follow up its customers' failed payments (same policy, point 4).

Not settled; each is an open question:

- How many retries, and when (Open questions 1).
- Whether, how and when the customer is reminded before service stops (Open questions 3).
- The customer removes the card on file, or gives a new one, during follow-up.
- The billing service provider does not complete a retry.
- What the AI may answer when a customer asks about a payment, and who reviews it (Open questions 4).

## Rules it depends on

- [Non-payment stops service, and Revenue collection & billing operations stops, resumes and tells the customer](../policies/non-payment-stops-service-in-central-billing.md) (Management Team, draft; written with this entry).
- [Billing runs through the one standard billing service and revenue is collected centrally](../policies/billing-and-collection-through-the-standard-billing-service.md) (Management Team, draft).
- [Subscription fees by card on file or prepayment](../../../product-team/knowledge-catalog/policies/subscription-fees-by-card-on-file-or-prepayment.md) (Product Team, draft).

## Used by

- `mgmt:journey/non-payment-stop-and-resume`, stage 2, "Follow-up of the failed payment".

## Specification

[`../specifications/overdue-payment-follow-up.feature`](../specifications/overdue-payment-follow-up.feature)

## Contract

[`../contracts/overdue-payment-follow-up.md`](../contracts/overdue-payment-follow-up.md) (draft). No cross-domain contract: everything this capability hands on stays inside Revenue collection & billing operations, and the customer and the billing service provider are external parties.

## Personal data

Yes where a customer is a person, flagged. A failed payment and its follow-up identify the customer who owes the fee. The record is held in the standard billing service, in Revenue collection & billing operations. Where the customer's payment details are held is not recorded; nothing here assumes Durion holds them.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states a legal or card-scheme rule on retrying a card payment or on reminders to a customer.

## Open questions

1. The number and timing of retries before service stops (journey gap, stage 2). Until decided, follow-up has no end except payment.
2. What "resolved" means beside "paid" in the graph's description (for example a subscription the customer ends during follow-up, or a refund or credit decided by the team). No source says.
3. Whether the customer is reminded during follow-up, how and when. The graph's mode reason names reminders; the domain map names only the notice of a stop or resumption.
4. The limits within which AI answers customers' payment questions, who reviews the answers afterwards, and how this divides from the Product Team's stopped-service customer handling (`pt:capability/stopped-service-customer-handling`), which answers customers about a stop.
5. Outside rules on retrying a stored card and on payment reminders (US federal and the customers' states, which are not listed; then Canada) have no source in the RAG.
