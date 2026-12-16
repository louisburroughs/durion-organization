---
id: pt:catalog/contract/customer-off-boarding
status: accepted
steward: pt:role/customer-success-partner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/customer-off-boarding
graph_nodes: [pt:capability/customer-off-boarding]
sources:
  - pt:catalog/capability/customer-off-boarding
  - pt:catalog/specification/customer-off-boarding
  - pt:catalog/policy/team-carries-out-customer-off-boarding
  - pt:catalog/policy/team-keeps-its-customer-contract-register
  - pt:catalog/contract/subscription-order-handling
  - pt:catalog/contract/product-retirement-execution
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/contract/contract-ending-and-transfer-support
  - mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 9)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 13)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 13)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 9)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 6)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-34, pt3-046 code 40, pt3-048)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (pt5-063)
---

# Customer off-boarding: capability contract

Promises a departing customer that the end of its subscription is carried out by the published off-boarding process, whose data rules, legal holds and contract obligations bind the team, that nothing irreversible happens to its service or its data until a person has approved the case, and that its data is returned, kept or deleted only as the data rules say. It promises Records management & retention that data a legal hold or the retention schedule keeps is not deleted, and it promises Pricing & subscriptions, DevOps and the Management Team that off-boarding calls for the ending of the subscription, the closure of the environment and the stopping of billing where each sits and does none of them itself. It states no law. The grouping of inputs and outputs, and the name "off-boarding case", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The ending | That a customer has cancelled or does not renew, that a subscription stopped for non-payment has been ended after the set period, or that the product's retirement requires every customer to be off-boarded | External party: customers (context map, section 3, "renewals, reviews"); Customer success & accounts (a recorded non-renewal, also recorded in the customer contract register in Sales & customer contracts; steward survey, Legal 9); Revenue collection & billing operations, Management Team (a subscription stopped past the set period and ended; steward survey, Finance & Investor Relations 6); Product succession & continuity (a decided retirement; context-map row "One off-boarding case per customer on a retirement", steward survey, Customer Experience 9) | Open: yes where the customer is a person or a contact person is named | always |
| What the contract obliges at the end | The signed contract's ending terms | Sales & customer contracts (customer contract register; graph: "source of the signed contract and what it obliges at the end"). Open: no context-map row | Open, as above | always |
| The off-boarding process | The process the team carries out: its binding parts (the data rules, legal holds and contract obligations inside it) and the rest, a service the team may depart from with a recorded reason. At each ending the published process is read; it is not developed again (steward survey, Legal 13) | Contract support, Business Support Team (context map, section 4: "The customer off-boarding process the team carries out") | no | always |
| The data rules | What is returned, kept or deleted, and whether a legal hold covers any of it | Records management & retention, Business Support Team (context map, section 4: "Data rules for customer off-boarding (what is returned, kept or deleted)") | no | before any data is returned or deleted |
| The tools that automate off-boarding | The tools the team runs on its own product | Automation & agent tooling, Technical Team (context map, section 4: "Tools that automate customer off-boarding") | no | *Proposed:* Open (open question 1) |
| What the customer agrees on data return | What it wants returned and how | External party: customers (*Off-boarding a customer*, stage 3) | yes; the customer's contact; held in Customer success & accounts | before data is returned |
| The approval of the case | Approved or declined | Customer success partner | no | before anything irreversible |
| *Proposed.* That a step has been done where it sits | That the subscription is ended, billing stopped, the environment closed, the data returned, kept or deleted | Pricing & subscriptions; Revenue collection & billing operations (Management Team); DevOps. Open: no context-map row carries any of them back | no | to record completion |
| The reasons for leaving | What the customer says in the exit conversation | External party: customers | Open: yes where a person is named | when the customer gives them |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The off-boarding case | The ending, what the contract obliges at the end, the steps of the process and how the data rules apply to this customer | Customer success partner | Open, as above |
| The call to end the subscription | That the customer is off-boarded; for a subscription central billing has already ended after the set period, billing's end date, so that the end is recorded and the subscription is never ended again (open register 5, pt5-063) | Pricing & subscriptions (Subscription order handling, input "That the customer is off-boarded", received by `pt:operation/subscription-order-handling/record-subscription-end`), on the row "Customer success & accounts → Pricing & subscriptions", widened to off-boarding and to billing's end date (open register 3, pt3-048; open register 5, pt5-063) | Open, as above |
| The call to close the environment | That the customer's environment and access are to be closed and its data returned or deleted | DevOps (Customer environment closure; *Closing a departing customer's environment*, stage 1), on the row "Per-customer environment closure call" (Customer Experience 9) | Open, as above |
| *Proposed.* The call to stop billing | That billing on the ended subscription is to stop | Revenue collection & billing operations, Management Team (graph: "stopping of billing on the ended subscription"). Open: no context-map row; billing data already crosses from Pricing & subscriptions (open question 2) | Open, as above |
| The reasons for leaving | What the customer said, with any contact person removed | Customer feedback & discovery (graph: "destination of the reasons customers give for leaving"; same domain) | no: a reason that names a contact is passed on with the contact removed (steward survey, Customer Experience 8) |
| Notice that reasons were held back | That a reason naming a contact was passed on with the contact removed | Customer success partner | no |
| A departure from the process | That the team departed from a part of the process that does not bind it, and the reason | *Proposed:* Recorded with the off-boarding case (*Proposed*: where a team records it is not stated); Contract support, Business Support, through its feedback on the process (steward survey, Legal 13) | no |
| Confirmation of completion | That the off-boarding is complete | External party: customers; for a retirement, the Retirement coordinator (Product retirement execution, input "That a step has been done where it sits") | Open, as above |

## Preconditions

1. There is an ending: the customer has cancelled or does not renew (a non-renewal recorded in the customer contract register), Revenue collection & billing operations has ended a subscription stopped for non-payment past the set period, or the Management Team has decided to retire the product (scenarios "A customer non-renewal goes to off-boarding", "A subscription stopped past the set period is off-boarded",  "An off-boarding is carried out by the published process and ends complete" and "Every customer of a product is off-boarded only on a retirement the Management Team has decided").
2. The off-boarding process has been supplied to the team (scenario "An off-boarding is carried out by the published process and ends complete"; `bss:capability/off-boarding-process-development`).
3. To return or delete customer data: the data rules are available, and no legal hold or retention rule keeps the data that is to be deleted (same scenario; scenario "Customer data under a legal hold or kept by the retention schedule is not deleted"; `bss:capability/subscription-end-data-handling`).
4. *Proposed.* To call for the ending of the subscription, the closure of the environment or the return or deletion of data: the Customer success partner has approved the off-boarding case (scenario "Nothing irreversible happens until a person has approved the case").
5. To record the off-boarding as complete: the subscription is ended, the environment is closed and the data is returned, kept or deleted as the data rules say (scenario "An off-boarding is carried out by the published process and ends complete"). Open: whether the stopping of billing and the recording of reasons are conditions too (open question 6).
6. For a retirement: a case is opened for each customer, and the closure of that customer's environment is called for only on its own approved case (scenarios "A product retirement opens one off-boarding case per customer" and "In a retirement each customer's environment closure is called for and approved per customer"; steward survey, Customer Experience 9).

## Guarantees

1. The off-boarding follows the process published by Contract support, read at each ending. Its binding parts (the data rules, legal holds and contract obligations inside it) are kept as constraints; the team departs from any other part only with a recorded reason ("An off-boarding is carried out by the published process and ends complete"; "A departure from a part that does not bind is recorded with its reason"; steward survey, Legal 13).
2. *Proposed.* Nothing irreversible is called for (the ending of the subscription, the closure of the environment, the return or deletion of data) until the Customer success partner has approved the case; a prepared case changes nothing ("Nothing irreversible happens until a person has approved the case"; rests on the candidate mode).
3. Customer data is returned, kept or deleted only as the data rules say; data a legal hold or the retention schedule keeps is kept, and the off-boarding is not recorded as complete on the ground that it was deleted ("Customer data under a legal hold or kept by the retention schedule is not deleted").
4. Off-boarding ends no subscription, closes no environment and stops no billing itself: it calls for each where it sits (Pricing & subscriptions, DevOps, Revenue collection & billing operations) and records that it was done ("An off-boarding is carried out by the published process and ends complete"; off-boarding rule, statement 2). In a retirement it carries out only the per-customer off-boarding case and calls for each customer's environment closure; every other step of the retirement sits in Product retirement execution, which holds the retirement plan and orders the switch-off, carried out by DevOps (steward survey, Product Evolution 13 and Customer Experience 9).
5. The off-boarding is recorded as complete only when precondition 5 holds, and completion is then confirmed to the customer (same scenario).
6. No customer is off-boarded on the ground of a retirement the Management Team has not decided; off-boarding decides no retirement ("Every customer of a product is off-boarded only on a retirement the Management Team has decided").
7. The reasons a customer gives for leaving are recorded and passed to Customer feedback & discovery ("The reasons a customer gives for leaving reach Customer feedback & discovery"). A reason that names a contact stays as given in the off-boarding record, is passed on with the contact removed, and the Customer success partner is told it was held back ("Leaving reasons that name a contact are passed on with the contact removed"; Business Support's privacy policy, which governs off-boarding directly; steward survey, Customer Experience 8).
8. It stops and resumes no service for non-payment, and *Proposed:* decides no service credit or refund (capability entry, Exceptions; no scenario).
9. A product retirement is off-boarded one customer at a time: one case per customer, and each environment closure called for and approved on that customer's case, never by one approval for the set ("A product retirement opens one off-boarding case per customer"; "In a retirement each customer's environment closure is called for and approved per customer"; Customer Experience 9).
10. A customer non-renewal recorded in the customer contract register goes to off-boarding; a written notice is prepared and signed only where the contract requires one ("A customer non-renewal goes to off-boarding"; steward survey, Legal 9).
11. A subscription stopped for non-payment is off-boarded only once Revenue collection & billing operations has ended it after the set period; off-boarding sets no period and ends no stopped subscription itself ("A subscription stopped past the set period is off-boarded"; steward survey, Finance & Investor Relations 6). The period is set as draft (open register 3, P-34, The Board, 10 December 2026; needs evidence): the subscription ends 90 days after the stop, with in-app and email reminders at 30 and 60 days, and then Customer success & accounts off-boards the customer. The ending arrives from central billing as "The end of a long-stopped subscription"; the off-boarding carries billing's end date to `pt:operation/subscription-order-handling/record-subscription-end` on the widened row, which records the end and never ends the subscription again (open register 5, pt5-063, draft).

## Error behaviour

`pt.declined.customer-data-under-legal-hold`, `pt.not-ready.product-retirement-not-decided`, `pt.not-found.customer-contract-not-in-register`, `pt.not-permitted.matter-reserved-outside-team` exist; the other codes are new with this contract and are proposed in the notes. `pt.undecided.off-boarding-after-non-payment` is no longer used here: a subscription stopped past the set period is ended in Revenue collection & billing operations and then off-boarded (steward survey, Finance & Investor Relations 6). The Business Support code for a departure from a binding part is `bss.not-permitted.departure-from-binding-off-boarding-part` (steward survey, Legal 13). `pt.undecided.retirement-step-ownership` is no longer used here (open register 2, confirmation 16): which steps of a retirement sit here and which in Product retirement execution is decided (Product Evolution 13, Customer Experience 9), and a request to carry out a retirement step held elsewhere gives `pt.not-permitted.off-boarding-step-done-where-it-sits`. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An off-boarding is asked for and the customer has not cancelled, does not fail to renew, no stopped subscription has been ended after the set period, and no retirement is decided | `pt.not-ready.no-subscription-ending` | No case is prepared and nothing changes for the customer (guarantee 11) | Records the cancellation or non-renewal first; for a stopped subscription, waits for Revenue collection & billing operations to end it |
| Every customer of a product is to be off-boarded and the Management Team has not decided the retirement | `pt.not-ready.product-retirement-not-decided` | No customer is off-boarded on that ground (guarantee 6) | Waits for the Management Team's decision |
| Off-boarding is asked to decide a retirement | `pt.not-permitted.matter-reserved-outside-team` | Nothing is decided here (guarantee 6) | Takes it to Product portfolio management (Management Team) |
| *Proposed.* A case is to be prepared and the off-boarding process has not been supplied to the team | `pt.not-ready.off-boarding-process-not-published` | No case is prepared on an assumed process (guarantee 1). Open: what the team does meanwhile | Asks Contract support (Business Support Team) for the process |
| A case is to be prepared and the customer's contract is not in the register | `pt.not-found.customer-contract-not-in-register` | Nothing is assumed about what the contract obliges at the end | Has the register brought up to date in Sales & customer contracts |
| Customer data is to be returned or deleted and the data rules are not available | `pt.not-ready.off-boarding-data-rules-not-available` | No data is returned or deleted (precondition 3) | Asks Records management & retention (Business Support Team) for the data rules |
| Customer data is to be deleted and a legal hold or a retention rule keeps it | `pt.declined.customer-data-under-legal-hold` | The data is kept (guarantee 3) | Waits for Records management & retention to lift the hold or for the retention period to pass |
| *Proposed.* An irreversible step is called for and the Customer success partner has not approved the case | `pt.not-ready.off-boarding-case-not-approved` | Nothing is ended, closed, returned or deleted (guarantee 2) | Has the Customer success partner approve or decline the case |
| *Proposed.* The Customer success partner declines the prepared case | `pt.declined.off-boarding-case-not-accepted` | The case does not stand and nothing changes for the customer | Has the case prepared again, or leaves the customer's subscription as it is |
| The off-boarding is to be recorded as complete and a step is not done | `pt.not-ready.off-boarding-steps-not-complete` | The off-boarding is not recorded as complete and no completion is confirmed to the customer (guarantee 5) | Has the remaining step done where it sits, then asks again |
| Off-boarding is asked to end the subscription, close the environment or stop billing itself, to stop or resume service for non-payment, *Proposed:* to decide a credit or refund, or to carry out a step of a retirement other than the per-customer case and the call for that customer's environment closure | `pt.not-permitted.off-boarding-step-done-where-it-sits` | None of it is done here (guarantees 4 and 8) | Takes each to where it sits: Pricing & subscriptions, DevOps, Revenue collection & billing operations, the credit and refund decision in Customer success & accounts, or, for a retirement step, Product retirement execution in Product succession & continuity |
| *Proposed.* An off-boarding is looked for and none exists for the customer | `pt.not-found.off-boarding-not-found` | Nothing is changed | Checks whether an ending was recorded |
| *Proposed.* The stopping of billing is to be called for, or a confirmation is to come back, and no row carries it (narrowed, open register 3, pt3-046 code 40 and pt3-048: the closure of the environment and the ending of the subscription travel on their own rows) | `pt.undecided.off-boarding-handover-not-agreed` | Nothing passes on an unrecorded link | Stops and raises the open question (open question 2) |
| The team would depart from a binding part of the off-boarding process (its data rules, legal holds or contract obligations) | `bss.not-permitted.departure-from-binding-off-boarding-part` (Business Support) | The binding part is kept (guarantee 1) | Carries out the binding part; departs only from a part that does not bind, with a recorded reason |
| *Proposed.* It must be said what is returned, in what form or by when, or what notice the customer is owed, and no rule says | `pt.undecided.customer-data-return-terms` | Nothing is returned or deleted on an assumed term | Stops and raises the open question (open question 4) |
| One approval is offered to cover the environment closures of several customers of a retired product | `pt.not-permitted.retirement-closures-approved-as-a-set` | No closure is called for on it (guarantee 9) | Has each customer's case approved on its own |
| *Proposed.* The customer withdraws its cancellation before the subscription is ended | `pt.withdrawn.customer-withdrew-cancellation` | Nothing further is called for. Open: what happens to a step already done | Open (open question 7) |

## Rules enforced

- `pt:catalog/policy/team-carries-out-customer-off-boarding`: preconditions 2 and 3, guarantees 1 and 4. Which parts of the published process bind the team rests on the steward survey (Legal 13).
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: precondition 3 and guarantee 3.
- `mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team`: precondition 1 and guarantee 6.
- `pt:catalog/policy/team-keeps-its-customer-contract-register`: the input "What the contract obliges at the end" is read from the register.
- `pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment`: guarantee 8 (central billing stops service for non-payment).
- Guarantee 2 rests on the graph's candidate mode and its reason; no rule in a catalog states it.
- Business Support's privacy policy (bss:catalog/policy/privacy-requirements-published-once-for-every-team) governs off-boarding directly: guarantee 7 (steward survey, Customer Experience 8). Listed without a code link until the graph's `governed_by` edge from this capability is added.

## Related capabilities

Report only; proposed, not in a graph. Edges to capabilities of `mgmt:journey/product-succession-or-retirement`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Customer off-boarding | requires | Subscription-end data handling (`bss:capability/subscription-end-data-handling`) | Precondition 3 holds only because that capability supplied the data rules (stage 3 before stage 4; context-map row "Data rules for customer off-boarding") |
| Product succession and retirement (`mgmt:capability/product-succession-and-retirement`) | precedes | Customer off-boarding | Stage 2 before stage 4. Not `requires`: precondition 1 also holds for a cancellation or a non-renewal; within this journey the decision is the only ground |
| Contract ending and transfer support (`bss:capability/contract-ending-and-transfer-support`) | precedes | Customer off-boarding | Stage 3 before stage 4: the notices and terminations are prepared before customers are off-boarded. Mere order |
| Customer off-boarding | parallel_with | Product retirement execution (`pt:capability/product-retirement-execution`) | Both are stage 4; the retirement is recorded as complete only when customers have been off-boarded (that contract's input "That a step has been done where it sits") |

Not reported: an edge with Product handover (`pt:capability/product-handover`). It is at stage 4 as the alternative to a retirement (a succession or transfer), where no customer is off-boarded.

## Links

- Capability entry: [`../capabilities/customer-off-boarding.md`](../capabilities/customer-off-boarding.md)
- Specification: [`../specifications/customer-off-boarding.feature`](../specifications/customer-off-boarding.feature)
- Rules: [`../policies/team-carries-out-customer-off-boarding.md`](../policies/team-carries-out-customer-off-boarding.md), [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md), [`product-succession-and-retirement-reserved-to-the-management-team`](../../../management/knowledge-catalog/policies/product-succession-and-retirement-reserved-to-the-management-team.md), [`../policies/team-keeps-its-customer-contract-register.md`](../policies/team-keeps-its-customer-contract-register.md), [`../policies/subscription-fees-by-card-on-file-or-prepayment.md`](../policies/subscription-fees-by-card-on-file-or-prepayment.md)
- Decisions: Product Team domain map, Decisions from review, "Who owns the end of a customer subscription (off-boarding)?", "Which subdomains hold customer off-boarding in each team?", "How far do legal holds and the retention schedule reach?", "Who carries out a product retirement?" and "Who stops and resumes service on non-payment, and who tells the customer?"
- Cross-domain contracts it relies on: three context-map rows end in Customer success & accounts, each owned on the other side, and the tool design consumes their events (open register 2, confirmation 23): [`contract-support-to-customer-success-accounts-customer-off-boarding-process`](../../../business-support/knowledge-catalog/contracts/contract-support-to-customer-success-accounts-customer-off-boarding-process.md), [`records-management-retention-to-customer-success-accounts-data-rules-for-customer-off-boarding`](../../../business-support/knowledge-catalog/contracts/records-management-retention-to-customer-success-accounts-data-rules-for-customer-off-boarding.md) (Business Support) and [`automation-agent-tooling-to-customer-success-accounts-tools-that-automate-customer-off-boarding`](../../../technical/knowledge-catalog/contracts/automation-agent-tooling-to-customer-success-accounts-tools-that-automate-customer-off-boarding.md) (Technical Team). Inside the team, the other sides are [`subscription-order-handling`](subscription-order-handling.md) and [`product-retirement-execution`](product-retirement-execution.md).

## Open questions

1. The off-boarding process, the data rules and the tools are not in the repository or not built; what the team does when a subscription ends before they exist, and whether the tools are a condition of off-boarding at all.
2. Rows now drawn: "Product succession & continuity → Customer success & accounts: One off-boarding case per customer on a retirement" and "Customer success & accounts → DevOps: Per-customer environment closure call" (Customer Experience 9). The row "Customer success & accounts → Pricing & subscriptions" is widened to off-boarding and billing's end date (open register 3, pt3-048; open register 5, pt5-063), so the call to end the subscription has a row. Still no row carries the stopping of billing to Revenue collection & billing operations or a confirmation back, and none links Sales & customer contracts for off-boarding; whether billing stops on the billing data that already crosses from Pricing & subscriptions, or on a separate call, is not recorded (`pt.undecided.off-boarding-handover-not-agreed`, narrowed, open register 3, pt3-046 code 40).
3. Settled (steward survey, Finance & Investor Relations 6; open register 3, P-34, draft, needs evidence): a subscription stopped for non-payment ends 90 days after the stop, with in-app and email reminders at 30 and 60 days (sent from central billing, not from here), and is then off-boarded here.
4. What is returned, in what form and by when; what is kept and deleted, with what evidence; what notice or period of access the customer is owed. No legal point is stated; US federal and state law (states not listed), Canadian federal and provincial law and the customer contracts would bear on it and no source is in the RAG.
5. Settled (Customer Experience 9; Product Evolution 13; open register 2, confirmation 16): one case per customer here, each environment closure called for and approved per customer; Product retirement execution holds the retirement plan and orders the switch-off, DevOps carries it out, and Work planning schedules steps only.
6. Whether the stopping of billing and the recording of reasons are conditions of completion; a customer may give no reasons.
7. A withdrawn cancellation, a customer who does not answer on data return, and a credit or refund due at the ending.
8. Whether a case has one approval or one for each irreversible step. Settled for a retirement (Customer Experience 9): each customer's case is approved on its own.
9. Whether customer user accounts inside a product fall under Identity & access management or the Product Team alone, and how deletion reaches backups (journey gaps).
10. Guarantee 8 has no scenario.
11. Where a team records the reason it departs from a part of the process that does not bind it (steward survey, Legal 13, does not say); the off-boarding case is *Proposed*.
12. Whether a non-renewal's notice, where the contract requires one, is prepared before the case is approved (Legal 9 says only that it is prepared and signed where required).
