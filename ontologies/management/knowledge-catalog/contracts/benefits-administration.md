---
id: mgmt:catalog/contract/benefits-administration
status: accepted
steward: mgmt:role/payroll-and-benefits-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/benefits-administration
graph_nodes: [mgmt:capability/benefits-administration]
sources:
  - mgmt:catalog/capability/benefits-administration
  - mgmt:catalog/specification/benefits-administration
  - mgmt:catalog/capability/employee-record-keeping
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 18)
---

# Benefits administration: capability contract

Promises a new employee whose employment record is open that the person is enrolled, with the benefits provider, in the plans the person chose among those on offer, and that the payroll deductions match. It covers the enrolment of a new employee (`mgmt:journey/new-hire-employment`, stage 7) and what a failed renewal does to enrolments (steward survey Human Resources 18). It states no law: none is in the RAG.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| That the employment record is open, and where the person works | A fact about the employee, and the work location | Employee record keeping (Employment & separation); held there | yes | always |
| The benefit plans on offer | Which plans, as designed and contracted | Benefits programme design (Organizational well-being) | no | always |
| The employee's choice among the plans on offer | Which plans the employee chose. Open: what else a plan needs (for example facts about the employee's family) depends on the plans, which are not recorded | The new employee; held in Payroll & benefits | yes | always |
| *Proposed.* The provider's confirmation of the enrolment | That the employee is enrolled | Benefits & wellness providers (external party) | yes | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The enrolment | The employee's identity and the plans chosen. Open: which facts a provider needs (entry, open question 4) | Benefits & wellness providers (external party) | yes |
| The deductions that follow from the enrolment | What is to be deducted from the employee's pay for the plans | Payroll processing (Payroll & benefits) | yes |
| *Proposed.* That the employee is enrolled | A fact about the employee; the enrolment data stays in Payroll & benefits | The new employee. Open: who else is told before the hand-over to the team (entry, open question 5) | yes |

## Preconditions

1. The employee's employment record is open and states where the person works (`mgmt:capability/employee-record-keeping`, guarantee 1; "A new employee is enrolled in the benefit plans the employee chose").
2. Benefit plans are on offer (`mgmt:capability/benefits-programme-design`, a candidate capability in Organizational well-being; same scenario). Open: none is recorded.

## Guarantees

1. The employee is enrolled, with the benefits provider, in the plans the employee chose ("A new employee is enrolled in the benefit plans the employee chose").
2. The employee is enrolled only in plans that are on offer; the enrolment designs, adds and changes no plan ("Enrolment is only in plans that are on offer").
3. The deductions that follow from the enrolment are passed to payroll processing and match the plans the employee is enrolled in ("The payroll deductions match the enrolment").
4. When a plan's renewal fails, the current plan is extended and enrolments in it continue ("A failed renewal leaves enrolments in the current plans"; steward survey Human Resources 18).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No employment record is open for the person | `mgmt.not-found.employee-record-not-opened` | The person is not enrolled | Asks for the record to be opened (employee record keeping) |
| The record does not state where the person works | `mgmt.not-ready.work-location-not-recorded` | The person is not enrolled; no location is assumed | Waits for the work location to be recorded |
| *Proposed.* No benefit plan is on offer | `mgmt.not-ready.no-benefit-plan-on-offer` | Nobody is enrolled in a plan that is not on offer (guarantee 2) | Waits for Organizational well-being's programme; Open: what a new employee is told meanwhile |
| *Proposed.* Eligibility, the time to choose, or what applies when the employee makes no choice is needed and not recorded | `mgmt.undecided.benefits-eligibility-and-enrolment-period` | No plan is chosen for the employee (guarantee 1) | Stops and raises the open question (entry, open question 2) |
| *Proposed.* The benefits provider does not confirm the enrolment | `mgmt.provider-unavailable.benefits-enrolment-not-confirmed` | The employee is not reported as enrolled, and no deduction is passed to payroll (guarantee 3) | Asks the provider again. Open: who takes it up with the provider when that fails (entry, open question 6) |
| *Proposed.* The person withdraws before employment starts, after the enrolment | `mgmt.withdrawn.selected-person-withdrew` | Open | Open |

## Rules enforced

Recorded statements and the catalog policy that show in this contract:

- The programmes are designed in Organizational well-being and administered in Payroll & benefits (Management domain map): precondition 2 and guarantee 2.
- External parties connect through an anti-corruption layer (Management context map): the provider rows in Inputs and Outputs.
- `mgmt:catalog/policy/benefits-notices-to-a-new-employee`: external constraint (US federal and Canada federal only); no output carries a notice to the new employee yet.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Benefits administration | requires | Employee record keeping (`mgmt:capability/employee-record-keeping`) | The enrolment uses the record, including where the person works (precondition 1; the graph: "use of the record, including where each person works, to pay, tax and enrol people") |

The `parallel_with` edges to Payroll processing and Payroll tax withholding are in their contracts.

## Links

- Capability entry: [`../capabilities/benefits-administration.md`](../capabilities/benefits-administration.md)
- Specification: [`../specifications/benefits-administration.feature`](../specifications/benefits-administration.feature)
- Rules: [`../policies/benefits-notices-to-a-new-employee.md`](../policies/benefits-notices-to-a-new-employee.md)
- Decisions: steward survey Human Resources 6 and 18. Management domain map, Human Resources (subdomain table) and Responsibilities confirmed in review ("Payroll and benefits administration": Payroll & benefits)
- Cross-domain contracts it relies on: none. The benefits provider is an external party (context-map row "Benefit plans, enrolment"); no contract for an external-party row exists, and none is written here.

## Open questions

1. Whether a context-map row with an external party gets a contract of its own; the brief for this slice covers hand-overs to another domain only. The row is: Benefits & wellness providers, Payroll & benefits, "Benefit plans, enrolment", two-way.
2. The order of enrolment and payroll set-up: stage 7 of this journey lists payroll and benefits together, and `mgmt:journey/benefits-enrolment-and-claims` puts the adjustment of payroll deductions after the enrolment. No `precedes` edge is reported. Whether the employee is "on payroll" before the deductions are set up is open (payroll processing contract, open question 1).
3. Which facts a provider needs, and the privacy and vendor security requirements that cover it (entry, open question 4).
4. Eligibility, the time to choose and the default when no choice is made (entry, open question 2).
