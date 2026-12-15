---
id: pt:catalog/capability/customer-off-boarding
status: accepted
steward: pt:role/customer-success-partner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/customer-off-boarding]
sources:
  - ontologies/product-team/domain-models/domain-map.md (Customer Experience, Customer success & accounts; Decisions from review, off-boarding, legal holds and retention, product retirement, non-payment)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/policy/team-carries-out-customer-off-boarding
  - pt:catalog/policy/team-keeps-its-customer-contract-register
  - pt:catalog/contract/subscription-order-handling
  - pt:catalog/contract/product-retirement-execution
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 9)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 13)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 9)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 6)
---

# Customer off-boarding

Carrying out the end of a customer's subscription with the customer, following the off-boarding process developed in Business Support's Contract support and using the tools built in the Technical Team's Automation & agent tooling to automate it. (Graph description; candidate capability, `props.basis: map`.)

## Where it sits

Customer success & accounts subdomain, Customer Experience domain, Product Team: "... and carrying out customer off-boarding" (domain map). (A subdomain says where the responsibility lives; it does not act.) By decision, DevOps closes the customer's environment and Pricing & subscriptions ends the subscription; Contract support (Business Support Team) develops the process, Records management & retention (Business Support Team) supplies the data rules, and Automation & agent tooling (Technical Team) builds the tools ([off-boarding rule](../policies/team-carries-out-customer-off-boarding.md)).

## Roles

- Accountable: Customer success partner (`pt:role/customer-success-partner`).
- Contributing: Retirement coordinator (`pt:role/retirement-coordinator`): "Coordination of off-boarding of every customer on product retirement".
- Contributing: Customer insight steward (`pt:role/customer-insight-steward`): "Intake of the reasons customers give for leaving".
- In the journeys, the Contract counsel (`bss:role/contract-counsel`), the Records manager (`bss:role/records-manager`), the Pricing steward (`pt:role/pricing-steward`) and the Delivery engineer (`pt:role/delivery-engineer`) act in the capabilities this one calls on.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved (secondary: deterministic). Provider: in-house. Reason given in the graph: the process is defined and tooled for automation, but ending service and handling customer data is irreversible, so a person approves each case.

## Starts when

A customer cancels or does not renew, or a product retirement requires every customer to be off-boarded (*Off-boarding a customer*, trigger). In `mgmt:journey/product-succession-or-retirement` it is stage 4, "Execution by the Product Team", after the Management Team's decision. `mgmt:journey/non-payment-stop-and-resume` also leads here (stage 5): a subscription stopped past a set period ends in Revenue collection & billing operations and is then off-boarded here (steward survey, Finance & Investor Relations 6); the period is not yet set. A non-renewal is recorded in the customer contract register and goes to off-boarding (Legal 9).

## Ends when

The subscription and billing have ended, the customer's environment is closed, its data is returned, kept or deleted under the data rules, the reasons for leaving are recorded, and completion is confirmed to the customer (*Off-boarding a customer*, outcome and stage 7).

## Exceptions

Settled by a recorded rule or decision:

- The subscription is ended in [Subscription order handling](subscription-order-handling.md) (Pricing & subscriptions) and the environment is closed in DevOps (Customer environment closure); this capability calls for each and does neither itself ([off-boarding rule](../policies/team-carries-out-customer-off-boarding.md)).
- Customer data that a legal hold covers or the retention schedule keeps is not deleted; whoever holds the record carries the rule out ([retention rule](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)).
- Every customer of a product is off-boarded for a retirement only once the Management Team has decided the retirement ([retirement rule](../../../management/knowledge-catalog/policies/product-succession-and-retirement-reserved-to-the-management-team.md)).
- What the signed contract obliges at its end is read from the customer contract register ([register rule](../policies/team-keeps-its-customer-contract-register.md)).
- Stopping service for non-payment is not off-boarding and is not done by the team: service is stopped and resumed in Revenue collection & billing operations (domain map, Decisions from review, "Who stops and resumes service on non-payment, and who tells the customer?").
- **Off-boarding is governed directly by Business Support's privacy policy**, not only through the data rules. Leaving reasons that name a contact stay in the off-boarding record; they are passed to Customer feedback & discovery with the contact removed, and the Customer success partner is told that they were held back (Decisions from review, steward survey, Customer Experience 8; needs agreement from `bss-data-management-security`).
- **What in the published process binds.** The data rules, legal holds and contract obligations inside the published off-boarding process bind the team; the rest is a service it may depart from with a recorded reason. At each ending the published process is read, not developed again (steward survey, Legal 13).
- **A non-renewal** recorded in the customer contract register goes to off-boarding; a written notice is prepared and signed only where the contract requires one (Legal 9).
- **A subscription stopped for non-payment** is off-boarded only once Revenue collection & billing operations has ended it after the set period (Finance & Investor Relations 6). The period is set as draft: 90 days after the stop, with in-app and email reminders at 30 and 60 days (open register 3, P-34, The Board, 10 December 2026; needs evidence).
- **A product retirement opens one off-boarding case per customer** here, in Customer success & accounts. Each customer's environment closure is called for and approved per customer, as for a single departure; no approval covers the set (Customer Experience 9; needs agreement from `pt-product-development` and `pt-product-evolution`).

Not settled; each is an open question:

- The off-boarding process has not been published, or the tools that automate it do not exist yet.
- The customer withdraws its cancellation before the subscription is ended.
- The customer does not answer on data return.
- A service credit or refund is due at the ending.
- Whether off-boarding is complete when the customer gives no reasons for leaving.

## Rules it depends on

- [The team carries out customer off-boarding, by the process Business Support develops and with the tools the Technical Team builds](../policies/team-carries-out-customer-off-boarding.md) (draft; written with this entry).
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft).
- [The succession, transfer and retirement of a product are reserved to the Management Team](../../../management/knowledge-catalog/policies/product-succession-and-retirement-reserved-to-the-management-team.md) (Management Team, draft).
- [The team keeps its own customer contract register, with the service levels promised to each customer](../policies/team-keeps-its-customer-contract-register.md) (draft).
- [Subscription fees are paid by card on file or prepayment; non-payment stops service, and central billing does the stopping](../policies/subscription-fees-by-card-on-file-or-prepayment.md) (draft).
- [Privacy requirements are published once, for every team, with help to meet them](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): governs off-boarding directly (steward survey, Customer Experience 8). The graph has no `governed_by` edge for it yet.
- That a person approves each case rests on the graph's candidate mode only; no rule in a catalog states it. For a retirement, the per-customer approval rests on the steward survey (Customer Experience 9).

## Used by

- `mgmt:journey/product-succession-or-retirement`, stage 4, "Execution by the Product Team".
- `pt:journey/customer-off-boarding` (*Off-boarding a customer*), stages 1, 3, 6 and 7.
- `pt:journey/customer-environment-closure` (*Closing a departing customer's environment*), stages 1 and 6.
- `pt:journey/product-retirement` (*Retiring a product*), stage 4, "Off-boarding of each customer".
- `mgmt:journey/non-payment-stop-and-resume`, stage 5.
- `bss:journey/subscription-end-data-disposition`, stage 3; `bss:journey/customer-off-boarding-process-development`, stage 6 (feedback from teams that carried the process out).
- `tech:journey/off-boarding-automation-release`, stage 9; `tech:journey/off-boarding-automation-revision`, stage 5.

## Specification

[`../specifications/customer-off-boarding.feature`](../specifications/customer-off-boarding.feature)

## Contract

[`../contracts/customer-off-boarding.md`](../contracts/customer-off-boarding.md) (draft)

## Open questions

1. The off-boarding process and the data rules are not in the repository (Business Support's capabilities for them have no catalog entry yet). What the team does when a subscription ends before the process is published or the tools exist is not decided.
2. No context-map row links Customer success & accounts with DevOps (closure of the environment), Pricing & subscriptions (ending of the subscription), Sales & customer contracts (the contract's ending terms), Product succession & continuity (start of off-boarding on a retirement) or Revenue collection & billing operations (stopping of billing). The decision and the graph edges are the only source.
3. Settled (steward survey, Finance & Investor Relations 6): a subscription stopped past a set period ends and passes to off-boarding here. The period is set as draft: 90 days, reminders at 30 and 60 days (open register 3, P-34).
4. What is returned to the customer, in what form and by when, what is kept and what is deleted, with what evidence; and what notice or period of access a departing customer is owed. Any law on it (US federal and the customers' states, which are not listed; then Canada, federal and provincial) is not in the RAG, and no legal point is stated here.
5. Whether customer user accounts inside a product fall under Identity & access management (Business Support Team) or the Product Team alone (gap in `bss:journey/subscription-end-data-disposition`, stage 5).
6. How deletion reaches backups (gap in *Closing a departing customer's environment*, stage 5).
7. Which steps of a retirement are done here and which in Product retirement execution, whose description also names notice, data return or deletion and the ending of contracts (that contract's open question 2). Partly settled (steward survey, Customer Experience 9): the retirement opens one off-boarding case per customer here, and each environment closure is called for and approved per customer; what else Product retirement execution does for customers is still open.
8. Partly settled (steward survey, Legal 9): for a non-renewal a written notice is prepared and signed only where the contract requires one. Still open for a cancellation.
9. What follows when a customer withdraws its cancellation, does not answer on data return, or is due a service credit or refund at the ending.
10. Whether the approval of a case is one approval or one for each irreversible step. Who approves the cases of a retirement is settled (Customer Experience 9): each case is approved per customer, as for a single departure, not by one approval for all.
11. Where the team records the reason it departs from a part of the process that does not bind it (Legal 13 does not say).
