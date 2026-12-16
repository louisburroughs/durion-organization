---
id: mgmt:catalog/contract/employee-hr-enquiries
status: accepted
steward: mgmt:role/payroll-and-benefits-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/employee-hr-enquiries
graph_nodes: [mgmt:capability/employee-hr-enquiries]
sources:
  - mgmt:catalog/capability/employee-hr-enquiries
  - mgmt:catalog/specification/employee-hr-enquiries
  - mgmt:catalog/contract/leave-administration
  - mgmt:catalog/capability/employee-record-keeping
  - mgmt:catalog/policy/published-roles-and-base-pay
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 16)
---

# Employee HR enquiries: capability contract

Promises an employee who asks about their pay, benefits, leave or employment an answer that rests on their records and the published rules, or that the matter is passed to a person or to the capability that handles it. It promises that answering changes nothing, and that a complaint is never handled as an enquiry. It does not say what makes a question sensitive or disputed: that is not decided.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The employee's question | A question about the employee's pay, benefits, leave or employment; it may hold a notice or a complaint | The employee; held in Payroll & benefits | yes | always |
| That the employment record is open, and where the person works | A fact about the employee, and the work location | Employee record keeping (Employment & separation); held there | yes | always |
| The employee's pay, benefits, time and leave records | Records about the employee | Payroll & benefits; held there | yes | when the answer rests on them |
| The employee's employment agreement | A fact about the employee's agreement | Employment & separation; held there | yes | when the question is about the agreement |
| The published rules | Published roles and base pay rates; published obligations; the benefit and well-being programmes that run | Talent acquisition; Compliance; Organizational well-being | no | when the answer rests on them |
| *Proposed.* The limits the AI agent answers within | Open: none is recorded (entry, open question 2) | Open | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The answer | An answer to the employee's question, resting on records and published rules | The employee | yes |
| The enquiry, passed to a person | A question that is sensitive, disputed or not answered by records and published rules. Open: which role (entry, open question 4) | Payroll and benefits administrator; Employment and separation officer for a question on the employment agreement; Well-being and safety coordinator for a question on benefits and well-being programmes | yes |
| The complaint, passed on | A complaint about conduct or pay that arrived as an enquiry | Complaint intake (Employment & separation); Employee relations investigator | yes |
| The notice, passed on | A notice of a long absence, *Proposed:* or of a move, that arrived as an enquiry. Open: what it must hold (entry, open question 5) | Leave administration (Payroll & benefits); *Proposed:* Employee record keeping (Employment & separation) | yes |
| *Proposed.* The record of the enquiry | That a question was asked and how it ended. Open: whether and how long it is kept (entry, open question 8) | Payroll & benefits; held there | yes |

## Preconditions

1. The person asking is an employee with an open employment record (`mgmt:capability/employee-record-keeping`, contract guarantee 1; "An employee's question is answered from records and published rules"). Open: anyone else who asks (entry, open question 3).
2. Where an answer is given: the employee's records or the published rules hold the answer ("An employee's question is answered from records and published rules"; "A question that records and published rules do not answer goes to a person").

## Guarantees

1. An answer rests only on the employee's records and the published rules; nothing is stated that neither holds ("An employee's question is answered from records and published rules"; "A question that records and published rules do not answer goes to a person").
2. A question that is sensitive or disputed, *Proposed:* or that records and published rules do not answer, is passed to a person in Human Resources; the AI agent does not settle it ("A sensitive or disputed question goes to a person"; graph, mode reason).
3. An enquiry that is a complaint about conduct or pay is passed to complaint intake in Employment & separation and is not investigated or decided here ("An enquiry that is really a complaint is passed on"; Decisions from review, employee relations).
4. Answering changes no pay, leave, benefit or employment agreement. A notice that arrives as an enquiry is passed to the capability that records it; the enquiry administers no leave and plans no cover ("An employee's question is answered from records and published rules"; "Notice of a long absence that arrives as an enquiry is passed to leave administration").
5. The question and the answer are not passed to a team or to another domain on this contract (entry, Rules it depends on: "Personal data stays inside this domain"; no scenario).
6. A question about health or leave is passed to a person in Human Resources first; the AI agent does not answer it on its own ("A health or leave enquiry goes to a person first"; steward survey Human Resources 16).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No employment record is open for the person asking | `mgmt.not-found.employee-record-not-opened` (existing) | No answer about a person's records is given | Open: who else may ask (entry, open question 3) |
| *Proposed.* The answer depends on where the person works and the record does not state it | `mgmt.not-ready.work-location-not-recorded` (existing) | No place is assumed; the question is passed to a person (guarantee 2) | Has the work location recorded |
| *Proposed.* Neither the employee's records nor the published rules hold the answer | `mgmt.not-found.no-record-or-published-rule-for-enquiry` | No answer is made up (guarantee 1); the question is passed to a person | The person answers, or has the rule or record supplied |
| The enquiry is a complaint about conduct or pay | `mgmt.not-permitted.complaint-handled-as-enquiry` | The complaint is not answered, investigated or decided here; it is passed to complaint intake (guarantee 3) | Follows the complaint in Employment & separation |
| *Proposed.* Whether a question counts as sensitive or disputed is asked | `mgmt.undecided.sensitive-or-disputed-enquiry-not-defined` | The question is passed to a person | Stops and raises the open question (entry, open question 1) |
| *Proposed.* The limits the AI agent answers within are needed and none is recorded | `mgmt.undecided.enquiry-answer-limits-not-set` | Nothing is answered without a person beyond what records and published rules state | Stops and raises the open question (entry, open question 2) |
| *Proposed.* The question is about another person, or comes from someone who is not the employee concerned | `mgmt.undecided.enquiry-not-from-the-employee-concerned` | Nothing about a person is given | Stops and raises the open question (entry, open question 3) |
| *Proposed.* The enquiry is a privacy request | `mgmt.undecided.privacy-request-in-enquiry` | The request is not decided here | Stops and raises the open question (entry, open question 6) |
| *Proposed.* No enquiry is recorded for what is asked | `mgmt.not-found.enquiry-not-recorded` | Nothing is returned | Checks the enquiry asked for |
| *Proposed.* A notice of a long absence arrives and what the notice must hold is asked | `mgmt.undecided.long-absence-not-defined` (existing) | The notice is passed on as given; no length is assumed | See the leave administration contract |

## Rules enforced

- `mgmt:catalog/policy/published-roles-and-base-pay`: an answer about a role's base pay states the published rate (guarantee 1).
- `mgmt:catalog/policy/obligations-published-once-for-every-domain`: an answer that rests on an employment rule rests on the published rule (guarantee 1).
- The decision on employee relations (Management domain map, Decisions from review; no catalog rule): guarantee 3.
- The decision on a long absence (Decisions from review; no catalog rule): guarantee 4.
- "Personal data stays inside this domain" (Management domain map; no catalog entry): guarantee 5.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Employee HR enquiries | parallel_with | Leave administration (`mgmt:capability/leave-administration`) | Both are in stage 1 of `mgmt:journey/long-absence`, "Notice of the absence". No source says the notice must come through an enquiry, so no `triggers` edge is reported |
| Employee HR enquiries | requires | Employee record keeping (`mgmt:capability/employee-record-keeping`) | Precondition 1. Not a capability of this journey (`mgmt:journey/employee-hr-enquiry`, stage 2) |
| Employee HR enquiries | triggers | Complaint intake (`mgmt:capability/complaint-intake`) | Guarantee 3 (`mgmt:journey/employee-hr-enquiry`, stage 3). Not a capability of this journey |

## Links

- Capability entry: [`../capabilities/employee-hr-enquiries.md`](../capabilities/employee-hr-enquiries.md)
- Specification: [`../specifications/employee-hr-enquiries.feature`](../specifications/employee-hr-enquiries.feature)
- Rules: [`../policies/published-roles-and-base-pay.md`](../policies/published-roles-and-base-pay.md), [`../policies/obligations-published-once-for-every-domain.md`](../policies/obligations-published-once-for-every-domain.md)
- Decisions: steward survey Human Resources 16. Management domain map, Decisions from review: "Who owns employee relations ...?", "Where does a team member's long absence sit?"
- Cross-domain contracts it relies on: none exists and none is needed inside the journey; every hand-over stays in Human Resources. No context-map row carries a privacy request to Business Support's Privacy & data protection.

## Open questions

1. What makes a question sensitive or disputed beyond health and leave (guarantee 6; entry, open question 1). Guarantee 2 passes the question on and gives no test.
2. The limits the AI agent answers within (entry, open question 2). The capability's mode has a person review afterwards; there is nothing yet to review against.
3. Who may ask, and about whom (entry, open question 3). Precondition 1 is written for the employee concerned only.
4. Which role a question goes to (entry, open question 4): the Outputs table names roles by subject, from the graph's contributing edges.
5. Whether the notice of a long absence must come through an enquiry; leave administration's contract leaves the source of that notice open as well.
