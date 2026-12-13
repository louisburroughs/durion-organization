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
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-33, P-34)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-048, pt4-058; README W row mgmt4-004)
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 5)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-040)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 6)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 15)
---

# Non-payment service stop: capability contract

Promises the corporation, the customer and the Product Team that a subscription still unpaid after follow-up has its service stopped by the same rule for every customer, that service is resumed once the overdue fee is collected and never before, that the customer is told mostly in-app, and that the team can see the status without acting on it. Revenue collection & billing operations sets the stop or resumption in the billing service; the product's billing integration applies it automatically and reports back (Finance & Investor Relations 5). A paid-but-not-resumed customer, a dispute of the stop and a long-stopped subscription are handled as Finance & Investor Relations 6 decided. Written for `mgmt:journey/non-payment-stop-and-resume`, stages 3 and 5. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The follow-up outcome | That follow-up of a failed payment ended without the overdue fee being paid | Revenue collection & billing operations (failed payment follow-up; same subdomain) | yes where the customer is a person | for a stop |
| The collected payment | That the overdue fee of a stopped subscription has been collected (Management glossary, "Collected payment") | Revenue collection & billing operations (billing operations or failed payment follow-up; same subdomain) | as above | for a resumption |
| The billing record of the subscription | What has been invoiced, collected or failed on it (billing operations contract, Outputs) | Revenue collection & billing operations (held in the standard billing service) | as above | always |
| The confirmation that the stop or resumption took effect | That the product's embedded billing integration applied it and reported back (Finance & Investor Relations 5) | DevOps (Product Team; billing integration operation). No context-map row carries it yet | as above | always, after a stop or resumption is set |
| A dispute of a stop | That a customer disputes a stop for non-payment, returned from the Product Team's customer support (Finance & Investor Relations 6) | Customer support (Product Team) | as above | when a customer disputes a stop |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The stop or the resumption of service | That a customer's service is to be stopped, or resumed, for non-payment, set in the billing service (Finance & Investor Relations 5) | DevOps (Product Team), whose billing integration applies it automatically. No context-map row carries it yet (open question 3) | as above |
| The end of a long-stopped subscription | That a subscription stopped past the set period has ended (Finance & Investor Relations 6) | Customer success & accounts (Product Team), which carries out off-boarding. Central billing ends the subscription after P-34's period and sends this output; the off-boarding carries billing's end date to the Product Team's `pt:operation/subscription-order-handling/record-subscription-end` on row 112, widened, which records the end and never ends it again (fifth open register, pt5-063 and X14, by consent) | as above |
| The notice to the customer | That service has stopped, or resumed, for non-payment, and the reminders at 30 and 60 days. One fixed list of facts per notice, sent in-app and by email. Stop notice: that service is stopped, why, the amount overdue, how to pay, that service resumes on payment, how to dispute the stop. 30- and 60-day reminders: still stopped, the amount overdue, how to pay, the date the subscription ends (90 days after the stop) (The Board, P-08, fifth open register, 11 December 2026, draft; mgmt5-048. The 90 days is The Board's figure, with no outside source; whether a state's or province's law asks for more is not checked, E-03 parked, research item mgmt5-062). The content of the resumption notice is not set (open question 4) | External party: customers | as above |
| The stopped-service status | That a customer's service was stopped or resumed for non-payment, or is "paid, resumption pending" (Finance & Investor Relations 6), for the team to see (Product Team glossary, "Stopped-service status") | Customer support (Product Team), over the cross-domain contract for the row "Status of service stopped or resumed for non-payment, for the team to see" | yes where the customer is a person |
| An incident for a resumption not applied | That a collected payment has stayed "paid, resumption pending" past the set time (Finance & Investor Relations 6) | Revenue collection & billing operations (held here) | as above |

## Preconditions

1. For a stop: failed payment follow-up has ended without the overdue fee being paid (`mgmt:capability/overdue-payment-follow-up`, guarantee 3; scenario "Service is stopped when a failed payment is still unpaid after follow-up", Given).
2. For a resumption: the subscription's service is stopped for non-payment and the overdue fee has been collected (scenario "Service is resumed once payment is received", Given and When).
3. The product runs the standard billing service embedded in it, through which service is stopped and resumed (billing policy, point 2; graph edge to DevOps).
4. For ending a stopped subscription: it has stayed stopped past the set period, 90 days after the stop (Finance & Investor Relations 6; The Board, P-34, third open register, draft, "needs evidence").

## Guarantees

1. A subscription still unpaid when follow-up ends has its service stopped ("Service is stopped when a failed payment is still unpaid after follow-up"; non-payment policy, points 1 and 2).
2. The customer is told, mostly in-app, when service stops and when it resumes ("Service is stopped ..." and "Service is resumed once payment is received"; policy, point 3).
3. Every stop and every resumption is there for the Product Team to see as the stopped-service status ("Service is stopped ..." and "Service is resumed ..."; policy, point 4; context-map row).
4. Service is resumed once the overdue fee is collected, and never before: no credit is given and no later payment is agreed to resume it ("Service is resumed once payment is received"; "Service is not resumed without payment"; billing policy, point 4).
5. Stopping and resuming follow the same rule for every customer; the Product Team neither stops nor resumes service nor tells the customer ("The stop is not a case-by-case decision and the Product Team does not act on it"; policy, points 1 and 4).
6. A subscription stopped past the set period ends, and Customer success & accounts in the Product Team carries out off-boarding; nothing here off-boards a customer ("A subscription stopped past the set period ends and passes to off-boarding"; Finance & Investor Relations 6). The period is 90 days after the stop, with reminders to the customer in-app and by email at 30 and 60 days (P-34, draft; "A stopped subscription ends 90 days after the stop, after two reminders"). Only a subscription still unpaid ends; one whose overdue fee is paid within the 90 days is resumed (guarantee 4). The reminders are sent by `issue-stopped-subscription-reminder` in the tool design (fourth open register, mgmt4-004); the Product Team's `record-subscription-end` cites P-34 by reference (pt4-048, option C).
7. The stop or resumption is set in the billing service here and applied by the product's billing integration, which reports back; nothing is reported to the customer or the team as in effect until it has reported back ("The billing integration applies the stop and reports back"; Finance & Investor Relations 5).
8. A customer whose overdue fee is collected but whose resumption is not yet applied sees "paid, resumption pending", and past the set time, 4 hours after the payment is confirmed (P-33, draft), it becomes an incident for Revenue collection & billing operations ("A paid customer whose resumption is pending is told so"; "A pending resumption past the set time becomes an incident"). Revenue collection & billing operations counts the 4 hours and raises the incident; the product's billing integration holds the guarantee to apply at once and report back (fourth open register, pt4-058 (b); C38 closed).
9. A dispute of a stop returns to Revenue collection & billing operations ("A dispute of a stop returns to Revenue collection").

## Error behaviour

Codes marked *new* are proposed in this run's notes. No scenario covers the `undecided`, `not-found` and `provider-unavailable` ones.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A stop is asked for while follow-up of the failed payment has not ended | `mgmt.not-ready.failed-payment-follow-up-not-ended` (*new*) | Service is not stopped | Waits for failed payment follow-up to end |
| Resumption is asked for before the overdue fee is collected | `mgmt.not-ready.overdue-fee-not-collected` (*new*) | Service stays stopped; no credit is given (guarantee 4) | The customer pays by card on file or prepayment |
| An exception for one customer is asked for: a stop held back, or service resumed without payment | `mgmt.not-permitted.case-by-case-non-payment-exception` (*new*) | Nothing changes (guarantee 5) | None; the rule applies |
| Payment later, on credit, is asked for to resume service | `mgmt.not-permitted.customer-credit-in-billing` (existing) | No credit is given (guarantee 4) | Offers card on file or prepayment |
| The product's embedded billing integration does not apply the stop or the resumption | `mgmt.provider-unavailable.stop-or-resumption-not-applied` | Nothing is reported to the customer or the team as stopped or resumed that has not taken effect; for a resumption, the status shows "paid, resumption pending" (guarantee 8) | Applies it again; past the set time it is an incident for Revenue collection & billing operations |
| The status of a subscription is asked for and it has never been stopped for non-payment | `mgmt.not-found.stopped-service-status-not-found` (*new*) | Nothing is returned | Checks which customer account is meant |
| It must be known what a stop withholds from the customer | `mgmt.undecided.what-a-stop-withholds` (*new*) | Nothing is withheld beyond what is decided | Stops and raises the open question (entry, open question 3) |
| A resumption notice is to be sent and its content is not defined (the stop notice and the reminders are defined by P-08, fifth open register) | `mgmt.undecided.non-payment-notice-not-defined` (*new*; narrowed to the resumption notice, see the fifth open register apply notes) | No notice is sent on assumed content | Stops and raises the open question (entry, open question 4) |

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
| Non-payment service stop | requires | Billing integration operation (`pt:capability/billing-integration-operation`) | This capability sets the stop or resumption; the product's billing integration applies it automatically and reports back (steward survey Finance & Investor Relations 5) |
| Non-payment service stop | triggers | Customer off-boarding (`pt:capability/customer-off-boarding`) | A subscription stopped past a set period ends, and Customer success & accounts carries out off-boarding (steward survey Finance & Investor Relations 6) |
| Non-payment service stop | parallel_with | Central revenue collection (`mgmt:capability/central-revenue-collection`) | Stage 5: once the overdue fee is collected, the resumption and the attribution of the payment to the earning team both follow; neither needs the other's result |

Proposed from Finance & Investor Relations 5 and 6, not yet in the graph: Non-payment service stop `triggers` Customer off-boarding (`pt:capability/customer-off-boarding`; guarantee 6); Non-payment service stop `requires` Billing integration operation (`pt:capability/billing-integration-operation`; guarantee 7, the report back). No edge is claimed to `pt:capability/payment-terms-and-service-suspension`: by decision it drops "service suspension" and takes no part in the stop. `pt:capability/stopped-service-customer-handling` returns disputes of a stop here (guarantee 9); the edge is for `pt-customer-experience` to confirm.

## Links

- Capability entry: [`../capabilities/non-payment-service-stop.md`](../capabilities/non-payment-service-stop.md)
- Specification: [`../specifications/non-payment-service-stop.feature`](../specifications/non-payment-service-stop.feature)
- Rules: [`../policies/non-payment-stops-service-in-central-billing.md`](../policies/non-payment-stops-service-in-central-billing.md), [`../policies/billing-and-collection-through-the-standard-billing-service.md`](../policies/billing-and-collection-through-the-standard-billing-service.md), [`subscription-fees-by-card-on-file-or-prepayment`](../../../product-team/knowledge-catalog/policies/subscription-fees-by-card-on-file-or-prepayment.md) (Product Team)
- Decisions: Management domain map, Decisions from review, "Who decides customer credit and what happens on non-payment?", "Who stops and resumes service on non-payment, and who tells the customer?", "Which subdomains hold customer off-boarding in each team?"
- Cross-domain contracts it relies on: [`revenue-collection-billing-operations-to-customer-support-stopped-service-status`](revenue-collection-billing-operations-to-customer-support-stopped-service-status.md) (written with this contract).

## Open questions

1. Settled: Revenue collection sets the stop, the billing integration applies it, and the Product Team's payment terms capability drops "service suspension" (Finance & Investor Relations 5). `pt-go-to-market` carries that into its own files.
2. *Settled* (Finance & Investor Relations 6; The Board, P-33 and P-34, third open register, 10 December 2026, draft, "needs evidence"): a subscription stopped for 90 days ends, after reminders at 30 and 60 days, and Customer success & accounts off-boards; a pending resumption becomes an incident 4 hours after the payment is confirmed. `mgmt.undecided.stopped-subscription-period-not-set` is no longer raised (to retire). The reminders at 30 and 60 days are sent from here, as the customer is told here (policy, point 3); no operation sends them yet.
3. The route is settled (set here, applied and reported back by the product's billing integration), but no context-map row carries the stop or resumption to DevOps or the report back, the end of a subscription to Customer success & accounts, or a dispute from Customer support back here.
4. What a stop withholds and what the notice says (entry, open questions 3 and 4). *Answered in part* (The Board, P-08, fifth open register, 11 December 2026, draft): the stop notice and the 30- and 60-day reminders each carry one fixed list of facts and go in-app and by email (Outputs). Still open: what a stop withholds, and the content of the resumption notice, which P-08 does not cover.
5. Where the team reads the status: Customer support (context-map row) or also Customer success & accounts (graph; Product Team account health contract).
