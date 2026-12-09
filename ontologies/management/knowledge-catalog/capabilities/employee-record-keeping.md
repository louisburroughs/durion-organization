---
id: mgmt:catalog/capability/employee-record-keeping
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/employee-record-keeping]
sources:
  - ontologies/management/domain-models/domain-map.md (Human Resources; Decisions from review, time worked, leave and the record of where people work; legal holds and retention; HR/payroll system)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/policy/published-roles-and-base-pay
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 3)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 9)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 23)
---

# Employee record keeping

**Proposal.** The capability is in the graph as a candidate (`basis: proposal`) and is not agreed.

Keeps each employee's employment record, including where the person works, inside the Human Resources domain. This entry covers only what the journey *Employing a person a team has selected* needs: opening the record for a new employee, with the work location, so that the person can be paid, taxed and enrolled.

## Where it sits

Employment & separation subdomain, Human Resources domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The domain map places "the record of where each person works" there, by decision; the wider employment record is the graph's proposal. Time worked and leave are recorded in Payroll & benefits, which also owns the configuration and data of the HR/payroll system; see Open questions.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Employment and separation officer (`mgmt:role/employment-and-separation-officer`).
- Contributing: People and pay framework steward (opening of the record at new-hire intake); Payroll and benefits administrator (pay, time and leave data held in the HR/payroll system).

## How it is done

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: keeping the employment record, including work location, is a system-of-record function under rules a role owns.

## Starts when

In this journey: a hire a team selected has been approved at [new-hire intake](new-hire-intake.md) and is passed on to be employed (the graph: "opening of the record at new-hire intake"). The journey puts the record at stage 6, after the [employment agreement](employment-agreements.md) (stage 4) and the [employment eligibility verification](employment-eligibility-verification.md) (stage 5); whether the record needs either is open.

## Ends when

In this journey: the record is open, states where the person works, and can be used in Payroll & benefits to pay, tax and enrol the person (stage 7).

## Exceptions

Settled by recorded decisions:

- The employee record is held in the HR/payroll system: Payroll & benefits owns the system's data, and Employment & separation records the employment facts in it (steward survey Human Resources 9).
- The Technical Team's assessments, plans and findings about a person stay with that team; the record holds employment facts and role-changing outcomes by name, and no assessment content is copied into it. Candidate screening results stay in the applicant record and move only if the team or Human Resources asks after a hire (steward survey Human Resources 9; conflict 23, B).
- Headcount is read from the employee records here, for the sizing of a collective measure (steward survey Human Resources 3).

Not settled; each is an open question:

- Where the person will work is not known when the record is to be opened.
- The person withdraws before employment starts, after the record is opened.
- Employment eligibility is not verified after the record is opened (journey stage 5 gap).
- The person works outside the US.

## Rules it depends on

- [Published roles and base pay](../policies/published-roles-and-base-pay.md) (Management Team, draft), point 3: South Carolina is the pay benchmark; it does not say where people work. The work location is therefore a fact of its own in the record.
- "Who owns time worked, leave and the record of where people work?" (Management domain map, Decisions from review): the work-location record sits in Employment & separation. No catalog entry; it is a placement, not a rule.
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded; no catalog entry exists because its reach is unclear (Management domain map, open question 8).
- The retention schedule and legal holds reach everything Durion holds; Records management & retention (Business Support) sets the rules and whoever holds the record carries them out (Management domain map, Decisions from review). No catalog entry exists in Business Support's catalog yet.
- The privacy requirements the record follows come from Privacy & data protection (Business Support); the graph names the link, no catalog entry exists.
- [Employment and payroll records an employer must keep](../policies/employment-and-payroll-records-kept.md) (`mgmt:catalog/policy/employment-and-payroll-records-kept`; external constraint, draft): what is recorded for each employee, minimum retention and inspection. US federal and Canada federal only; no state or provincial law.
- [Every new hire is reported to the State Directory of New Hires](../policies/new-hire-reporting-to-the-state-directory.md) (`mgmt:catalog/policy/new-hire-reporting-to-the-state-directory`; external constraint, draft): the report draws on facts in the record. US federal only; where the report sits is open.

## Used by

- `mgmt:journey/new-hire-employment`, stage 6, "Opening of the employee record, including work location".
- Also, per the graphs (not covered by this entry): `mgmt:journey/work-location-change`, `mgmt:journey/tax-obligation-in-new-jurisdiction`, `mgmt:journey/technical-team-placement`, `mgmt:journey/employee-transfer-between-teams`, `mgmt:journey/pay-change-after-advancement`, `mgmt:journey/voluntary-separation`, `mgmt:journey/death-in-service`, `mgmt:journey/collective-separation`, `mgmt:journey/employee-hr-enquiry`, `mgmt:journey/regulatory-filing`, `mgmt:journey/government-inquiry-response`, `mgmt:journey/health-and-safety-reporting`, `mgmt:journey/management-member-complaint`, `bss:journey/privacy-request-handling`, `bss:journey/applicant-record-lifecycle`. The generated journey maps hold the full list.

## Specification

[`../specifications/employee-record-keeping.feature`](../specifications/employee-record-keeping.feature)

## Contract

[`../contracts/employee-record-keeping.md`](../contracts/employee-record-keeping.md) (draft)

## Open questions

1. What the employment record holds beyond where the person works is not defined. *Proposed (shape only):* the person's identity, the published role, the team the person is a member of, the start of employment and the work location.
2. What "where the person works" means for a remote workforce (a US state, a home address, more than one place) is not defined, and the US states where people work are not listed.
3. **Closed** (steward survey Human Resources 9): the record is held in the HR/payroll system; Payroll & benefits owns its data and Employment & separation records the employment facts. Which facts count as employment facts beyond the work location is open question 1.
4. Whether the record needs the employment agreement to be in force, or the eligibility verification, before it is opened: the journey gives an order only.
5. How the selected person's applicant record, held in Business Support during screening, reaches the employee record: no context-map row carries it (new-hire intake, open question 4; `bss:journey/applicant-record-lifecycle`).
6. Which retention and privacy rules apply to the record, and who may see it: the rules sit in Business Support (Records management & retention; Privacy & data protection); no context-map row carries them to Employment & separation. Needs agreement from `bss-data-management-security`.
7. How Compliance's rules that depend on where a person works reach the record's keeper: the graph names the link; the context map has rows from Compliance to Talent acquisition and to Payroll & benefits only.
8. Outside evidence is missing: which personnel and payroll records an employer must keep, for how long and where, in the US (federal, and the states where people work) and then in Canada. Nothing here states it.
9. No state model is written: the states of an employee record are not recorded.
