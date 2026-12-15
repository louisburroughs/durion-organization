---
id: mgmt:catalog/capability/leave-administration
status: accepted
steward: mgmt:role/payroll-and-benefits-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/leave-administration]
sources:
  - ontologies/management/domain-models/domain-map.md (Human Resources, Payroll & benefits; Decisions from review, "Who owns time worked, leave and the record of where people work?", "Where does a team member's long absence sit?", "Where is a team member's resignation handled?")
  - ontologies/management/domain-models/context-map.md (Compliance to Payroll & benefits, payroll tax and employment rules; Human Resources shared kernel)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/capability/employee-record-keeping
  - mgmt:catalog/capability/offboarding
  - mgmt:catalog/capability/termination-execution
  - mgmt:catalog/policy/employment-and-payroll-records-kept
  - mgmt:catalog/policy/benefits-notices-to-a-new-employee
  - mgmt:rag/research-note-employee-records-and-benefits
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 2)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 16)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-079)
---

# Leave administration

Records leave requested, taken and remaining for each employee, administers the leave in a long absence, and applies it to pay and benefits.

**Scope of this draft.** Written for the journey *Closing out a resignation or retirement* (`mgmt:journey/voluntary-separation`), where the capability settles the leave balance of a person who leaves (stage 4). The record of leave, the rules it follows and the split in a long absence are stated as far as the sources go; a leave request and the running of a long absence belong to other journeys and are not described in detail.

No law on leave is stated here beyond the two external-constraint entries linked below. Which leave an employee is entitled to, and what happens to unused leave when employment ends, depend on where the person works, and the RAG holds no source for any US state or Canadian province. See Open questions.

## Where it sits

Payroll & benefits subdomain, Human Resources domain, Management Team (Management domain map: "Also recording time worked and leave. It administers the leave in a long absence"; Decisions from review, "Who owns time worked, leave and the record of where people work?": time worked and leave in Payroll & benefits). A subdomain says where the responsibility lives; it does not act.

From the graph's `relates_to` edges: the leave benefits that are administered are designed in Organizational well-being; the leave rules that apply where each person works come from Compliance; where each person works comes from Employment & separation, which is also where the leave balance is settled for at separation; and the reallocation of an absent member's responsibilities and the planning of cover sit in Responsibilities & TMLUs of the member's own team (Product Team, Business Support Team, Technical Team or Management Team).

## Roles

- Accountable: Payroll and benefits administrator (`mgmt:role/payroll-and-benefits-administrator`).
- Contributing: Employment and separation officer ("Work-location record determining the applicable leave rules"); Well-being and safety coordinator ("Support for people on long absence").
- In the journeys, the Compliance officer takes part in the check of entitlement under the applicable leave rules (`mgmt:journey/leave-request`, stage 2; `mgmt:journey/long-absence`, stage 2).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic, with an AI-assisted secondary mode. Provider: in-house. Reason given in the graph: leave balances and their effect on pay are rule-based; a long absence needs a person handling the individual case.

## Starts when

- An employee asks for leave (`mgmt:journey/leave-request`), or a pay period closes and the leave taken in it is collected (`mgmt:journey/payroll-run`, stage 1).
- An employee will be or has been away for a long period (`mgmt:journey/long-absence`).
- A person is leaving and final pay is to be settled: in `mgmt:journey/voluntary-separation`, stage 4, after the member's team has passed the resignation or retirement on and offboarding has started (stage 2).

## Ends when

The leave is recorded and what it means for pay and benefits has been passed on to be applied (`mgmt:journey/leave-request`, outcome: "The leave is recorded, paid as the rules require, and the team knows to plan around it"). At separation: the person's leave requested, taken and remaining is recorded up to the end of employment, and the remaining balance has been stated for the settlement of final pay (`mgmt:journey/voluntary-separation`, stage 4, "Settlement of final pay, leave balance and benefits").

## Exceptions

Settled by recorded decisions:

- A long absence is split: administering the leave sits in Payroll & benefits; reallocating the absent member's responsibilities and planning cover sit in the member's own team, in Responsibilities & TMLUs (Management domain map, Decisions from review, "Where does a team member's long absence sit?"; the same row is in the other three teams' domain maps).
- Where a person works is read from the work-location record in Employment & separation; South Carolina is the pay benchmark and does not say where people work (Decisions from review).
- Payroll & benefits tells the member's team, as a fact only and never the reason, at the start of a long absence, at the return and when the member does not return (steward survey Human Resources 16; open register mgmt-079, which sends the non-return notice from here and leaves Employment & separation to record the non-return only).
- An enquiry about health or leave goes to a person first, not to an automated answer (steward survey Human Resources 16).
- Facts about an incident that go to Compliance are de-identified (steward survey Human Resources 16).
- A workplace accommodation on return sits in Organizational well-being, not here (steward survey Human Resources 16).
- A person who does not return from a long absence: Employment & separation records the non-return (steward survey Human Resources 16).
- Final pay after a departure is handed over by Offboarding for every leaver; termination execution hands over no final pay (steward survey Human Resources 2).

Not settled; each is an open question:

- Whether unused leave is paid, carried or lost when employment ends, and when.
- A request for leave the person is not entitled to.
- "Whether the team or anyone else agrees the timing of leave is not decided; Product Teams have no managers" (gap, `mgmt:journey/leave-request`, stage 1).
- "Leave and disability rights depend on the state where the person works, which is not listed" (gap, `mgmt:journey/long-absence`, stage 2).
- What length makes an absence long.
- What follows the record of a non-return (`mgmt:journey/long-absence` leads to voluntary separation "if the person does not return").

## Rules it depends on

- [Employment and payroll records an employer must keep](../policies/employment-and-payroll-records-kept.md) (external constraint, draft; US federal and Canada federal only): points 5 and 7 bear on leave records where the employer is covered by the US Family and Medical Leave Act, including that medical certifications are kept apart from the usual personnel files. Coverage depends on headcount, which is not recorded.
- [Benefits notices and enrolment limits for a new employee](../policies/benefits-notices-to-a-new-employee.md) (external constraint, draft; US federal and Canada federal only): point 1 records that the US Fair Labor Standards Act does not require pay for time not worked and that individual states may require some benefits; point 6 records the notice duty of an employer covered by the Family and Medical Leave Act.
- [Obligations are published once, for every domain](../policies/obligations-published-once-for-every-domain.md) (Management Team, draft): the leave rules that apply where a person works are taken as Compliance publishes them.
- [Only the Management Team ends employment](../invariants/only-management-ends-employment.md) (Management Team, draft): a leave balance is settled for a departure, never on a team's removal of a member alone.
- The decisions on time worked and leave, and on a long absence (Management domain map, Decisions from review). Recorded; no catalog rule.
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded; no catalog entry.

## Used by

- `mgmt:journey/voluntary-separation`, stage 4, "Settlement of final pay, leave balance and benefits".
- `mgmt:journey/leave-request`, stages 1, 2 and 4; `mgmt:journey/long-absence`, stages 1, 2, 4 and 6; `mgmt:journey/payroll-run`, stage 1; `mgmt:journey/work-location-change`, stage 4; `mgmt:journey/health-and-safety-report`, stage 2; `mgmt:journey/mgmt-member-long-absence-cover`, stage 1.
- The other teams' journey maps: notice of the absence in each team's long-absence cover journey (Product Team, Business Support Team, Technical Team), stage 1.

This entry was written for the first journey; the others are listed from the graph and the journey maps and not covered in detail.

## Specification

[`../specifications/leave-administration.feature`](../specifications/leave-administration.feature)

## Contract

[`../contracts/leave-administration.md`](../contracts/leave-administration.md) (draft)

## Evidence

Evidence is not policy: nothing below is a rule for Durion until a catalog entry states it.

- [`mgmt:rag/research-note-employee-records-and-benefits`](../../rag/sources/research-notes/employee-records-benefits.md), findings 6, 8, 9 and 18 (US federal): records of leave under the Family and Medical Leave Act; that federal wage law does not require pay for time not worked; what a general federal guide lists as required; which employers and employees that Act covers.

Still missing: any US state or Canadian provincial leave law, and anything on unused leave at the end of employment.

## Open questions

1. What happens to a remaining leave balance when employment ends (paid, carried or lost) and by when. It depends on the leave benefits Durion designs, which are not recorded, and on the law where the person works, which is not in the RAG. This entry only states the balance for settlement. For the steward.
2. **Closed** (steward survey Human Resources 2): Offboarding hands over final pay for every leaver, so the departure reaches leave administration from Offboarding.
3. Which leave Durion offers: the graph has Organizational well-being as the source of "the design of the leave benefits that are administered", and no leave benefit is recorded. Whether leave is part of [Benefits programme design](benefits-programme-design.md) is not stated.
4. No leave rules are published for any place where a person works; the US states where people work are not listed. Whether the context-map row "Payroll tax and employment rules" (Compliance to Payroll & benefits) is the row that carries leave rules is not stated.
5. Whether anyone agrees the timing of leave (journey gap), and what happens to a request outside the entitlement.
6. Partly closed (steward survey Human Resources 16; open register mgmt-079): Payroll & benefits tells the team, fact only, at the start of a long absence, at return and when the member does not return; Employment & separation only records the non-return. What the team is told of ordinary leave, and by which message, is open. Four hand-overs to the teams' Responsibilities & TMLUs, and the notice for planning in `mgmt:journey/leave-request`, stage 3, have no context-map row. Needs agreement from `pt-management`, `bss-team-management`, `tech-team-management` and `mgmt-team-management`.
7. What counts as a long absence: no source gives a length (the same gap as in the Technical Team's glossary).
8. Whether time recording and leave administration share one record, and how leave reaches payroll processing: the entries for [Payroll processing](payroll-processing.md) cover only the set-up of a new employee, not the pay run or final pay.
9. Whether leave records hold medical facts, and where those are kept apart. Needs agreement from `bss-data-management-security`.
10. A workplace accommodation on return sits in Organizational well-being (steward survey Human Resources 16); no capability there names it yet. A workers' compensation claim (`mgmt:journey/health-and-safety-report`, stage 2) is a gap with no capability; whether any part of it is leave administration is open.
11. No state model is written: the states of a leave (requested, taken) are not defined beyond the graph's three words.
