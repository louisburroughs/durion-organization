---
id: mgmt:catalog/capability/time-recording
status: accepted
steward: mgmt:role/payroll-and-benefits-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/time-recording]
sources:
  - ontologies/management/domain-models/domain-map.md (Human Resources, Payroll & benefits; Decisions from review, "Who owns time worked, leave and the record of where people work?", "Who owns employee relations ...?")
  - ontologies/management/domain-models/context-map.md (Compliance to Payroll & benefits, payroll tax and employment rules; Human Resources shared kernel)
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/payroll-run; mgmt:journey/wage-complaint)
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/capability/employee-record-keeping
  - mgmt:catalog/capability/leave-administration
  - mgmt:catalog/capability/payroll-processing
  - mgmt:catalog/policy/employment-and-payroll-records-kept
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - mgmt:rag/research-note-employee-records-and-benefits
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 7)
---

# Time recording

Records the time employees work and supplies it to payroll.

**Scope of this draft.** Written for the journey *Running a payroll* (`mgmt:journey/payroll-run`), where the capability supplies the time worked in a closed pay period (stage 1). Its use in the investigation of a wage complaint is stated as far as the graph goes.

No law on hours of work is stated here beyond the external-constraint entry linked below. Which time must be recorded, and for whom, depends on rules the RAG holds only at US federal level and on facts the repository does not record. See Open questions.

## Where it sits

Payroll & benefits subdomain, Human Resources domain, Management Team (Management domain map: "Also recording time worked and leave"; Decisions from review, "Who owns time worked, leave and the record of where people work?": time worked and leave in Payroll & benefits). A subdomain says where the responsibility lives; it does not act.

From the graph's `relates_to` edges: the wage and hour rules the records must meet come from Compliance; the time records are used in the investigation of wage complaints in Employment & separation.

## Roles

- Accountable: Payroll and benefits administrator (`mgmt:role/payroll-and-benefits-administrator`).
- Contributing: Employee relations investigator (`mgmt:role/employee-relations-investigator`; "Use of time records in wage-complaint investigations").
- In `mgmt:journey/wage-complaint`, stage 3, the Compliance officer takes part in the investigation against time and pay records.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: capturing time worked and supplying it to payroll is a system function with no judgement.

## Starts when

- An employee works: the time worked is recorded. Open: who records it and when (Open questions, 2).
- A pay period closes (`mgmt:journey/payroll-run`, trigger; stage 1, "Collection of time worked and leave").
- A wage complaint is investigated against time and pay records (`mgmt:journey/wage-complaint`, stage 3).

## Ends when

The time worked is recorded for the employee and, when a pay period has closed, the time worked in it has been supplied to payroll (graph description; `mgmt:journey/payroll-run`, stage 1). For a wage complaint: the time records asked for are with the investigation.

## Exceptions

Settled by recorded decisions:

- Time worked sits in Payroll & benefits; where a person works is read from the work-location record in Employment & separation (Decisions from review, "Who owns time worked, leave and the record of where people work?").
- South Carolina is the pay benchmark and does not say where people work (Management domain map), so it is never used as the place whose rules a time record must meet.
- Time is recorded for every employee, whatever the role and whether or not a role is exempt under US federal wage law (steward survey Human Resources 7).

Not settled; each is an open question:

- Who records the time worked, and whether anyone confirms it. Product Teams have no managers.
- A time record that is found to be wrong after it has been supplied to payroll.
- The pay period itself: no source says how long it is or when it closes.
- "Nobody investigates their own work; how that is ensured when the payroll administrator's own calculation is in question is not modelled" (gap, `mgmt:journey/wage-complaint`, stage 3).

## Rules it depends on

- [Employment and payroll records an employer must keep](../policies/employment-and-payroll-records-kept.md) (external constraint, draft; US federal and Canada federal only): point 1 lists hours worked each day and each week among what is recorded for each covered employee under the US Fair Labor Standards Act rules, and records that fewer items are kept for some exempt employees; point 6 covers inspection. Whether any Durion role is exempt is not in the repository.
- [Obligations are published once, for every domain](../policies/obligations-published-once-for-every-domain.md) (Management Team, draft): the wage and hour rules a time record must meet are taken as Compliance publishes them.
- The decision on time worked and leave (Management domain map, Decisions from review). Recorded; no catalog rule.
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded; no catalog entry.

## Used by

- `mgmt:journey/payroll-run`, stage 1, "Collection of time worked and leave".
- `mgmt:journey/wage-complaint`, stage 3, "Investigation against time and pay records".

## Specification

[`../specifications/time-recording.feature`](../specifications/time-recording.feature)

## Contract

[`../contracts/time-recording.md`](../contracts/time-recording.md) (draft)

## Evidence

Evidence is not policy: nothing below is a rule for Durion until a catalog entry states it.

- [`mgmt:rag/research-note-employee-records-and-benefits`](../../rag/sources/research-notes/employee-records-benefits.md), findings 1, 2 and 4 (US federal): what is recorded for a covered employee, the shorter list for some exempt employees, and inspection.

Still missing: any US state or Canadian provincial rule on hours of work or time records, and the Canadian federal position on recording hours for an employer that is not federally regulated.

## Open questions

1. **Closed** (steward survey Human Resources 7): time is recorded for every employee. Which roles are exempt under US federal wage law still matters for what a record must hold (policy entry, open question 2); state law is not in the RAG.
2. Who records the time worked (the employee, a tool, someone else), when, and whether anyone confirms it. Product Teams have no managers; no source names a confirming role.
3. What a time record holds: only hours per day and week, or also the team or product the time was worked for. `mgmt:journey/payroll-run`, stage 6, records payroll costs per team; whether that draws on time records is not stated.
4. The pay period and when it closes are not recorded (the payroll processing entry leaves the pay cycle open as well).
5. What happens when a time record is found to be wrong after it was supplied to payroll: who may correct it, and how the correction reaches pay. A correction of pay after an upheld wage complaint comes from [Corrective outcome decisions](corrective-outcome-decisions.md).
6. Whether time recording and leave administration share one record (leave administration entry, open question 8).
7. No wage and hour rules are published for any place where a person works; the US states where people work are not listed. Whether the context-map row "Payroll tax and employment rules" (Compliance to Payroll & benefits) is the row that carries them is not stated.
8. How a wage-complaint investigation is kept apart from the role whose own calculation is in question (journey gap). Parked as a role question.
9. Payroll processing's contract covers only the set-up of a new employee; it has no input for time worked yet.
10. No state model is written: the states of a time record (recorded, supplied, corrected) are not defined.
