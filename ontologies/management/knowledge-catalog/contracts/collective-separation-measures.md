---
id: mgmt:catalog/contract/collective-separation-measures
status: accepted
steward: mgmt:role/employment-and-separation-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/collective-separation-measures
graph_nodes: [mgmt:capability/collective-separation-measures]
sources:
  - mgmt:catalog/capability/collective-separation-measures
  - mgmt:catalog/specification/collective-separation-measures
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/policy/published-roles-and-base-pay
  - mgmt:catalog/policy/advance-notice-of-a-collective-separation
  - mgmt:catalog/policy/employment-and-payroll-records-kept
  - mgmt:catalog/contract/employee-record-keeping
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 2)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 3)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 4)
---

# Collective separation measures: capability contract

Promises the Management Team that, when many people leave at once, the measure is planned from a recorded cause and the notices and consultation that apply are taken from Compliance for each place an affected person works and done before anyone is separated. It promises the people affected and their teams that the measure itself ends nobody's employment. It states no law; the RAG holds US federal and Canada federal sources only (open question 1).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The cause of the measure, sized | The agreed workforce plan that calls for it, or the signal of a product retirement, sale, team change or company-level restructuring, sized in aggregate by workforce planning; no person named (steward survey Human Resources 3) | Workforce planning (Talent acquisition), which receives the signals from Product portfolio management and Strategy | no | always |
| Who is affected | The identity of each affected person, named here after teams may offer places (steward survey Human Resources 3). Open: the criteria (entry, open question 3) | Named in Employment & separation; held there | yes | always |
| Where each affected person works | Work location (Management glossary) | Employee record keeping (Employment & separation); held there | yes | always |
| The notice and reporting obligations for each place people work | Obligations and required controls, as published | Compliance. Open: which capability, and by what message (entry, open question 7) | no | always |
| Places offered by teams | That a team offers an affected person a place; the team's own membership decision (steward survey Human Resources 3). On the context-map row "Places offered to people affected by a collective measure". Open: within what time | Membership & hiring of the offering team | yes | before the people are named |
| Headcount | The number of employees | Employee record keeping (Employment & separation; steward survey Human Resources 3) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The plan of the measure | The cause, the roles and teams affected and the timing; no named person | Open: whoever must agree it (entry, open question 5) | no |
| That the notices and consultation that apply are done | A fact about the measure, for each place an affected person works. Open: who gives a notice that goes outside the company (entry, open question 8) | Employment & separation (termination decision); *Proposed:* Compliance, for reporting back. Open: no context-map row | no |
| The people affected, passed on for the termination decision | The identity of each affected person | Termination decision (Employment & separation) | yes |
| What the company is told | A communication with no individual data. Open: its content | Brand & corporate communications. Open: no context-map row | no |

## Preconditions

1. A cause is recorded and sized in aggregate by workforce planning: a workforce plan the Management Team has agreed that calls for the measure (`mgmt:capability/workforce-planning`), or a signal from Product portfolio management or Strategy, which goes to workforce planning first ("A collective measure is planned from a recorded cause"; "The signal of a measure is sized in aggregate in workforce planning first"; steward survey Human Resources 3).
2. For the notices and consultation to be determined: the employment record states where each affected person works (`mgmt:capability/employee-record-keeping`, guarantee 1; "Notice and consultation obligations are taken for each place an affected person works").
3. For the notices and consultation to be determined: Compliance has published the notice and reporting obligations for each of those places (same scenario).
4. For the people affected to be passed on for the termination decision: the advance notice, and the other notices and consultation that apply, are done (same scenario; "Advance notice is a condition of the separations"; steward survey Human Resources 3).
5. For the people affected to be named: teams have had the chance to offer them other places ("The people affected are named only after teams may offer them other places"; steward survey Human Resources 3).

## Guarantees

1. A measure is planned only from a recorded cause, and the plan names it ("A collective measure is planned from a recorded cause").
2. The notices and consultation that apply are those Compliance has published for each place an affected person works, as the employment record states it ("Notice and consultation obligations are taken for each place an affected person works").
3. No place of work is assumed for anyone, and the pay benchmark is never used as the place of work ("A place of work is never assumed").
4. The notices and consultation that apply are done before the people affected are passed on to be separated ("Notice and consultation obligations are taken for each place an affected person works").
5. The measure itself ends nobody's employment: each termination is a termination decision of the Management Team, and no team decides that a member's employment ends ("A collective measure does not itself end anyone's employment").
6. The measure pays nothing and hands nobody to Payroll & benefits: offboarding hands over each person's final pay ("The measure hands nobody to Payroll & benefits"; steward survey Human Resources 2).
7. Who is affected stays inside Human Resources; the plan of the measure and what the company is told name no person (entry, Rules it depends on; no scenario).
8. Nobody is named as affected before teams have had the chance to offer places; the measure decides no team's membership ("The people affected are named only after teams may offer them other places").
9. Everyone the measure separates is offered outplacement ("Everyone the measure separates is offered outplacement"; steward survey Human Resources 4).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A measure is asked for and no cause is recorded | `mgmt.not-ready.no-separation-cause-recorded` | No measure is planned (guarantee 1) | Has the workforce plan agreed, or the decision that causes the departures signalled |
| The employment record does not state where an affected person works | `mgmt.not-ready.work-location-not-recorded` | No place is assumed; the obligations for that person are not determined (guarantee 3) | Has the work location recorded in the employment record |
| *Proposed.* Compliance has not published the notice and reporting obligations for a place where an affected person works | `mgmt.not-ready.notice-obligations-not-published-for-work-location` | The notices and consultation are not reported as done for that place, and nobody working there is passed on (guarantee 4) | Asks Compliance for the obligations for that place |
| The people affected are to be passed on for the termination decision and the notices and consultation that apply are not done | `mgmt.not-ready.notices-and-consultation-not-done` | Nobody is passed on (guarantee 4) | Completes the notices and consultation |
| A termination is asked of the measure itself, or of a team | `mgmt.not-permitted.termination-not-decided-in-measure` | Nobody's employment is ended by the measure (guarantee 5) | Takes each case to the termination decision |
| *Proposed.* Whether the number of people leaving counts as "many at once" is asked | `mgmt.undecided.collective-measure-threshold` | Nothing is assumed | Stops and raises the open question (entry, open question 2) |
| *Proposed.* How who is affected is determined, or by which criteria, is asked | `mgmt.undecided.affected-people-criteria` | Nobody is recorded as affected on an assumed criterion | Stops and raises the open question (entry, open question 3) |
| *Proposed.* A transfer of people to a buyer is asked for, or how long teams have to offer places | `mgmt.undecided.redeployment-before-separation` | No team's membership is decided by the measure (guarantee 8) | Stops and raises the open question (entry, Exceptions) |
| *Proposed.* With whom consultation is held, or who gives a notice outside the company, is asked | `mgmt.undecided.consultation-and-notice-parties` | Nothing is assumed | Stops and raises the open question (entry, open questions 6 and 8) |

## Rules enforced

- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 5 and the error `mgmt.not-permitted.termination-not-decided-in-measure`.
- `mgmt:catalog/policy/published-roles-and-base-pay` (point 3) and the decision that the work-location record sits in Employment & separation: precondition 2 and guarantee 3.
- Obligations are published once by Risk & Compliance for every domain (Management context map; no catalog rule): precondition 3 and guarantee 2.
- "Personal data stays inside this domain" (Management domain map; no catalog entry): guarantee 7.
- `mgmt:catalog/policy/advance-notice-of-a-collective-separation` (external constraint; US federal and Canada federal only, no state or provincial law): precondition 4 and guarantee 4, where it applies; whether it applies to Durion is open (open question 1).

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Consensus decision-making (`mgmt:capability/consensus-decision-making`) | precedes | This capability | The Management Team's agreement of the plan (journey stage 5) comes before any collective measure it calls for (stage 6). Mere order. Listed here because consensus decision-making fills a slot and has no contract of its own |

Workforce planning (`mgmt:capability/workforce-planning`) `precedes` this capability there (stages 4 and 6; graph: "source of the workforce plan behind the measure"); it is not `requires`, because a signal from Product portfolio management or Strategy can also be the cause (precondition 1). The Management Team's agreement of the plan (stage 5, `mgmt:capability/consensus-decision-making`) also comes before it. Both are reported in the run notes.

Outside this journey (`mgmt:journey/collective-separation`): employee record keeping and obligations register publication come before the notices, and termination decision, termination execution, payroll processing, benefits administration, outplacement support and offboarding follow. Those edges belong to that journey's run.

## Links

- Capability entry: [`../capabilities/collective-separation-measures.md`](../capabilities/collective-separation-measures.md)
- Specification: [`../specifications/collective-separation-measures.feature`](../specifications/collective-separation-measures.feature)
- Rules: [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md), [`../policies/published-roles-and-base-pay.md`](../policies/published-roles-and-base-pay.md), [`../policies/advance-notice-of-a-collective-separation.md`](../policies/advance-notice-of-a-collective-separation.md), [`../policies/employment-and-payroll-records-kept.md`](../policies/employment-and-payroll-records-kept.md)
- Decisions: steward survey Human Resources 2, 3 and 4. Management domain map, Decisions from review: "Who owns people strategy, workforce planning, collective redundancy and outplacement?", "Who owns employment termination?", "Who owns time worked, leave and the record of where people work?"
- Cross-domain contracts it relies on: none. No context-map row carries the obligations from Compliance to Employment & separation, the signal from Strategy, or the communication to Brand & corporate communications, so none could be written (open question 2).

## Open questions

1. No law is stated. Which notices, consultation and reporting apply, to whom and how long before, in the US (federal and each state where an affected person works) and in Canada (federal and provincial), has a source in the RAG at US federal and Canada federal level only; state and provincial law has none. Guarantees 2 and 4 say only that what Compliance has published is followed and done first.
2. Three hand-overs cross a domain boundary with no context-map row: obligations from Compliance, with reporting back; the signal from Strategy to workforce planning; the communication to Brand & corporate communications. Reported, not invented.
3. Precondition 4 and guarantee 4 rest on steward survey Human Resources 3 (advance notice is a precondition); which notice applies still has no legal source.
4. Who is affected is named here after teams may offer places (steward survey Human Resources 3); the criteria are open. No error code yet covers naming people before teams have had the chance to offer places (listed in the knock-on notes).
5. Whether the plan of the measure needs the Management Team's consensus decision (entry, open question 5): the Outputs table leaves the recipient open.
6. Whether the measure covers people who leave by agreement or by transfer to a buyer as well as by termination: the entry's Ends when follows the candidate journey, which names termination only.
