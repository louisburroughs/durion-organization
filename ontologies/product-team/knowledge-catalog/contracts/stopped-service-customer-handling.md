---
id: pt:catalog/contract/stopped-service-customer-handling
status: accepted
steward: pt:role/support-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/stopped-service-customer-handling
graph_nodes: [pt:capability/stopped-service-customer-handling]
sources:
  - pt:catalog/capability/stopped-service-customer-handling
  - pt:catalog/specification/stopped-service-customer-handling
  - pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment
  - pt:catalog/contract/support-request-handling
  - pt:catalog/contract/account-health-monitoring
  - pt:catalog/contract/customer-off-boarding
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 6)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-33, P-34)
  - ontologies/management/domain-models/reviews/open-register-4/README.md (pt4-022)
---

# Stopped-service customer handling: capability contract

Promises a customer whose service central billing has stopped for non-payment that a question about it is answered from the status the team can see, with payment named as what restores it, and that a dispute is taken by a person; promises Customer success & accounts notice of the stopped account; and promises Revenue collection & billing operations (Management Team) that the team never stops, resumes or waives service, gives credit or sends billing's notice. Written for `mgmt:journey/non-payment-stop-and-resume`, stage 4; `pt:journey/stopped-service-enquiry` was read for inputs. It states no law. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The stopped-service status | That central billing has stopped or resumed the customer's service for non-payment, or that the customer has paid and resumption is pending ("paid, resumption pending"; steward survey, Finance & Investor Relations 6) | Revenue collection & billing operations (Management Team), over the row "Status of service stopped or resumed for non-payment, for the team to see", which lands in Customer support. *Proposed:* Open: how it is read (open question 1) | *Proposed:* Open: yes where the customer is a person; held in Revenue collection & billing operations | always |
| The customer's enquiry | A customer's question or dispute about the stopped or resumed service | External party: customers, through a support channel (context map, section 3, "support requests"; as in `pt:catalog/contract/support-request-handling`) | yes (the customer contact); held in Customer support | always |
| *Proposed.* The plan and subscription state | The customer's plan and the state of its subscription | Pricing & subscriptions (graph edge, "source of the customer's plan and subscription state"). Open: no context-map row (open question 3) | Open, as above | Open |
| *Proposed.* The restoration steps | How a customer pays to restore service (overdue fee, card on file, prepayment) | Open: not published to the team (open question 2) | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The answer to the enquiry | Why service stopped, or that it has resumed, and that payment restores it | External party: customers | yes (addressed to the customer contact) |
| *Proposed.* The recorded answer | What the customer asked and was told, for review afterwards | Held in Customer support; Support specialist | yes where it names the customer contact (open question 7) |
| *Proposed.* A disputed case taken by a person | A dispute of the stop or the charge, with what is known of it | Support specialist | yes |
| A dispute of the stop | The customer's dispute of the stop, with what is known of it, sent on by the Support specialist | Revenue collection & billing operations, Management Team (steward survey, Finance & Investor Relations 6; context map, Management Team row "A customer's dispute of a stop for non-payment") | yes |
| Notice of the stopped account | That an account's service has stopped (or resumed) | Customer success & accounts (same domain; graph edge, "recipient of notice when an account's service has stopped"); Customer success partner | *Proposed:* Open, as for the status |

## Preconditions

1. Central billing has stopped, or resumed, the customer's service for non-payment, and the stopped-service status is visible to the team (scenarios "A customer whose service is stopped for non-payment is told why and what restores it" and "A customer is told that service has resumed"; made true by `mgmt:capability/non-payment-service-stop` over the context-map row).
2. The customer's enquiry has reached Customer support through a support channel (same scenarios; context-map row "support requests").

## Guarantees

1. A customer who asks about a stop for non-payment is told, from the stopped-service status, why the service stopped and that payment restores it; *Proposed:* the answer is given without a person approving it first and is recorded for the Support specialist to review afterwards ("A customer whose service is stopped for non-payment is told why and what restores it"; graph description, mode and mode reason, candidate; the reviewer is *Proposed*).
2. The team never stops, resumes or waives service for non-payment, never gives customer credit and never sends the notice of a stop or a resumption; a customer asking for any of these is pointed to card on file or prepayment ("The team neither resumes nor waives a stop, nor grants credit"; `pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment`, points 1, 3 and 4).
3. A customer who disputes the stop or the charge *Proposed:* has the case taken by the Support specialist, never answered by AI alone, and a dispute of the stop is sent on to Revenue collection & billing operations, which decides it; nothing about the dispute is decided here ("A disputed stop is taken by a person and sent to Revenue collection"; graph mode reason; steward survey, Finance & Investor Relations 6).
4. Customer success & accounts is told that an account's service has stopped, and *Proposed:* nothing is decided for the account by that notice alone ("Customer success learns that an account's service has stopped"; graph edge; `pt:journey/stopped-service-enquiry`, stage 3).
5. A customer who asks after payment is told, from the status, that service has resumed; the team resumed nothing ("A customer is told that service has resumed"; `pt:journey/stopped-service-enquiry`, stage 4).
6. A customer who has paid and whose service is not yet resumed is told "paid, resumption pending", *Proposed:* answered from the status without a person approving it first; the team resumes nothing, and a resumption still pending after a set time (draft: 4 hours after the payment is confirmed; open register 3, P-33, needs evidence) is an incident for Revenue collection & billing operations, not here ("A paid customer whose service is not yet resumed is told that resumption is pending"; Finance & Investor Relations 6).
7. A customer who asks whether its subscription will end because of the stop is told that a subscription stopped for non-payment ends 90 days after the stop, with in-app and email reminders at 30 and 60 days, is ended by Revenue collection & billing operations and is then off-boarded ("A customer is told what happens to a long-stopped subscription"; Finance & Investor Relations 6; open register 3, P-34, The Board, 10 December 2026, draft, needs evidence). The answer rests on P-34 as decided draft policy; it states the rule, not a date billing has not shown the team (open register 4, pt4-022; open question 5).

It promises nothing about the steps a customer takes to pay, or whether customer success acts on a stopped account (open questions 2 and 5).

## Error behaviour

`pt.not-permitted.service-stop-sits-in-central-billing`, `pt.declined.customer-credit-not-agreed`, `pt.not-found.subscription-payment-terms-not-found` and `pt.not-found.support-request-not-found` exist. `pt.undecided.off-boarding-after-non-payment` is no longer raised here: P-34 is decided as draft policy, so the answer states its rule (open register 4, pt4-022); the code is for the steward to retire. `pt.provider-unavailable.stopped-service-status-unreadable`, `pt.undecided.restoration-steps-not-published`, `pt.undecided.credit-or-refund-for-stopped-account` and `pt.undecided.plan-state-handover-not-agreed` are new and proposed in the notes. `pt.undecided.stopped-service-dispute-route` is no longer used: disputes of a stop go to Revenue collection & billing operations (steward survey, Finance & Investor Relations 6). No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team is asked to stop, resume or waive service for non-payment, or to tell the customer of a stop | `pt.not-permitted.service-stop-sits-in-central-billing` | Nothing is done here (guarantee 2) | Leaves it to Revenue collection & billing operations (Management Team) |
| The customer asks to pay later, on credit | `pt.declined.customer-credit-not-agreed` | No credit is given (guarantee 2) | Is pointed to card on file or prepayment |
| *Proposed.* The stopped-service status is looked for and none is recorded for the customer | `pt.not-found.subscription-payment-terms-not-found` | No stop is stated to the customer | The enquiry is handled as an ordinary support request |
| *Proposed.* The status cannot be read when an answer is due | `pt.provider-unavailable.stopped-service-status-unreadable` | No answer is given on a guess about the status (*Proposed* shape) | The Support specialist takes the case; try again |
| *Proposed.* An enquiry or recorded answer is looked for and none is held | `pt.not-found.support-request-not-found` | Nothing is returned | Checks which enquiry is meant |
| *Proposed.* The customer asks how exactly to pay to restore service, and no steps are published to the team | `pt.undecided.restoration-steps-not-published` | Payment is named as what restores service; no steps are invented | Stops and raises the open question (open question 2) |
| The team is asked to decide a dispute of the stop itself | `pt.not-permitted.service-stop-sits-in-central-billing` | Nothing is decided here (guarantee 3) | Sends the dispute to Revenue collection & billing operations |
| *Proposed.* The customer asks for a service credit or refund on a stopped account | `pt.undecided.credit-or-refund-for-stopped-account` | Nothing is promised to the customer | Stops and raises the open question (open question 6) |
| *Proposed.* The plan or subscription state is needed from Pricing & subscriptions and no context-map row carries it | `pt.undecided.plan-state-handover-not-agreed` | The answer rests on the stopped-service status only | Stops and raises the open question (open question 3) |

## Rules enforced

- `pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment`: guarantee 2 and its errors; precondition 1 (the status comes from central billing).
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: named for the enquiry and the recorded answer; no requirement is published for them.
- Guarantees 1 and 3 rest on the graph's candidate mode and mode reason; guarantees 4 and 5 on the graph edge and `pt:journey/stopped-service-enquiry`. No catalog rule states them.

## Related capabilities

Edges within `mgmt:journey/non-payment-stop-and-resume` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Stopped-service customer handling | requires | Non-payment service stop (`mgmt:capability/non-payment-service-stop`) | Precondition 1 holds only because central billing stopped or resumed the service and shows the status to the team (graph description; context-map row) |
| Stopped-service customer handling | parallel_with | Account health monitoring (`pt:capability/account-health-monitoring`) | Both stage 4; each reads the stopped-service status and neither uses the other's output |
| Stopped-service customer handling | precedes | Customer off-boarding (`pt:capability/customer-off-boarding`) | Stage 4 before stage 5. Mere order: off-boarding starts when Revenue collection & billing operations ends a subscription stopped past the set period (Finance & Investor Relations 6), not on anything this capability produces |

## Links

- Capability entry: [`../capabilities/stopped-service-customer-handling.md`](../capabilities/stopped-service-customer-handling.md)
- Specification: [`../specifications/stopped-service-customer-handling.feature`](../specifications/stopped-service-customer-handling.feature)
- Rules: [`subscription-fees-by-card-on-file-or-prepayment`](../policies/subscription-fees-by-card-on-file-or-prepayment.md), [`privacy-requirements-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md)
- Decisions: Product Team domain map, Decisions from review, "Who decides customer credit and what happens on non-payment?" and "Who stops and resumes service on non-payment, and who tells the customer?"
- Cross-domain contracts it relies on: [`revenue-collection-billing-operations-to-customer-support-stopped-service-status`](../../../management/knowledge-catalog/contracts/revenue-collection-billing-operations-to-customer-support-stopped-service-status.md) (Management Team, receiving side).

## Open questions

1. How the team reads the stopped-service status (directly, or through the embedded billing integration). Needs agreement from `mgmt-finance-investor-relations`.
2. The steps a customer takes to restore service; billing holds them and none is published to the team.
3. No context-map row carries the plan and subscription state from Pricing & subscriptions to Customer support. Needs agreement from `pt-go-to-market`.
4. Settled for a dispute of the stop (steward survey, Finance & Investor Relations 6): it goes to Revenue collection & billing operations. The context-map row is drawn; no cross-domain contract is written for it yet.
5. Whether customer success acts on a stopped account. When a stopped subscription passes to off-boarding is settled (Finance & Investor Relations 6: after a set period, once Revenue collection & billing operations ends it), and the period is set as draft: 90 days, with reminders at 30 and 60 days (open register 3, P-34). Settled for the answer (open register 4, pt4-022): P-34 is decided as draft policy, so the customer is told its rule (90 days after the stop, reminders at 30 and 60 days) and `pt.undecided.off-boarding-after-non-payment` retires. Still open: whether billing shows the team the stop date, so that an exact end date could be told; until it does, only the rule is told.
6. Whether a service credit or refund may be considered for a stopped account.
7. What is kept of the enquiry and answer, who may read it and for how long. What the law requires (US federal and the states involved, not listed; Canada federal and provincial) has no source in the RAG.
