---
id: mgmt:catalog/contract/payroll-processing
status: accepted
steward: mgmt:role/payroll-and-benefits-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/payroll-processing
graph_nodes: [mgmt:capability/payroll-processing]
sources:
  - mgmt:catalog/capability/payroll-processing
  - mgmt:catalog/specification/payroll-processing
  - mgmt:catalog/capability/employee-record-keeping
  - mgmt:catalog/policy/published-roles-and-base-pay
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
---

# Payroll processing: capability contract

Promises that a new employee whose employment record is open is set up on payroll at the published base pay rate for the role, against the employee's team, without the set-up deciding any pay. It covers the set-up of a new employee only (`mgmt:journey/new-hire-employment`, stage 7); the pay run is not in this contract.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| That the employment record is open, and where the person works | A fact about the employee, and the work location | Employee record keeping (Employment & separation); held there | yes | always |
| The published role and its base pay rate | Published role; published pay rate | Role and pay frameworks (Talent acquisition) | no | always |
| The team the employee is a member of | Which team | Employee record keeping (Employment & separation). *Proposed:* Open: whether the record holds it (record entry, open question 1) | no | always |
| *Proposed.* How the employee is to be paid | *Proposed kind of fact.* Open: which facts the employee supplies (entry, open question 1) | The new employee; held in Payroll & benefits | yes | Open |
| A pay and reward decision for the employee | Pay and reward decision, within the published rates | Talent retention | yes | when one exists; none is recorded for a new hire, whose base pay is the published rate |
| That tax withholding is set up | A fact about the employee's payroll set-up | Payroll tax withholding (Payroll & benefits) | yes | *Proposed:* Open: whether the employee counts as on payroll before it (same journey stage) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| That the employee is on payroll | A fact about the employee; the payroll data stays in Payroll & benefits | *Proposed:* Open: the journey's hand-over (stage 9) needs it, and new-hire intake's contract names no such input (entry, open question 4) | yes |

## Preconditions

1. The employee's employment record is open and states where the person works (`mgmt:capability/employee-record-keeping`, guarantee 1; "A new employee is set up on payroll at the published rate for the role").
2. The employee holds a published role with a published base pay rate (`mgmt:capability/role-and-pay-frameworks`; same scenario).

## Guarantees

1. The employee is on payroll, and the base pay set up is the published rate for the employee's published role ("A new employee is set up on payroll at the published rate for the role").
2. The set-up sets, negotiates and adjusts no pay; a pay and reward decision comes only from Talent retention, within the published rates ("Setting an employee up on payroll does not decide the employee's pay").
3. The set-up states which team the employee is a member of, so that the employee's payroll cost can be recorded in that team's books ("A new employee's pay can be recorded in the books of the employee's team").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No employment record is open for the person | `mgmt.not-found.employee-record-not-opened` | The person is not set up on payroll | Asks for the record to be opened (employee record keeping) |
| The record does not state where the person works | `mgmt.not-ready.work-location-not-recorded` | The person is not set up on payroll | Waits for the work location to be recorded |
| The role the employee holds is not a published role | `mgmt.not-found.role-not-published` | No rate is set up (guarantee 1) | See the role and pay frameworks contract |
| *Proposed.* A fact the set-up needs has not been supplied | `mgmt.not-ready.payroll-set-up-facts-missing` | The person is not reported as on payroll | Supplies the fact. Open: which facts (entry, open question 1) |
| *Proposed.* The person works in a high-wage area of the US | `mgmt.undecided.high-wage-area-adjustment` | The published rate is set up (guarantee 1) | Uses the published rate; the question is parked |
| *Proposed.* The tax withholding set-up cannot be completed | the withholding contract's own code, passed on | See the [payroll tax withholding contract](payroll-tax-withholding.md) | See that contract |
| *Proposed.* The person withdraws before employment starts, after the set-up | `mgmt.withdrawn.selected-person-withdrew` | Open: what happens to the set-up is not recorded | Open |

## Rules enforced

- `mgmt:catalog/policy/published-roles-and-base-pay` (points 2, 5 and 6): precondition 2, guarantees 1 and 2.
- "Payroll pays what retention decides" (Management context map; no catalog rule): guarantee 2.
- "Payroll is recorded in each team's books" (Management context map; no catalog rule): guarantee 3.
- `mgmt:catalog/policy/payroll-tax-withholding-for-a-new-employee`: external constraint (US federal and Canada federal only); bears on the input "That tax withholding is set up".
- `mgmt:catalog/policy/new-hire-reporting-to-the-state-directory`: external constraint (US federal only); no output carries the report yet.
- `mgmt:catalog/policy/employment-and-payroll-records-kept`: external constraint (US federal and Canada federal only) on the pay records kept; no guarantee states it yet.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Payroll processing | requires | Employee record keeping (`mgmt:capability/employee-record-keeping`) | The set-up uses the record, including where the person works (precondition 1; the graph: "use of the record, including where each person works, to pay, tax and enrol people") |
| Payroll processing | requires | Role and pay frameworks (`mgmt:capability/role-and-pay-frameworks`) | The base pay set up is the published rate for the role (precondition 2) |
| Payroll processing | parallel_with | Payroll tax withholding (`mgmt:capability/payroll-tax-withholding`) | Both are in stage 7 of `mgmt:journey/new-hire-employment`; no source orders them |
| Payroll processing | parallel_with | Benefits administration (`mgmt:capability/benefits-administration`) | Both are in stage 7 of the same journey. In `mgmt:journey/benefits-enrolment-and-claims` the adjustment of payroll deductions follows the enrolment; see Open questions |

## Links

- Capability entry: [`../capabilities/payroll-processing.md`](../capabilities/payroll-processing.md)
- Specification: [`../specifications/payroll-processing.feature`](../specifications/payroll-processing.feature)
- Rules: [`../policies/published-roles-and-base-pay.md`](../policies/published-roles-and-base-pay.md)
- Decisions: Management domain map, Decisions from review, "How are roles and base pay set?", "How can team members earn more than base pay?", "Who owns time worked, leave and the record of where people work?", "Who runs the corporation's HR/payroll and finance systems?"
- Cross-domain contracts it relies on: none exists. The context-map rows "Payroll tax and employment rules" (Compliance to Payroll & benefits) and "Payroll costs" (Payroll & benefits to Accounting & financial reporting) have no cross-domain contract; the second is used by the pay run, not by this set-up.

## Open questions

1. Whether the benefits deductions must be set up before the employee counts as on payroll: this journey lists the three set-ups in one stage, and `mgmt:journey/benefits-enrolment-and-claims` puts the deduction after the enrolment.
2. Who receives "that the employee is on payroll" (Outputs).
3. Which facts the employee supplies, the pay cycle and a first pay for part of a cycle (entry, open questions 1 and 2).
4. Guarantee 3 rests on the context-map row and a decided scenario; how a team is named in the books is Accounting & financial reporting's side (`mgmt-finance-investor-relations`).
