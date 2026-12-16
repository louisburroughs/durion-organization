---
id: mgmt:catalog/contract/leave-administration
status: accepted
steward: mgmt:role/payroll-and-benefits-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/leave-administration
graph_nodes: [mgmt:capability/leave-administration]
sources:
  - mgmt:catalog/capability/leave-administration
  - mgmt:catalog/specification/leave-administration
  - mgmt:catalog/capability/employee-record-keeping
  - mgmt:catalog/contract/offboarding
  - mgmt:catalog/contract/termination-execution
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - mgmt:catalog/policy/employment-and-payroll-records-kept
  - mgmt:catalog/invariant/only-management-ends-employment
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 2)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 16)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 16)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-079)
---

# Leave administration: capability contract

Promises an employee that their leave requested, taken and remaining is recorded and follows only the rules published for where they work, and promises a person who leaves that the remaining balance is stated for the settlement of final pay. It promises each team that in a long absence the leave is administered in Payroll & benefits and the cover stays the team's own. It does not say whether unused leave is paid: no decision and no source in the RAG covers it.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| That the employment record is open, and where the person works | A fact about the employee, and the work location | Employee record keeping (Employment & separation); held there | yes | always |
| The leave rules that apply where the person works | Published obligations and their controls | Compliance (obligations register publication) | no | when an entitlement is worked out |
| *Proposed.* The leave benefits that are administered | Which leave Durion offers. Open: none is recorded (entry, open question 3) | Organizational well-being | no | when an entitlement is worked out |
| A request for leave, or leave taken | A fact about the employee's leave. *Proposed:* Open: whether anyone agrees the timing (entry, open question 5) | The employee; held in Payroll & benefits | yes | when leave is recorded |
| *Proposed.* That an employee will be or has been away for a long period | A fact about the employee. Open: what makes an absence long, and from whom the notice comes | Open; held in Payroll & benefits | yes | in a long absence |
| That the person is leaving, and when the employment ends | The ending of the person's pay and benefits, for every leaver (steward survey Human Resources 2). Open: the date | Employment & separation (offboarding) | yes | at separation |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The leave record | Leave requested, taken and remaining for the employee | Payroll & benefits; held there | yes |
| *Proposed.* What the leave means for pay and benefits | Leave taken in a pay period, for application to pay and benefits. Open: its content (entry, open question 8) | Payroll processing and benefits administration (Payroll & benefits) | yes |
| The remaining leave balance at separation | The balance up to the end of employment, for the settlement of final pay. Open: whether it is paid (entry, open question 1) | Payroll processing (Payroll & benefits); Employment & separation (graph: "settlement of leave balances at separation") | yes |
| Notice of a long absence, of the return and of a non-return to the member's team | That the member is away from a date, that the member has returned, and that the member has not returned; fact only, never the reason (steward survey Human Resources 16; open register mgmt-079: Payroll & benefits (leave administration) sends the non-return notice, and Employment & separation only records the non-return). No context-map row carries it | Responsibilities & TMLUs of the member's own team | yes |
| The facts of an incident, for Compliance | De-identified facts (steward survey Human Resources 16) | Compliance | no |
| A request for an accommodation on return | That an accommodation is needed | Organizational well-being (steward survey Human Resources 16) | yes |
| That the person has not returned from a long absence | A fact about the employee | Employment & separation, which records the non-return (steward survey Human Resources 16) | yes |

## Preconditions

1. The employee's employment record is open and states where the person works (`mgmt:capability/employee-record-keeping`, contract guarantee 1; "Leave is recorded for each employee"; "Leave follows the rules published for where the person works").
2. Where an entitlement is worked out: Compliance has published the leave rules for the place where the person works (`mgmt:capability/obligations-register-publication`; "Leave follows the rules published for where the person works").
3. Where a leave balance is stated for the settlement of final pay: the person's departure is established and the ending of pay and benefits has been passed to Payroll & benefits (`mgmt:capability/offboarding`, contract preconditions 1 and 2 and guarantee 2; "The leave balance of a person who leaves is stated for the settlement of final pay").

## Guarantees

1. Leave requested, taken and remaining is recorded for each employee, in Payroll & benefits ("Leave is recorded for each employee"; Management domain map, Decisions from review, time worked and leave).
2. The pay benchmark is never used as the place whose leave rules apply ("Leave follows the rules published for where the person works"). *Proposed:* an entitlement is worked out only from the leave rules published for the place where the person works, and no place is assumed ("No leave rules are assumed for a place that has none published").
3. At separation the person's leave is recorded up to the end of employment and the remaining balance is stated for the settlement of final pay. Leave administration itself pays and settles nothing ("The leave balance of a person who leaves is stated for the settlement of final pay"; graph edge "settlement of leave balances at separation").
4. In a long absence the leave is administered in Payroll & benefits; the reallocation of the absent member's responsibilities and the planning of cover stay in the member's own team, and leave administration allocates no responsibility ("In a long absence the leave is administered here and the cover is planned in the member's team"; Decisions from review, "Where does a team member's long absence sit?").
5. The leave record, and the reason for a leave, stay inside Human Resources (entry, Rules it depends on: "Personal data stays inside this domain"; no scenario; what a team is told is open).
6. A leave balance is settled for a departure only; a team's removal of a member alone settles nothing (entry, Rules it depends on; offboarding contract, guarantee 4; no scenario of its own).
7. At the start of a long absence and at the return, Payroll & benefits tells the member's team the fact only, never the reason ("The team is told the fact of a long absence and of the return"; steward survey Human Resources 16).
8. An enquiry about health or leave is put to a person first; facts of an incident that go to Compliance are de-identified ("A health or leave enquiry goes to a person first"; steward survey Human Resources 16).
9. A need for an accommodation on return is passed to Organizational well-being, and a non-return is passed to Employment & separation to be recorded; leave administration ends no employment ("A non-return is recorded in Employment & separation"; steward survey Human Resources 16).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No employment record is open for the person | `mgmt.not-found.employee-record-not-opened` (existing) | No leave is recorded | Asks for the record to be opened (employee record keeping) |
| The record does not state where the person works | `mgmt.not-ready.work-location-not-recorded` (existing) | No entitlement is stated; no place is assumed (guarantee 2) | Has the work location recorded |
| *Proposed.* No leave rules are published for the place where the person works | `mgmt.not-ready.leave-rules-not-published-for-work-location` | No entitlement is stated (guarantee 2) | Asks Compliance for the rules for that place |
| *Proposed.* Which leave Durion offers is needed and none is recorded | `mgmt.undecided.leave-benefits-not-defined` | Nothing beyond the published rules is applied | Stops and raises the open question (entry, open question 3) |
| *Proposed.* No leave is recorded for the employee asked about | `mgmt.not-found.leave-record-not-found` | Nothing is returned | Checks the employee, or records the leave |
| A leave balance is asked for settlement and the person's departure is not established | `mgmt.not-ready.departure-not-established` (existing) | No balance is stated for settlement (guarantee 6) | Has the resignation passed on by the member's team |
| *Proposed.* Whether the remaining balance is paid, carried or lost at the end of employment, or by when, is asked | `mgmt.undecided.separation-obligations-by-work-location` (existing) | The balance is stated; nothing is assumed about what is owed (guarantee 3) | Stops and raises the open question (entry, open question 1) |
| *Proposed.* Leave is requested that the person is not entitled to | `mgmt.undecided.leave-outside-entitlement` | The request is recorded as requested; nothing is granted or refused on this contract | Stops and raises the open question (entry, open question 5) |
| *Proposed.* Whether anyone must agree the timing of a leave is asked | `mgmt.undecided.leave-timing-agreement` | The request is recorded as requested | Stops and raises the open question (journey gap) |
| *Proposed.* Whether an absence is a long absence is asked | `mgmt.undecided.long-absence-not-defined` | No length is assumed | Stops and raises the open question (entry, open question 7) |
| *Proposed.* What the member's team is told of ordinary leave is asked | `mgmt.undecided.absence-notice-to-team` | Nothing about the person's leave is passed to the team beyond guarantee 7 | Stops and raises the open question (entry, open question 6) |

## Rules enforced

- `mgmt:catalog/policy/obligations-published-once-for-every-domain`: precondition 2 and guarantee 2.
- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 6 and the row `mgmt.not-ready.departure-not-established`.
- `mgmt:catalog/policy/employment-and-payroll-records-kept` (external constraint, draft; US federal and Canada federal only): bears on the leave record (points 5 and 7, where the employer is covered by the US Family and Medical Leave Act); no guarantee states it yet.
- `mgmt:catalog/policy/benefits-notices-to-a-new-employee` (external constraint, draft; US federal and Canada federal only): point 1, that US federal wage law does not require pay for time not worked; it settles nothing about unused leave at separation.
- The decisions on time worked and leave and on a long absence (Management domain map, Decisions from review; no catalog rule): guarantees 1 and 4.
- "Personal data stays inside this domain" (Management domain map; no catalog entry): guarantee 5.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Leave administration | requires | Employee record keeping (`mgmt:capability/employee-record-keeping`) | Precondition 1: the record states where the person works, which decides the leave rules (graph: "source of where each person works") |
| Leave administration | requires | Offboarding (`mgmt:capability/offboarding`) | Precondition 3: the balance is stated for settlement only once offboarding has passed on the ending of pay and benefits (offboarding contract, guarantee 2; journey stages 2 and 4) |
| Leave administration | precedes | Payroll processing (`mgmt:capability/payroll-processing`) | The balance is stated before final pay is settled (graph description, "applies it to pay"; in `mgmt:journey/payroll-run` the collection of leave is stage 1 and the calculation of pay stage 3). Both are in stage 4 of this journey |
| Leave administration | parallel_with | Benefits administration (`mgmt:capability/benefits-administration`) | Both are in stage 4 of `mgmt:journey/voluntary-separation`; no source orders them |
| Leave administration | triggers | Responsibility deputy cover (`mgmt:capability/responsibility-deputy-cover`) | Only the notice of a long absence (guarantee 7; `record-long-absence`). Not `requires`: deputy cover also runs for sudden unavailability and as standing cover. Replaces `precedes` (Q-048, second confirmation cycle, 10 December 2026) |
| Long absence cover (`pt:capability/long-absence-cover`) | requires | Leave administration | The Product Team's cover planning needs the notice of a long absence, sent by `record-long-absence` (Human Resources 16). Replaces Leave administration `precedes` long absence cover (Q-048) |

## Links

- Capability entry: [`../capabilities/leave-administration.md`](../capabilities/leave-administration.md)
- Specification: [`../specifications/leave-administration.feature`](../specifications/leave-administration.feature)
- Rules: [`../policies/obligations-published-once-for-every-domain.md`](../policies/obligations-published-once-for-every-domain.md), [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md), [`../policies/employment-and-payroll-records-kept.md`](../policies/employment-and-payroll-records-kept.md), [`../policies/benefits-notices-to-a-new-employee.md`](../policies/benefits-notices-to-a-new-employee.md)
- Decisions: Management domain map, Decisions from review: "Who owns time worked, leave and the record of where people work?", "Where does a team member's long absence sit?", "Where is a team member's resignation handled?"
- Cross-domain contracts it relies on: none exists. The context-map row "Payroll tax and employment rules" (Compliance to Payroll & benefits) has no cross-domain contract, and Compliance owns what it exposes. No context-map row carries a notice of leave or of a long absence to a member's team.

## Open questions

1. Guarantee 3 stops at stating the balance. What is owed for unused leave, and by when, is entry open question 1; the existing code `mgmt.undecided.separation-obligations-by-work-location` is reused for it.
2. Settled (steward survey Human Resources 2): the departure comes from offboarding for every leaver. `mgmt.undecided.no-return-from-long-absence` is no longer used here; no code covers a non-return passed to Employment & separation.
3. Whether the row "Payroll tax and employment rules" carries leave rules (entry, open question 4). Precondition 2 names the obligations register, as the journeys do.
4. Five hand-overs cross a team boundary with no context-map row: the notice of a long absence to Responsibilities & TMLUs in each of the four teams, and the notice of leave for planning to each team's work coordination (`mgmt:journey/leave-request`, stage 3). Reported, not invented.
5. Payroll processing's contract covers only the set-up of a new employee, so it has no input for leave taken or for the balance at separation; the `precedes` edge is reported from this side only.
6. The Technical Team's contract for responsibility cover planning names its input as "never the reason"; nothing on the Management side decides what the notice holds.
7. Settled (open register mgmt-079, Option A): the team is told when a member does not return, fact only, never the reason, by Payroll & benefits (leave administration), at the start of a long absence and at return; Employment & separation only records the non-return. The row Employment & separation to Responsibilities & TMLUs that `pt-management` proposed is not drawn. On a non-return the team's cover stands until it reallocates by consensus (Product Team Management 16). A change to Human Resources 16 would need The Board's answer.
