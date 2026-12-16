---
id: mgmt:catalog/contract/employee-record-keeping
status: accepted
steward: mgmt:role/employment-and-separation-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/employee-record-keeping
graph_nodes: [mgmt:capability/employee-record-keeping]
sources:
  - mgmt:catalog/capability/employee-record-keeping
  - mgmt:catalog/specification/employee-record-keeping
  - mgmt:catalog/policy/published-roles-and-base-pay
  - mgmt:catalog/policy/employment-and-payroll-records-kept
  - mgmt:catalog/policy/new-hire-reporting-to-the-state-directory
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 3)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 9)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 23)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-031)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-090)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-094)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-095)
---

# Employee record keeping: capability contract

Promises Payroll & benefits, and the rest of Human Resources, that a new employee has an employment record that states where the person works, kept inside the Human Resources domain. It covers the opening of the record for a new employee only (`mgmt:journey/new-hire-employment`, stage 6).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The approved hire | The selected person's identity, and that the hire is approved at intake on the published conditions only, after the checks (open register mgmt-094) | New-hire intake (Talent acquisition); held in Employment & separation | yes | always |
| Where the person works | The person's work location. Open: what counts as a work location for a remote workforce, and who supplies it (entry, open question 2) | Open | yes | always |
| *Proposed.* The published role the person holds | Published role | New-hire intake (Talent acquisition) | no | Open: what the record holds beyond the work location is not defined (entry, open question 1) |
| *Proposed.* The team the person is a member of | Which team | New-hire intake (Talent acquisition) | no | Open: as above |
| *Proposed.* That the employment agreement is in force | A fact about the hire's agreement | Employment agreements (Employment & separation) | yes | Open: the journey gives an order only (entry, open question 4) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The opened employment record | The employee's employment record; it stays in Employment & separation | Employment & separation | yes |
| That the record is open, and where the person works | A fact about the employee, and the work location | Payroll & benefits | yes |

## Preconditions

1. The person is a hire a team selected and new-hire intake approved (`mgmt:capability/new-hire-intake`; "A new employee's record is opened with where the person works"; the graph: "opening of the record at new-hire intake").

## Guarantees

1. The new employee has an employment record that states where the person works, kept inside the Human Resources domain ("A new employee's record is opened with where the person works").
2. Where the person works is recorded as a fact of its own; the pay benchmark is never used as the work location ("Where a person works is recorded as a fact of its own, not taken from the pay benchmark").
3. Payroll & benefits takes where the person works from this record when it pays, taxes and enrols the person ("The record is what Payroll & benefits uses to pay, tax and enrol the new employee").
4. The record is held in the HR/payroll system, whose data Payroll & benefits owns; Employment & separation records the employment facts in it ("The employee record is held in the HR/payroll system"; steward survey Human Resources 9).
5. The record holds employment facts and role-changing outcomes by name; no assessment content is copied into it. Of the Technical Team's work with a person, only an outcome that changes the person's role is recorded; its assessments, plans and findings are not asked for or held here. Candidate screening results stay in the applicant record and move only if the team or Human Resources asks after a hire (conflict 23; "Only role-changing Technical Team outcomes are recorded by name"; steward survey Human Resources 9).
6. The record holds only employment facts: of the eligibility and background checks, only the outcome (verified, when, and whether each published condition was met). The verification documents and check reports are not copied into it; they stay in a restricted store inside Human Resources, held by Employment & separation, under the retention schedule of Records management & retention (open register mgmt-090, mgmt-031).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The hire is not approved at intake (not yet approved, or declined) | `mgmt.not-ready.hire-not-approved` | No record is opened | Waits for the approval at intake |
| *Proposed.* Where the person works is not known or not recorded | `mgmt.not-ready.work-location-not-recorded` | No record is reported as open to Payroll & benefits (guarantee 1) | Supplies the work location; Open: who supplies it |
| *Proposed.* A record is asked for and none has been opened for the person | `mgmt.not-found.employee-record-not-opened` | Nothing is returned | Asks for the record to be opened |
| *Proposed.* The person withdraws before employment starts, after the record is opened | `mgmt.withdrawn.selected-person-withdrew` | Open: what happens to the record is not recorded | Open (entry, Exceptions) |
| Employment eligibility is not verified | `mgmt.declined.published-condition-not-met` (raised by intake) | No record is opened: eligibility is verified before the hire approval and the agreement (open register mgmt-094, mgmt-095) | Waits for the hiring journey to return to selection |

## Rules enforced

- `mgmt:catalog/policy/published-roles-and-base-pay` (point 3): guarantee 2.
- The placement of the work-location record in Employment & separation (Management domain map, Decisions from review): guarantee 1. A recorded decision, not a catalog rule.
- `mgmt:catalog/policy/employment-and-payroll-records-kept`: external constraint (US federal and Canada federal only) on what the record holds and how long it is kept; no precondition or guarantee states it yet.
- `mgmt:catalog/policy/new-hire-reporting-to-the-state-directory`: external constraint (US federal only); the report uses facts in the record, and no output carries it yet.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Employee record keeping | requires | New-hire intake (`mgmt:capability/new-hire-intake`) | The record is opened for a hire approved at intake (precondition 1) |
| Employment agreements (`mgmt:capability/employment-agreements`) | precedes | Employee record keeping | Stage 4 and stage 6 of `mgmt:journey/new-hire-employment`; no source says the record needs the agreement |
| Employment eligibility verification (`mgmt:capability/employment-eligibility-verification`) | precedes | Employee record keeping | Stage 5 and stage 6 of the same journey; no source says the record needs the verification |

Edges from Payroll processing, Payroll tax withholding and Benefits administration to this capability are in their own contracts.

## Links

- Capability entry: [`../capabilities/employee-record-keeping.md`](../capabilities/employee-record-keeping.md)
- Specification: [`../specifications/employee-record-keeping.feature`](../specifications/employee-record-keeping.feature)
- Rules: [`../policies/published-roles-and-base-pay.md`](../policies/published-roles-and-base-pay.md), [`../policies/employment-and-payroll-records-kept.md`](../policies/employment-and-payroll-records-kept.md), [`../policies/new-hire-reporting-to-the-state-directory.md`](../policies/new-hire-reporting-to-the-state-directory.md)
- Decisions: steward survey Human Resources 3 and 9; survey knock-on conflict 23; open register mgmt-031, mgmt-090, mgmt-094 and mgmt-095. Management domain map, Decisions from review, "Who owns time worked, leave and the record of where people work?", "How are roles and base pay set?", "How far do legal holds and the retention schedule reach?"
- Cross-domain contracts it relies on: none. The record's users in this journey are in Human Resources (shared kernel).

## Open questions

1. `mgmt.not-ready.hire-not-approved` is defined for the employment agreement; its meaning would have to be widened to cover the record.
2. Who supplies where the person works, and what counts as a work location (entry, open question 2).
3. The retention and privacy rules for the record, and the rules that depend on where a person works, reach Employment & separation by no context-map row (entry, open questions 6 and 7), so no cross-domain contract is written or relied on.
