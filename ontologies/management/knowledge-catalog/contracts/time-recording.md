---
id: mgmt:catalog/contract/time-recording
status: accepted
steward: mgmt:role/payroll-and-benefits-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/time-recording
graph_nodes: [mgmt:capability/time-recording]
sources:
  - mgmt:catalog/capability/time-recording
  - mgmt:catalog/specification/time-recording
  - mgmt:catalog/capability/employee-record-keeping
  - mgmt:catalog/contract/leave-administration
  - mgmt:catalog/contract/payroll-processing
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - mgmt:catalog/policy/employment-and-payroll-records-kept
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 7)
---

# Time recording: capability contract

Promises payroll that the time employees worked in a closed pay period is recorded and supplied, promises an employee that their time record meets only the rules published for where they work, and promises a wage-complaint investigation that the time records are available to it. It calculates no pay. Time is recorded for every employee (guarantee 6); it does not say who records it: no decision covers that.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| That the employment record is open, and where the person works | A fact about the employee, and the work location | Employee record keeping (Employment & separation); held there | yes | always |
| *Proposed.* Time worked | The time an employee worked. Open: who records it, and whether anyone confirms it (entry, open question 2) | Open; held in Payroll & benefits | yes | when time is recorded |
| The wage and hour rules that apply where the person works | Published obligations and their controls | Compliance (obligations register publication) | no | when a time record is checked against the rules |
| That a pay period has closed | Which pay period. Open: the pay period is not recorded (entry, open question 4) | Payroll & benefits | no | when time worked is supplied to payroll |
| That a wage complaint is under investigation, and for which employee | A fact about the employee | Employee relations investigator (Employment & separation) | yes | when time records are read for an investigation |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The time record | Time worked by the employee | Payroll & benefits; held there | yes |
| The time worked in the pay period | Time worked by each employee in a closed pay period, for the calculation of pay. Open: its content (entry, open question 3) | Payroll processing (Payroll & benefits) | yes |
| The time records for an investigation | The time records of the employee the wage complaint concerns | Employee relations investigator (Employment & separation) | yes |

## Preconditions

1. The employee's employment record is open and states where the person works (`mgmt:capability/employee-record-keeping`, contract guarantee 1; "Time worked is recorded for an employee"; "Time records follow the rules published for where the person works").
2. Where a time record is checked against the rules: Compliance has published the wage and hour rules for the place where the person works (`mgmt:capability/obligations-register-publication`; "Time records follow the rules published for where the person works").
3. Where time worked is supplied to payroll: the pay period has closed (`mgmt:journey/payroll-run`, trigger; "Time worked in a closed pay period is supplied to payroll").

## Guarantees

1. Time worked is recorded for the employee, in Payroll & benefits ("Time worked is recorded for an employee"; Management domain map, Decisions from review, time worked and leave).
2. A time record is stated to meet only the wage and hour rules published for the place where the person works; *Proposed:* no place is assumed; and the pay benchmark is never used as one ("Time records follow the rules published for where the person works"; "No wage and hour rules are assumed for a place that has none published").
3. When a pay period has closed, the time worked in it is supplied to payroll. Time recording calculates no pay, pays nothing and decides no pay ("Time worked in a closed pay period is supplied to payroll"; graph description).
4. The time records of an employee are available to the investigation of that employee's wage complaint ("Time records are available to the investigation of a wage complaint"; graph edge "use of time records in the investigation of wage complaints").
5. Time records stay inside Human Resources (same scenario; entry, Rules it depends on: "Personal data stays inside this domain").
6. Time worked is recorded for every employee, whatever the role and whether or not it is exempt ("Time is recorded for every employee whatever the role"; steward survey Human Resources 7).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No employment record is open for the person | `mgmt.not-found.employee-record-not-opened` (existing) | No time is recorded | Asks for the record to be opened (employee record keeping) |
| The record does not state where the person works | `mgmt.not-ready.work-location-not-recorded` (existing) | The time record is not stated to meet any rules; no place is assumed (guarantee 2) | Has the work location recorded |
| *Proposed.* No wage and hour rules are published for the place where the person works | `mgmt.not-ready.wage-and-hour-rules-not-published-for-work-location` | The time record is not stated to meet any rules (guarantee 2) | Asks Compliance for the rules for that place |
| *Proposed.* No time is recorded for the employee or the period asked about | `mgmt.not-found.time-record-not-found` | Nothing is returned or supplied for that employee | Checks the employee and the period, or has the time recorded |
| Time worked is asked to be supplied for a pay period that has not closed | `mgmt.not-ready.pay-period-not-closed` | Nothing is supplied to payroll | Waits for the pay period to close |
| *Proposed.* Which pay period applies, or when it closes, is asked | `mgmt.undecided.pay-period-not-defined` | No pay period is assumed | Stops and raises the open question (entry, open question 4) |
| *Proposed.* Who records time worked, or whether anyone must confirm it, is asked | `mgmt.undecided.time-record-source-and-confirmation` | The time is recorded as supplied | Stops and raises the open question (entry, open question 2) |
| *Proposed.* A time record already supplied to payroll is found to be wrong | `mgmt.undecided.time-record-correction` | The record supplied is not changed on this contract | Stops and raises the open question (entry, open question 5) |
| Time records are asked for from outside Human Resources | `mgmt.not-permitted.time-record-requested-outside-human-resources` | Nothing is returned (guarantee 5) | Asks Payroll & benefits; a government inquiry goes through Compliance |

## Rules enforced

- `mgmt:catalog/policy/obligations-published-once-for-every-domain`: precondition 2 and guarantee 2.
- `mgmt:catalog/policy/employment-and-payroll-records-kept` (external constraint, draft; US federal and Canada federal only): point 1 bears on what guarantee 1 records for a covered employee; no guarantee states the list or a retention period.
- The decision on time worked and leave (Management domain map, Decisions from review; no catalog rule): guarantee 1.
- "Personal data stays inside this domain" (Management domain map; no catalog entry): guarantee 5.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Time recording | precedes | Payroll processing (`mgmt:capability/payroll-processing`) | Guarantee 3: time worked is supplied before pay is calculated (`mgmt:journey/payroll-run`, stages 1 and 3). Reported as order only: payroll processing's contract has no input for time worked yet |
| Time recording | parallel_with | Leave administration (`mgmt:capability/leave-administration`) | Both are in stage 1 of `mgmt:journey/payroll-run`; no source orders them |
| Time recording | requires | Employee record keeping (`mgmt:capability/employee-record-keeping`) | Precondition 1. Not a capability of this journey |
| Time recording | requires | Obligations register publication (`mgmt:capability/obligations-register-publication`) | Precondition 2. Not a capability of this journey; both are in stage 3 of `mgmt:journey/wage-complaint` |

## Links

- Capability entry: [`../capabilities/time-recording.md`](../capabilities/time-recording.md)
- Specification: [`../specifications/time-recording.feature`](../specifications/time-recording.feature)
- Rules: [`../policies/obligations-published-once-for-every-domain.md`](../policies/obligations-published-once-for-every-domain.md), [`../policies/employment-and-payroll-records-kept.md`](../policies/employment-and-payroll-records-kept.md)
- Decisions: Management domain map, Decisions from review: "Who owns time worked, leave and the record of where people work?", "Who owns employee relations ...?"
- Cross-domain contracts it relies on: none exists. The context-map rows "Payroll tax and employment rules" (Compliance to Payroll & benefits) and "Facts and records for a government inquiry" (Payroll & benefits to Compliance) have no cross-domain contract. The first is Compliance's to write; the second is not used by this journey.

## Open questions

1. Whose time is recorded is settled (guarantee 6: every employee; steward survey Human Resources 7, as amended), so `mgmt.undecided.time-recording-coverage` is no longer used here (second open register, Confirmation 16, 10 December 2026). Who records it is open (entry, open question 2).
2. The input "That a pay period has closed" has no named source: the pay period is not recorded.
3. Whether the row "Payroll tax and employment rules" carries wage and hour rules (entry, open question 7). Precondition 2 names the obligations register, as the wage-complaint journey does.
4. Payroll processing's contract covers only the set-up of a new employee, so the `precedes` edge is reported from this side only.
5. The hand-over of time records to an investigation stays inside Human Resources (one domain, shared model). How the investigation is kept apart from the role whose own calculation is in question is a journey gap.
6. Whether a time record supplied to payroll may be corrected, and by whom (entry, open question 5).
