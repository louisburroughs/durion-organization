---
id: mgmt:catalog/capability/termination-execution
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/termination-execution]
sources:
  - ontologies/management/domain-models/domain-map.md (Human Resources, Employment & separation; Decisions from review, "Who owns employment termination?")
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/capability/termination-decision
  - mgmt:catalog/policy/employment-and-payroll-records-kept
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 15)
---

# Termination execution

Carries out a termination once it has been decided.

No law is stated here beyond the records rule linked below. What an employer owes a person whose employment it ends (final pay and when it is due, notices, continuation of benefits) depends on where the person works, and the RAG holds no source on it. See Open questions.

## Where it sits

Employment & separation subdomain, Human Resources domain, Management Team (Management domain map, Employment & separation row: "the decision to terminate employment (reserved to the Management Team) and carrying it out"). A subdomain says where the responsibility lives; it does not act.

From the graph's `relates_to` edge: the settlement of final pay and benefits sits in Payroll & benefits. Since steward survey Human Resources 2, final pay reaches Payroll & benefits from [Offboarding](offboarding.md) for every leaver, not from this capability; the graph edge still shows the old hand-over.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Employment and separation officer (`mgmt:role/employment-and-separation-officer`).
- Contributing: Payroll and benefits administrator (settlement of final pay and benefits); Workplace technology administrator (device recovery and account closure).

## How it is done

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: a person must tell the employee and answer for the process; AI prepares the documents and checklist.

## Starts when

A decision to terminate a person's employment is recorded ([Termination decision](termination-decision.md)). In `mgmt:journey/collective-separation`, stage 5, this follows each termination decision for the people affected.

## Ends when

A person has told the employee and the person has been passed on to [Offboarding](offboarding.md), which hands over final pay (steward survey Human Resources 2; `mgmt:journey/termination`, stages 5 and 6; `mgmt:journey/collective-separation`, stages 5 and 8).

## Exceptions

Settled by recorded decisions:

- No termination is carried out without a decision of the Management Team; a team's removal of a member, or a collective measure, is not one ([Only the Management Team ends employment](../invariants/only-management-ends-employment.md)).
- This capability only carries out a recorded termination. It hands over no final pay and gives no leaver signal; offboarding does both for every leaver, and settlement after a resignation, a retirement or a death never comes here (steward survey Human Resources 2).
- The person's team is told the fact of the departure by Employment & separation when the member is told, never before (Product Team Management 15).

Not settled; each is an open question:

- Whether the person's access is revoked before the person is told: "Revocation for a termination may need to happen before the person is told; the order is not described" (gap in the Business Support journey map, leaver signal and revocation).
- When the employment ends (the date), and what is owed by then, for the place where the person works.
- What happens when the person cannot be reached to be told.

## Rules it depends on

- [Only the Management Team ends employment](../invariants/only-management-ends-employment.md) (Management Team, draft).
- [Employment and payroll records an employer must keep](../policies/employment-and-payroll-records-kept.md) (external constraint, draft; US federal and Canada federal only): bears on the records of the termination and of the final payment.
- [Advance notice of a collective separation](../policies/advance-notice-of-a-collective-separation.md) (external constraint, draft; US federal and Canada federal only): in a collective separation, bears on when a termination may take effect. Whether it applies to Durion is not known.
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded; no catalog entry.

## Used by

- `mgmt:journey/collective-separation`, stage 5, "Termination decisions and execution".
- `mgmt:journey/termination`, stage 5, "Execution of the termination".
- `mgmt:journey/voluntary-separation`, stage 4, "Settlement of final pay, leave balance and benefits", and `mgmt:journey/death-in-service`, stage 3, "Settlement of final pay and benefits to beneficiaries". Neither is a termination that was decided; see Open questions, 1.
- Business Support journey map: the leaver signal and revocation in the person access lifecycle (stage 5), and the notification of a departure to the team.

This entry was written for the first journey; the others are listed from the graph and the journey maps and not covered in detail.

## Specification

[`../specifications/termination-execution.feature`](../specifications/termination-execution.feature)

## Contract

[`../contracts/termination-execution.md`](../contracts/termination-execution.md) (draft)

## Open questions

1. **Closed** (steward survey Human Resources 2): settlement after any departure starts from offboarding. `mgmt:journey/voluntary-separation` (stage 4) and `mgmt:journey/death-in-service` (stage 3) still use this capability; the change is listed for the graph in the knock-on notes.
2. **Closed** (steward survey Human Resources 2): offboarding gives the leaver signal and hands over final pay. The graph's contributing Workplace technology administrator and the edge to Payroll & benefits still show the old overlap.
3. Outside evidence is missing: what is owed to a person whose employment is ended, when final pay is due, which notices the person must receive and what happens to benefits, in the US (federal and each state where a person works; the states are not listed) and in Canada (federal and provincial). Listed as evidence needed in the run notes.
4. The order of revoking access and telling the person (Business Support journey gap). Needs agreement from `bss-data-management-security` (Identity & access management) and `mgmt-shared-operations`.
5. **Closed** (Product Team Management 15): Employment & separation tells the team the fact of the departure, and in a termination when the member is told, never before. No context-map row carries the notice yet.
6. How profit share is treated for someone leaving part-way through a year (gap in `mgmt:journey/voluntary-separation`, stage 4). Needs agreement from `mgmt-finance-investor-relations` and `pt-finance`.
7. No state model is written.
