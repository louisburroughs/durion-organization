---
id: mgmt:catalog/contract/complaint-intake
status: accepted
steward: mgmt:role/employee-relations-investigator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/complaint-intake
graph_nodes: [mgmt:capability/complaint-intake]
sources:
  - mgmt:catalog/capability/complaint-intake
  - mgmt:catalog/specification/complaint-intake
  - mgmt:catalog/policy/complaints-about-management-team-members-received-in-governance
  - mgmt:catalog/policy/people-risk-reported-in-aggregate-only
  - mgmt:catalog/contract/complaint-investigation
  - mgmt:catalog/contract/complainant-protection-and-support
  - mgmt:catalog/contract/employee-hr-enquiries
  - bss:catalog/contract/complaint-route-signposting
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 5)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 8)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 9)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 14)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-049; R-02)
---

# Complaint intake: capability contract

Promises an employee, a former employee, an applicant or a contractor who raises a conduct or wage complaint about someone who is not a Management Team member that a person receives it, that it is recorded in Employment & separation and passed on for investigation, and that they are handed over for protection and support. It promises that intake investigates and decides nothing and passes nothing about the people concerned outside Human Resources. It does not say what a complaint holds: that is not decided. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

**C-level executive**, in this contract, means one of the C-level executives (to start, the CEO and the CTO), so the route still works if the board adds a C-level role. A C-suite title held as a team member (decision of 6 December 2026) follows the Management Team member route (fourth open register, mgmt4-049, settled by consent; R-21).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The complaint | That a conduct or wage complaint is raised, who raised it, whom or what it is about. Open: what else it holds and in what form (entry, open question 1) | The employee who raises it (journey triggers); Employee HR enquiries (Payroll & benefits), for an enquiry that is a complaint (`mgmt:catalog/contract/employee-hr-enquiries`, Outputs); Consensus decisions & escalation (Team Management), for a complaint or concern about the whole Management Team or about someone working in Governance (Team Management 8 and 9). A complaint raised in Business Support's conflict coaching is brought by the person, not by the coach, except where law puts the employer on notice (Product Team Management 14) | yes | always |
| Whether the person complained about is a Management Team member | A fact about the person complained about | Open: where intake learns it is not recorded | yes | always |
| Who the person raising it is | An employee, a former employee, an applicant or a contractor (steward survey Human Resources 5) | The person raising it | yes | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The complaint record | That the complaint was received and recorded, and whether it is a conduct or a wage complaint | Employment & separation; held there | yes |
| The complaint passed on for investigation | The complaint as recorded | Complaint investigation (Employment & separation; `mgmt:catalog/contract/complaint-investigation`, Inputs). Who passes it is Open (entry, open question 2) | yes |
| The complainant needing protection and support | Who raised the complaint, handed over for protection | Well-being and safety coordinator (Organizational well-being; `mgmt:catalog/contract/complainant-protection-and-support`, Inputs) | yes |
| That a matter is not received here, and where it belongs | Governance, for a complaint about a Management Team member; governance report handling, for a report about Governance or a complaint about a member of Governance | The person who brought it | no |
| The offer of conflict coaching | That a peer disagreement is offered conflict coaching (steward survey Human Resources 5) | The person who brought it, pointed to Conflict coaching & advice (Business Support). No context-map row | no |

## Preconditions

1. The matter is a conduct or wage complaint raised by an employee, a former employee, an applicant or a contractor (steward survey Human Resources 5; scenario "Intake accepts complaints from employees and from people outside the workforce"), and is not a peer disagreement ("A peer disagreement is offered conflict coaching").
2. The complaint is not about a single Management Team member (graph description; policy, item 1; scenario "A complaint about a Management Team member is not received here"). A complaint or concern about the whole Management Team is received here (Team Management 9).
3. The matter is not a report about Governance itself, nor a complaint about a member of Governance, which counts as one (policy, item 2; graph edge to Governance; scenarios "A report about Governance is not taken in as a conduct complaint" and "A complaint about a member of Governance is a report about Governance"; steward survey Human Resources 5).
4. For passing on or handing over: the complaint is recorded (guarantee 1).

## Guarantees

1. A person receives the complaint and it is recorded in Employment & separation; *Proposed:* an AI agent may help record it and check its route only in a session that person drives, and never receives a complaint alone (scenario "A conduct complaint is received by a person, recorded and passed on"; graph mode and mode reason, candidates).
2. A recorded complaint is passed on for investigation in Employment & separation (same scenario; scenario "A wage complaint is received ..."; `mgmt:catalog/contract/complaint-investigation`, precondition 1).
3. The person who raised the complaint is handed over for protection and support in Organizational well-being (scenario "A conduct complaint is received ..."; graph edges "protection and support for the person who raised the complaint" and "Hand-off of complainants needing protection from intake and investigation").
4. A complaint that arrives as an HR enquiry is recorded here as a complaint and is not answered as an enquiry (scenario "A wage complaint is received ..."; `mgmt:catalog/contract/employee-hr-enquiries`, guarantee 3).
5. A complaint about a Management Team member is not recorded here, and the person who brought it is told that Governance receives it (scenario "A complaint about a Management Team member is not received here"; policy, item 1).
6. A report about Governance is not recorded as a conduct complaint; it stays in Human Resources, where governance report handling receives it (scenario "A report about Governance is not taken in as a conduct complaint"; policy, item 2).
7. Intake investigates nothing, decides no outcome and records no outcome (entry; Decisions from review, employee relations). No scenario of its own.
8. Nothing about the person who raised the complaint or the person it is about leaves Human Resources on this contract; only complaint trends in aggregate reach people-risk reporting (scenario "Nothing about the people concerned leaves Human Resources"; `mgmt:catalog/policy/people-risk-reported-in-aggregate-only`, point 2; glossary, "Complaint trends").
9. Protection starts once, at intake: the person who raised a recorded complaint is handed to Organizational well-being when it is received, whoever they are among those who may complain (steward survey Human Resources 5; "Intake accepts complaints from employees and from people outside the workforce").
10. A peer disagreement is offered conflict coaching and is not passed on for investigation ("A peer disagreement is offered conflict coaching"; steward survey Human Resources 5).
11. A complaint or concern about the whole Management Team is received here; one about someone working in Governance, including a disputed personal stake of someone working in Governance, is received from the Management Team and handled as a report about Governance (guarantee 6); a subject who is one of the C-level executives (to start, the CEO and the CTO) goes to the board ("A complaint about the whole Management Team is received here"; Team Management 8 and 9; mgmt4-049).
12. A complaint that surfaces in Business Support's conflict coaching reaches intake only when the person brings it, except where law puts the employer on notice; intake asks coaching for nothing ("A complaint raised in coaching is brought by the person"; Product Team Management 14).
13. The Employee relations investigator (`mgmt:role/employee-relations-investigator`) takes a complaint from intake to investigation; a holder of the role who is named in the complaint never takes it (third open register, R-25, mgmt3-102, The Board, 10 December 2026).
14. When every holder of the role that receives the complaint is named in it, the complaint concerns Management Team members and is not recorded here: the Corporate secretary (`mgmt:role/corporate-secretary`) receives it through `mgmt:capability/management-member-complaint-intake` in Governance. Its investigation then follows complaint investigation's guarantee 9 (an outside investigator engaged through Procurement), and the CEO and the CTO decide the outcome jointly, or the board where either is named (fourth open register, R-02, The Board, 11 December 2026; needs agreement from `mgmt-strategy-governance` for the Governance side).

## Error behaviour

Codes are defined in the Management Team's [`errors.md`](errors.md); the new ones are proposed with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The complaint is about a Management Team member | `mgmt.not-permitted.management-member-complaint-in-complaint-intake` | It is not recorded here (guarantee 5) | Brings it to Governance |
| The matter is a report about Governance itself | `mgmt.not-permitted.report-about-governance-taken-as-complaint` | It is not recorded as a conduct complaint (guarantee 6) | Has it received in governance report handling |
| A complaint is to be passed on or its complainant handed over, and it is not recorded | `mgmt.not-ready.complaint-not-received` (existing) | Nothing is passed on or handed over | Records the complaint first |
| *Proposed.* An AI agent would receive or record a complaint with no person driving the session | `mgmt.not-permitted.complaint-received-by-ai-agent` | Nothing is recorded (guarantee 1) | A person receives the complaint |
| The complaint record is asked for from outside Human Resources | `mgmt.not-permitted.complaint-record-requested-outside-human-resources` | Nothing about the individuals is returned (guarantee 8) | Asks for complaint trends in aggregate |
| *Proposed.* A complaint is asked for and none is recorded | `mgmt.not-found.complaint-not-recorded` | Nothing is returned | Checks which complaint is meant |
| *Proposed.* What a complaint holds, or in what form, must be known | `mgmt.undecided.complaint-content` | Nothing beyond the facts in Inputs is asked for | Stops and raises the open question (entry, open question 1) |
| Every holder of the role that would receive the complaint is named in it | `mgmt.not-permitted.management-member-complaint-in-complaint-intake` (existing; replaces `mgmt.undecided.intake-recipient-named-in-complaint`, fourth open register, R-02) | It is not recorded here (guarantee 14); where only some holders are named, a holder who is not named takes it (guarantee 13) | Brings it to the Corporate secretary in Governance (management member complaint intake) |
| *Proposed.* Who says whether the matter is a complaint or a peer disagreement must be known | `mgmt.undecided.complaint-or-peer-disagreement` | It is recorded as raised; nothing about it is passed to Business Support; the person may still be offered conflict coaching (guarantee 10) | Stops and raises the open question (entry, open question 5) |
| *Proposed.* The person who raised the complaint withdraws it | `mgmt.undecided.complaint-withdrawn` | The record stays; nothing further is passed on on an assumed rule | Stops and raises the open question (entry, open question 6) |

## Rules enforced

- `mgmt:catalog/policy/complaints-about-management-team-members-received-in-governance`: preconditions 2 and 3; guarantees 5 and 6; the first two error rows.
- `mgmt:catalog/policy/people-risk-reported-in-aggregate-only`, point 2: guarantee 8 and the error row on a request from outside Human Resources.
- The decision on employee relations (Management domain map, Decisions from review; no catalog rule): guarantees 2, 3 and 7.
- No external constraint is enforced: no law on receiving or keeping a complaint, or on protecting the person who raises it, is in the RAG (US federal and state; Canada).

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Complaint intake | triggers | Complaint investigation (`mgmt:capability/complaint-investigation`) | Guarantee 2: a recorded complaint is passed on for investigation (`mgmt:catalog/contract/complaint-investigation`, precondition 1; journey stages 2 and 4). The Employee relations investigator passes it (guarantee 13; R-25) |
| Complaint intake | triggers | Complainant protection and support (`mgmt:capability/complainant-protection-and-support`) | Guarantee 3: handing over the complainant starts protection (its contract, preconditions 1 and 2; graph edge "Hand-off of complainants ..."; journey stages 2 and 3) |
| Complaint route signposting (`bss:capability/complaint-route-signposting`) | precedes | Complaint intake | Order only: signposting at stage 1 hands nothing over; the person reports, or does not (`bss:catalog/contract/complaint-route-signposting`, Outputs; `bss:journey/complaint-signposting`, stages 3 and 4) |
| Employee HR enquiries (`mgmt:capability/employee-hr-enquiries`) | triggers | Complaint intake | Already in the graph; guarantee 4. Not a capability of this journey |

## Links

- Capability entry: [`../capabilities/complaint-intake.md`](../capabilities/complaint-intake.md)
- Specification: [`../specifications/complaint-intake.feature`](../specifications/complaint-intake.feature)
- Rules: [`../policies/complaints-about-management-team-members-received-in-governance.md`](../policies/complaints-about-management-team-members-received-in-governance.md); [`../policies/people-risk-reported-in-aggregate-only.md`](../policies/people-risk-reported-in-aggregate-only.md)
- Decisions: steward survey Human Resources 5, Team Management 8 and 9 (Management) and Management 14 (Product Team); third open register R-25; fourth open register R-02 and mgmt4-049. Management domain map, Decisions from review: "Who owns employee relations ...?", "Who handles a complaint about a Management Team member?"
- Cross-domain contracts it relies on: none. The hand-overs to investigation and to protection stay inside Human Resources. Nothing is handed to Governance or to Business Support.

## Open questions

1. What a complaint holds and in what form (entry, open question 1).
2. *Settled (third open register, R-25):* the Employee relations investigator takes a complaint from intake to investigation, never someone named in the complaint (guarantee 13).
3. A person at intake named in the complaint is settled (guarantee 13; and, when every holder of the role is named, guarantee 14, fourth open register, R-02). A withdrawn complaint is open (entry, open questions 4 and 6). Who may complain is settled (steward survey Human Resources 5).
4. Complaint or peer disagreement: a disagreement is offered coaching (guarantee 10), but who says a matter is one is not recorded, and no context-map row links Employment & separation with Conflict coaching & advice (entry, open question 5).
5. Where intake learns whether the person complained about is a Management Team member (Inputs).
6. How long the record is kept (entry, open question 7).
7. What the law requires (entry, open question 9). No guarantee states a legal duty.
8. Guarantee 7 has no scenario.
