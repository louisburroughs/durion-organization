---
id: mgmt:catalog/capability/non-payment-service-stop
status: accepted
steward: mgmt:role/billing-operations-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/non-payment-service-stop]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Revenue collection & billing operations; Decisions from review, "Who decides customer credit and what happens on non-payment?", "Who stops and resumes service on non-payment, and who tells the customer?", "Which subdomains hold customer off-boarding in each team?")
  - ontologies/management/domain-models/context-map.md (section 3, Product Teams and Revenue collection & billing operations, "Status of service stopped or resumed for non-payment, for the team to see")
  - ontologies/product-team/domain-models/context-map.md (Management Team, Customer support row)
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/non-payment-stop-and-resume)
  - ontologies/product-team/domain-models/journey-map.md (pt:journey/stopped-service-enquiry)
  - ontologies/product-team/knowledge-catalog/glossary.md (Stopped-service status)
  - mgmt:catalog/policy/non-payment-stops-service-in-central-billing
  - mgmt:catalog/policy/billing-and-collection-through-the-standard-billing-service
  - pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment
  - mgmt:catalog/capability/overdue-payment-follow-up
  - pt:catalog/contract/payment-terms-and-service-suspension
  - pt:catalog/contract/account-health-monitoring
  - pt:catalog/contract/customer-off-boarding
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-33, P-34)
  - ontologies/management/knowledge-graph/graph.yaml (capability, role and journeys)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 5)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 6)
---

# Non-payment service stop

Stops service, mostly automatically, when a customer's card payment fails or prepayment runs out, resumes it once payment is received, and tells the customer, mostly in-app, in a way the Product Team can see.

## Where it sits

Revenue collection & billing operations subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The domain map's decision places all of it here: stopping, resuming and telling the customer ([policy](../policies/non-payment-stops-service-in-central-billing.md)). It takes a payment still unpaid when [failed payment follow-up](overdue-payment-follow-up.md) ends. The graph relates it to three Product Team subdomains, none of which acts on a stop: DevOps ("embedding of the billing integration through which service is stopped and resumed, without action on a stop itself"), Pricing & subscriptions ("definition of the subscriptions and payment terms billed") and Customer success & accounts ("visibility of which customer accounts are stopped and resumed"). The status goes to the team over a context-map row that lands in Customer support.

## Roles

- Accountable: Billing operations specialist (`mgmt:role/billing-operations-specialist`).
- Contributing: none named in the graph. The journey names the Product Team's Customer success partner and Support specialist at stages 4 and 5, to see the stop and, at stage 5, beside the hand-over to off-boarding.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: stopping, resuming and notifying follow payment status by rule; the domain map already describes it as mostly automated. "Mostly" is not defined: which part is not automated is not stated (Open questions 6).

## Starts when

- **Stop** (stage 3, "Stop of service and in-app notice to the customer"): failed payment follow-up has ended without the overdue fee being paid.
- **Resumption** (stage 5, "Resumption on payment, or hand-over to off-boarding"): the overdue fee of a stopped subscription has been collected.

## Ends when

- Service is stopped, the customer has been told, and the status is there for the Product Team to see; or
- service is resumed on payment, the customer has been told, and the status is there for the team to see.

The journey's outcome also allows that service "stays stopped and passes to customer off-boarding": a subscription stopped past a set period ends, and Customer success & accounts in the Product Team carries out off-boarding (Finance & Investor Relations 6). The period is 90 days after the stop, with reminders in-app and by email at 30 and 60 days (The Board, P-34, third open register, draft, "needs evidence").

## Exceptions

Settled by a map, a decision or a catalog entry:

- What happens on non-payment is not a case-by-case decision: no stop is held back and no service is resumed without payment for one customer ([policy](../policies/non-payment-stops-service-in-central-billing.md), point 1).
- There is no customer credit; service is not resumed on a promise to pay ([billing policy](../policies/billing-and-collection-through-the-standard-billing-service.md), point 4).
- The Product Team does not stop or resume service and does not tell the customer; it can see what has happened (policy, point 4; [Product Team policy](../../../product-team/knowledge-catalog/policies/subscription-fees-by-card-on-file-or-prepayment.md), points 3 and 4).
- Ending the subscription and off-boarding the customer are not done here: off-boarding is carried out by the Product Team in Customer success & accounts (Decisions from review, "Which subdomains hold customer off-boarding in each team?").

Not settled; each is an open question:

- What a stop withholds from the customer (Open questions 3).
- What the notice says and how a customer who cannot be reached in-app is told (Open questions 4).

Settled by Finance & Investor Relations 5 and 6 (7 December 2026): the stop and resumption are set here and applied by the product's billing integration, which reports back; a paid customer awaiting resumption sees "paid, resumption pending"; disputes of a stop return here; a subscription stopped past the set period ends and Customer success & accounts off-boards.

## Rules it depends on

- [Non-payment stops service, and Revenue collection & billing operations stops, resumes and tells the customer](../policies/non-payment-stops-service-in-central-billing.md) (Management Team, draft; written with this entry).
- [Billing runs through the one standard billing service and revenue is collected centrally](../policies/billing-and-collection-through-the-standard-billing-service.md) (Management Team, draft).
- [Subscription fees by card on file or prepayment](../../../product-team/knowledge-catalog/policies/subscription-fees-by-card-on-file-or-prepayment.md) (Product Team, draft).
- [The team carries out customer off-boarding](../../../product-team/knowledge-catalog/policies/team-carries-out-customer-off-boarding.md) (Product Team, draft): why nothing is ended here.

## Used by

- `mgmt:journey/non-payment-stop-and-resume`, stage 3, "Stop of service and in-app notice to the customer", and stage 5, "Resumption on payment, or hand-over to off-boarding".
- `pt:journey/stopped-service-enquiry`, stage 1, "Visibility of the stopped-service status".

## Specification

[`../specifications/non-payment-service-stop.feature`](../specifications/non-payment-service-stop.feature)

## Contract

[`../contracts/non-payment-service-stop.md`](../contracts/non-payment-service-stop.md) (draft). Cross-domain contract for the row "Status of service stopped or resumed for non-payment, for the team to see", owned on this side: [`revenue-collection-billing-operations-to-customer-support-stopped-service-status`](../contracts/revenue-collection-billing-operations-to-customer-support-stopped-service-status.md) (draft; written with this entry).

## Personal data

Yes where a customer is a person, flagged. A stop, a resumption and the notice identify the customer. They are held in the standard billing service, in Revenue collection & billing operations. What the stopped-service status passes to the Product Team identifies the team's own customer account; whether that is personal data depends on whether the customer is a person.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states a legal rule on stopping a service, notice to a customer or a customer's access to its data while service is stopped.

## Open questions

1. **Division with the Product Team: settled.** Revenue collection & billing operations sets the stop or resumption in the billing service; the product's billing integration applies it automatically and reports back; `pt:capability/payment-terms-and-service-suspension` drops "service suspension" (Finance & Investor Relations 5, 7 December 2026). The Product Team's files still raise `pt.undecided.payment-terms-split-with-central-billing`.
2. **Long-stopped subscription: settled.** A subscription stopped for 90 days ends, after in-app and email reminders at 30 and 60 days, and Customer success & accounts carries out off-boarding (Finance & Investor Relations 6; The Board, P-34, third open register, draft, "needs evidence"). Also settled: a paid-but-not-resumed customer sees "paid, resumption pending", answered by AI from the status, and 4 hours after the payment is confirmed it becomes an incident here (P-33, draft); disputes of a stop return here. Still open: no operation sends the reminders.
3. What a stop withholds: all use of the product, or less; whether the customer can still reach its own data while stopped. No source says.
4. What the notice of a stop or a resumption says, and what "mostly in-app" leaves to other channels.
5. Where in the Product Team the status lands: the context-map row says Customer support; the graph also relates this capability to Customer success & accounts, and the Product Team's account health contract reads it there.
6. Which part of the work is not automated ("mostly automated").
7. Outside rules on stopping a subscribed service and on notice to the customer (US federal and the customers' states, which are not listed; then Canada) have no source in the RAG.
