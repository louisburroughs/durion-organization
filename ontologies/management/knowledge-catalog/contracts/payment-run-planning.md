---
id: mgmt:catalog/contract/payment-run-planning
status: accepted
steward: mgmt:role/treasurer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/payment-run-planning
graph_nodes: [mgmt:capability/payment-run-planning]
sources:
  - mgmt:catalog/capability/payment-run-planning
  - mgmt:catalog/specification/payment-run-planning
  - mgmt:catalog/contract/cash-flow-and-treasury-management
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance other 16)
---

# Payment run planning: capability contract

Promises Payables, and the rest of Finance & Investor Relations, that a payment run to execute is one that fits within the cash plan and that a role holder has approved. It covers scheduling a run and its approval; it executes no payment, moves no cash and releases no run. All payments due, tax included, come to it through Payables, and the release under the bank mandate sits in Treasury controls administration, with a role separate from scheduling and paying (Finance & Investor Relations 4). For a payroll, Capital planning approves the funding here, Treasury controls administration releases it under the bank mandate, Payroll & benefits runs the payroll and Payables pays (Human Resources 14); no context-map row yet links Capital planning and Payroll & benefits.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The cash plan | The approved cash forecast (Management glossary, "Cash plan") | Capital planning (cash flow and treasury management; same subdomain) | no | always |
| The payments due for the run | Every payment due, tax payments included (Finance & Investor Relations 4), and a settlement, judgment or penalty the corporation owes (Risk & Compliance other 16). *Proposed:* Open: which Payables capability takes in a payment due that is not a supplier's or an employee's. Open: as totals or payment by payment (entry, open question 7) | Payables (same domain); held there. No payment due comes from another subdomain | Only what a payment needs (Finance & Investor Relations other 17); yes if a payment due names an employee or a supplier who is an individual | always, for a run Payables executes |
| The payroll due for the pay period | What a calculated payroll needs funded, for approval here (Human Resources 14). *Proposed:* Open: whether it is a total (entry, open question 7); no context-map row carries it yet | Payroll & benefits (Human Resources), which runs the payroll; what a named person is paid stays there | Open; no if a total | when the run is for a payroll |
| The approval or the decline of a prepared run | A role holder's approval of the run. *Proposed:* a decline | Treasurer (`mgmt:role/treasurer`); the release sits in Treasury controls administration (Finance & Investor Relations 4) | no | always, before a run stands |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The prepared payment run, awaiting approval | A run scheduled against the cash plan | Treasurer | as the payments due |
| The approved payment run | A payment run to execute (context map: "Payment runs") | Payables (same domain) | as the payments due |
| The approved payment run, for release | The run to be released under the bank mandate (Finance & Investor Relations 4) | Treasury controls administration (same subdomain) | as the payments due |
| That the payroll funding is approved within the cash plan | The approved payroll funding, passed for release under the bank mandate and then paid by Payables (Human Resources 14). *Proposed:* No context-map row carries it to Payroll & benefits yet | Treasury controls administration (same subdomain), for release; Payables (same domain), which pays; *Proposed:* Payroll & benefits (Human Resources), told that the payroll is funded | no |

## Preconditions

1. An approved cash forecast exists as the cash plan (`mgmt:capability/cash-flow-and-treasury-management`, guarantees 1 and 2; "No payment run is scheduled without an approved cash plan").
2. The payments due for the run have been supplied (graph, the Payables specialist's contribution; entry, Exceptions; "An approved payment run within the cash plan is passed to Payables to execute").
3. For passing a run on: the prepared run fits within the cash plan ("A payment run that does not fit within the cash plan is not passed on"; context map, "Payments are made within the cash plan").

## Guarantees

1. Once a role holder has approved it, a payment run that fits within the cash plan is passed to Payables as a payment run to execute ("An approved payment run within the cash plan is passed to Payables to execute").
2. *Proposed.* A prepared run does not stand, and is given to nobody as a payment run to execute, until a role holder has approved it ("A prepared payment run does not stand until a role holder approves it"; rests on the capability's candidate mode).
3. No payment run is scheduled without an approved cash plan ("No payment run is scheduled without an approved cash plan").
4. A run whose payments due do not fit within the cash plan is not passed on to be executed; neither the payments due nor the cash plan is changed ("A payment run that does not fit within the cash plan is not passed on").
5. Nothing in this contract executes a payment, moves cash or releases a run; the release is made in Treasury controls administration by a role holder who neither scheduled the run nor pays from it ("Scheduling a run does not release it"; Finance & Investor Relations 4).
6. Every payment due in a run, tax payments included, came through Payables ("Every payment due, tax included, comes through Payables").
7. A payroll's funding is approved here and passed to Treasury controls administration for release, and Payables pays it; payroll taxes are remitted on time even when a payment fails ("A payroll's funding is approved here and released under the bank mandate"; Human Resources 14).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No approved cash forecast exists as the cash plan | `mgmt.not-ready.cash-forecast-not-approved` | No run is scheduled (guarantee 3) | Takes a prepared forecast to approval (cash flow and treasury management contract) |
| The payments due for the run have not been supplied | `mgmt.not-ready.payments-due-not-supplied` | No run is scheduled | Obtains the payments due, then starts again |
| *Proposed.* A payment run to execute is asked for, or is to be passed on, and no role holder has approved the run | `mgmt.not-ready.payment-run-not-approved` | Nothing is given as a payment run to execute (guarantee 2) | Takes the prepared run to approval |
| *Proposed.* A payment run is asked for and none has been prepared | `mgmt.not-found.payment-run-not-prepared` | Nothing is returned as a run | Asks for a run to be prepared |
| The payments due for the run do not fit within the cash plan | `mgmt.declined.payment-run-outside-cash-plan` | Nothing is passed on; payments due and the cash plan are unchanged (guarantee 4) | Has the run prepared again so that it fits. Which payments wait is open |
| *Proposed.* The role holder declines a prepared run | `mgmt.declined.payment-run-not-approved` | The run does not stand; nothing is passed on | Has the run prepared again and proposes it |
| *Proposed.* Which payments wait when the payments due do not fit must be chosen | `mgmt.undecided.payments-held-outside-cash-plan` | Nothing is assumed; no payment is put ahead of another | Stops and raises the open question (entry, open question 4) |
| The release of a run under the bank mandate is asked for here | None: the approved run is passed to Treasury controls administration (Finance & Investor Relations 4) | No cash is moved here (guarantee 5) | Asks Treasury controls administration to release it |
| A payment due is offered from a subdomain other than Payables | `mgmt.not-permitted.payment-due-outside-payables` | It is not taken into the run (guarantee 6) | Routes it through Payables |
| *Proposed.* When a run is to be made, or what one run may carry, is needed and not defined | `mgmt.undecided.payment-run-schedule-not-defined` | Nothing is assumed | Stops and raises the open question (entry, open question 3) |
| A shortfall shows above the risk appetite | None: it is not an error of this contract. Cash flow and treasury management reports it, and a shortfall above appetite triggers the immediate report to Governance and the board (Finance & Investor Relations 4; Management domain map, Decisions from review, "What follows when the reported risk position goes above the appetite?"; `mgmt:catalog/contract/risk-appetite-reporting`, guarantee 6). `mgmt.undecided.forecast-shortfall-escalation` is retired (open register 2, Confirmation 16) | No run is scheduled outside the cash plan (guarantee 4) | Has the run prepared again so that it fits |

## Rules enforced

- Management context map, section 1, Capital planning to Payables, "Payment runs": "Payments are made within the cash plan" (no catalog entry): preconditions 1 and 3, guarantees 1, 3 and 4.
- *Proposed.* The capability's candidate mode (graph: "releasing money needs an authorised role holder's approval each run"): guarantee 2. A candidate, not a rule.
- Management context map, Governance to Capital planning, "Signing authority and the bank mandate" (no catalog entry): bears on release; guarantee 5 holds until the authority is recorded.

## Related capabilities

Edges to other capabilities of the journey *Running a payroll*.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Payment run planning | requires | Cash flow and treasury management (`mgmt:capability/cash-flow-and-treasury-management`) | Precondition 1 (an approved cash forecast exists as the cash plan) holds only because that capability produced it (its guarantees 1 and 2); both are in stage 4 |
| Payroll processing (`mgmt:capability/payroll-processing`) | precedes | Payment run planning | Order only: stage 3 (calculation of pay) comes before stage 4 (funding and payment). The payroll processing contract covers the set-up of a new employee and no pay run, so nothing in a contract produces the payroll due yet |

No edge is reported to payroll tax withholding (stages 3 and 5) or to team and consolidated bookkeeping (stage 6): no source shows that either takes anything from a payment run in this journey.

## Links

- Capability entry: [`../capabilities/payment-run-planning.md`](../capabilities/payment-run-planning.md)
- Specification: [`../specifications/payment-run-planning.feature`](../specifications/payment-run-planning.feature)
- Rules: none in the catalog; the context-map rows above.
- Decisions: Management domain map, Decisions from review, "Who keeps the corporation's own records and the list of who may bind it": Capital planning operates the bank controls under Governance's authority.
- Cross-domain contracts it relies on: none. The link Capital planning to Payables is inside Finance & Investor Relations, which may share a model. The link Governance to Capital planning ("Signing authority and the bank mandate") has no contract; it is Governance's to write. No context-map row links Payroll & benefits and Capital planning.

## Open questions

1. The release sits in Treasury controls administration, with a role separate from scheduling and paying (Finance & Investor Relations 4). Whether two authorizations are needed is the bank mandate's content, kept in Governance and not recorded here.
2. *Settled* (Human Resources 14): Capital planning approves the payroll funding, Treasury controls administration releases it, Payroll & benefits runs the payroll and Payables pays; payroll taxes are remitted on time even when a payment fails. Still open: the context-map row between Payroll & benefits and Capital planning, and which capability remits payroll taxes when a payment fails (Payroll tax withholding is Human Resources').
3. When runs are made and what one run carries (entry, open question 3).
4. Which payments wait when the payments due do not fit, and what "within the cash plan" is measured against (entry, open questions 4 and 5).
5. What follows a decline (entry, open question 6); the Treasurer approves a run.
6. Whether the payments due and the payroll due are totals or item-level facts about persons (entry, open question 7).
7. Settled: this contract schedules and approves; Treasury controls administration releases (Finance & Investor Relations 4). The graph needs `payment-run-planning precedes treasury-controls-administration` if it lacks it.
