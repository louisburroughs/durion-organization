---
id: pt:catalog/capability/stopped-service-customer-handling
status: accepted
steward: pt:role/support-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/stopped-service-customer-handling]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml (description, mode, mode reason, relates_to and role edges)
  - ontologies/product-team/domain-models/domain-map.md (Customer Experience, Customer support; Decisions from review, non-payment)
  - ontologies/product-team/domain-models/context-map.md (section 4, Management Team, "Status of service stopped or resumed for non-payment, for the team to see")
  - ontologies/management/domain-models/context-map.md (Product Teams, Revenue collection & billing operations, same row)
  - ontologies/product-team/domain-models/journey-map.md (Answering a customer whose service is stopped for non-payment)
  - ontologies/management/domain-models/journey-map.md (Stopping and resuming service for non-payment, stage 4)
  - pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment
  - pt:catalog/contract/support-request-handling
  - pt:catalog/contract/account-health-monitoring
  - pt:catalog/contract/customer-off-boarding
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 6)
---

# Stopped-service customer handling

Answering customers who ask about service stopped for non-payment, from the status that central billing lets the team see, and pointing them to what restores it, while billing itself stops and resumes the service and notifies the customer. (Graph description; candidate capability, `props.basis: proposal`.) It answers; it stops, resumes and waives nothing.

## Where it sits

Customer support subdomain, Customer Experience domain, Product Team: "Answering customers and guiding resolution, using the product ontology to interpret questions" (domain map). (A subdomain says where the responsibility lives; it does not act.) Stopping and resuming service, and the notice to the customer, sit in Revenue collection & billing operations (Management Team), which shows the status to the team over the context-map row "Status of service stopped or resumed for non-payment, for the team to see"; that row lands in Customer support. The graph also relates the capability to Pricing & subscriptions ("source of the customer's plan and subscription state"), for which no context-map row exists (open question 3), and to Customer success & accounts ("recipient of notice when an account's service has stopped"; same domain).

## Roles

- Accountable: Support specialist (`pt:role/support-specialist`).
- Contributing: Customer success partner (`pt:role/customer-success-partner`): "Follow-up with the account whose service has stopped".
- In `mgmt:journey/non-payment-stop-and-resume`, stage 4, both roles are named; the Billing operations specialist (`mgmt:role/billing-operations-specialist`, Management Team) is named beside them at stage 1 of `pt:journey/stopped-service-enquiry`, on the billing side.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-autonomous. Provider: in-house. Reason given in the graph: "Answers come from the billing status the team can see and a fixed path to restoration; disputes escalate to a person." So answers are given without a person approving each one; the Support specialist reviews afterwards (*Proposed*: the graph names no reviewer; the accountable role is taken).

## Starts when

Central billing has stopped a customer's service for non-payment and the customer contacts the team (`pt:journey/stopped-service-enquiry`, trigger). In the Management Team's journey it is stage 4, "Visibility of the stop to the Product Team", after the stop and the in-app notice at stage 3. It is used again when the customer asks after payment whether service is back (`pt:journey/stopped-service-enquiry`, stage 4, "Confirmation of resumed service").

## Ends when

The customer knows why service stopped and how to restore it, and customer success knows the account's status (`pt:journey/stopped-service-enquiry`, outcome). What restores service is payment: "Service is resumed on payment" (`mgmt:journey/non-payment-stop-and-resume`, outcome). The steps a customer takes to pay (updating the card on file, topping up a prepayment) are not recorded (open question 2).

## Exceptions

Settled by the sources:

- The customer asks the team to resume service without payment, to waive the stop, or to pay later on credit. Not done here: service is stopped and resumed, and the customer told, in Revenue collection & billing operations, and there is no customer credit ([subscription fees rule](../policies/subscription-fees-by-card-on-file-or-prepayment.md), points 1, 3 and 4).
- The customer disputes the stop or the charge. A person, the Support specialist, takes the case (graph mode reason, "disputes escalate to a person"), and a dispute of the stop is sent to Revenue collection & billing operations, where it is decided (steward survey, Finance & Investor Relations 6).
- Service has been resumed. The customer who asks is told so from the status; the team resumed nothing.
- The customer has paid and service is not yet resumed. The status shows "paid, resumption pending" and the customer is told so; a resumption still pending after a set time is an incident for Revenue collection & billing operations (Finance & Investor Relations 6).
- A subscription stopped past a set period is ended by Revenue collection & billing operations and then off-boarded (Finance & Investor Relations 6). The period is set as draft: 90 days after the stop, with reminders at 30 and 60 days (open register 3, P-34, The Board, 10 December 2026; needs evidence), and the customer is told that rule (open register 4, pt4-022); no exact end date is told that billing has not shown the team.

Not settled; each is an open question:

- Whether customer success acts on a stopped account (open question 5).
- Whether a service credit or refund, decided in Customer success & accounts, may be asked for on a stopped account (open question 6).

## Rules it depends on

- [Subscription fees are paid by card on file or prepayment; non-payment stops service, and central billing does the stopping](../policies/subscription-fees-by-card-on-file-or-prepayment.md) (Product Team, draft).
- [Privacy requirements are published once, for every team, with help to meet them](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): the enquiry names a customer contact; no requirement is published for it.
- That answers are given without a person approving each, and that disputes go to a person, rests on the graph's candidate mode and mode reason only; no catalog rule states it.

Jurisdiction: what a customer must be told when a paid service is stopped for non-payment, and what may be said about an unpaid amount, may be governed by law (US federal and the law of the US states involved, which are not listed; then Canada, federal and provincial). The RAG holds no source, so this entry states none.

## Used by

- `mgmt:journey/non-payment-stop-and-resume`, stage 4, "Visibility of the stop to the Product Team".
- `pt:journey/stopped-service-enquiry`, stages 2 ("Answer to the customer's enquiry"), 3 ("Notice to customer success of the stopped account") and 4 ("Confirmation of resumed service").

## Specification

[`../specifications/stopped-service-customer-handling.feature`](../specifications/stopped-service-customer-handling.feature)

## Contract

[`../contracts/stopped-service-customer-handling.md`](../contracts/stopped-service-customer-handling.md) (draft)

## Open questions

1. Where the team reads the stopped-service status: the context-map row lands in Customer support, but no cross-domain contract for it is written (the Management Team owns what is exposed), and whether it reaches the team through the embedded billing integration is not recorded.
2. The steps a customer takes to restore service (how to pay an overdue fee, update a card on file or top up a prepayment); billing holds them and none is published to the team.
3. No context-map row carries the customer's plan and subscription state from Pricing & subscriptions (Go-to-Market) to Customer support, though the graph relates them.
4. Settled (steward survey, Finance & Investor Relations 6): a dispute of the stop goes to Revenue collection & billing operations. No context-map row carries it yet.
5. Whether customer success acts on a stopped account (gap in `pt:journey/stopped-service-enquiry`, stage 3). Partly settled (Finance & Investor Relations 6): a stopped subscription ends after a set period and passes to customer off-boarding; the period is set as draft at 90 days (open register 3, P-34), and the customer is told that rule (open register 4, pt4-022; `pt.undecided.off-boarding-after-non-payment` retires).
6. Whether a service credit or refund may be considered for a stopped account; the domain map places that decision in Customer success & accounts but says nothing of stopped accounts.
7. What is kept of the enquiry and answer, and for how long (as in `pt:catalog/contract/support-request-handling`, open question 6).
