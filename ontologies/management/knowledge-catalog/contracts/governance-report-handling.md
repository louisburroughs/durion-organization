---
id: mgmt:catalog/contract/governance-report-handling
status: accepted
steward: mgmt:role/employee-relations-investigator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/governance-report-handling
graph_nodes: [mgmt:capability/governance-report-handling]
sources:
  - mgmt:catalog/capability/governance-report-handling
  - mgmt:catalog/specification/governance-report-handling
  - mgmt:catalog/policy/complaints-about-management-team-members-received-in-governance
  - mgmt:catalog/policy/people-risk-reported-in-aggregate-only
  - mgmt:catalog/contract/complaint-investigation
  - mgmt:catalog/contract/complainant-protection-and-support
  - mgmt:catalog/contract/management-member-complaint-intake
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 5)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-049; R-02)
---

# Governance report handling: capability contract

Promises the person who reports a concern about Governance that the report is received and handled in Human Resources and not in Governance, that a report about a C-level executive is left to the board's external investigator, that nobody investigates a report about themselves, that the person reporting is handed over for protection, and that the findings go only to whoever decides. It decides no outcome, and it does not say how a report reaches the board or how findings reach the C-level executives: neither is decided.

**C-level executive**, in this contract, means one of the C-level executives (to start, the CEO and the CTO), so the route still works if the board adds a C-level role. A C-suite title held as a team member (decision of 6 December 2026) is not a C-level executive here: a report about its holder follows the Management Team member route, and the CEO and the CTO decide the outcome (fourth open register, mgmt4-049, settled by consent; R-21).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The report about Governance | What the concern is, who reports it and whom or what in Governance it concerns. What a report holds is Open (entry, open question 8) | The person reporting, directly, or pointed to Human Resources by Governance (`mgmt:catalog/contract/management-member-complaint-intake`, guarantee 4) | yes | always |
| Whether the report concerns a C-level executive, or a Management Team member below C-level | A fact about the person the report concerns | Same source as the report | yes | always |
| The investigation findings | What the investigation found, including whether the report is upheld (glossary, "Investigation findings") | Complaint investigation (Employment & separation), its contract's guarantee 1 | yes | for passing the findings on |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The record that a report about Governance was received, and its route | That the report was received in Employment & separation, and whether it is for the board or for investigation here | Employment & separation; held there | yes |
| The report passed on for investigation | The report, for investigation by someone who is not its subject | Employee relations investigator (Employment & separation), on `mgmt:catalog/contract/complaint-investigation` | yes |
| The person reporting, needing protection and support | Who made the report, handed over for protection (graph edge "protection and support for the person who made the report") | Well-being and safety coordinator (Organizational well-being), on `mgmt:catalog/contract/complainant-protection-and-support` | yes |
| *Proposed.* A report about a C-level executive, for the board | The report, for the external investigator the board manages. Open: no route is decided (entry, open question 2) | Board member (external party, Board of directors & advisors) | yes |
| *Proposed.* The findings for the decision-maker | The findings, for the decision on the outcome. Open: no context-map row carries them, and for a report not about one Management Team member below C-level the decider is not recorded (entry, open questions 3 and 4) | Chief executive officer, Chief technology officer | yes |

## Preconditions

1. Someone has reported a concern about Governance or a person acting in it, a complaint about a member of Governance included, and the report has reached Human Resources ("A report about Governance is received in Human Resources, not in Governance"; "A complaint about a member of Governance is received here as a report about Governance"; journey trigger; steward survey Human Resources 5).
2. For passing the report on for investigation: the report does not concern a C-level executive ("A report about a C-level executive is left to the board"; policy, item 4).
3. For passing the report on for investigation: the person who would investigate it is not the person it concerns ("A report not about a C-level executive is investigated by someone who is not its subject"; Decisions from review, "Can a Management Team member's complaint be investigated from inside?").
4. For passing the findings on: the investigation findings are recorded in Employment & separation (`mgmt:catalog/contract/complaint-investigation`, guarantee 1; "The findings go to whoever decides, and decide nothing themselves").

## Guarantees

1. The report is received and recorded in Employment & separation, and is not received, investigated or decided in Governance ("A report about Governance is received in Human Resources, not in Governance"; policy, item 2; graph description).
2. A report about a C-level executive is not investigated in Employment & separation; it is for the external investigator the board manages, and the board decides the outcome ("A report about a C-level executive is left to the board"; policy, items 4 and 5).
3. Nobody investigates a report about themselves ("A report not about a C-level executive is investigated by someone who is not its subject").
4. The person reporting is handed over for protection and support in Organizational well-being (same scenario; graph `relates_to` Organizational well-being).
5. The findings decide nothing here; for a Management Team member below C-level they are for the C-level executives to decide ("The findings go to whoever decides, and decide nothing themselves"; Decisions from review, "Who decides the outcome ...?").
6. Nothing about the individuals concerned leaves Human Resources, except the findings for the decision on the outcome (same scenario; context map, Human Resources shared kernel; `mgmt:catalog/policy/people-risk-reported-in-aggregate-only`).
7. *Proposed.* A person receives, routes and passes on the report; an AI agent at most helps prepare the record in a session that person drives ("A person handles the report, with AI help only for the record"; graph mode, AI-assisted, and mode reason).
8. A complaint about a member of Governance is received here as a report about Governance; the person reporting is handed over for protection at intake, once; and the outcome is decided by someone other than the investigator ("A complaint about a member of Governance is received here as a report about Governance"; "The outcome is decided by someone other than the investigator"; steward survey Human Resources 5).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A report is to be routed or passed on and its receipt in Employment & separation is not recorded | `mgmt.not-ready.governance-report-not-received` | Nothing is routed or passed on | Records the receipt first |
| The matter is not a report about Governance | `mgmt.not-permitted.matter-not-a-report-about-governance` | It is not received here as a report about Governance | Brings a complaint about a Management Team member to Governance, and any other complaint to complaint intake |
| Governance, or a person acting in it, is asked to receive, investigate or decide the report | `mgmt.not-permitted.governance-report-handled-in-governance` | Nothing is passed to Governance for that purpose (guarantee 1) | Keeps the report in Employment & separation |
| An investigation here is asked for a report about a C-level executive | `mgmt.not-permitted.c-level-complaint-investigated-in-house` | No investigation is opened in Employment & separation (guarantee 2) | Leaves the report for the board |
| *Proposed.* A report about a C-level executive is to be taken to the board | `mgmt.undecided.governance-report-route-to-board` | The report stays recorded in Employment & separation; nothing is passed to the board or through Governance over an assumed route | Stops and raises the open question (entry, open question 2) |
| The person who would investigate is the person the report concerns, or is named in it | `mgmt.not-permitted.investigator-is-subject-of-complaint` | That person does not investigate it (guarantee 3) | A holder of the Employee relations investigator role who is not named investigates; if every holder is named, the outside employee relations investigator does, engaged through Procurement and reporting only to the deciding role ([complaint investigation](complaint-investigation.md), guarantee 9; fourth open register, R-02). `mgmt.undecided.substitute-investigator` is no longer used here |
| *Proposed.* Findings are to be passed on and none are recorded | `mgmt.not-found.investigation-findings-not-recorded` | Nothing is passed | Checks which report is meant, or waits for the investigation |
| *Proposed.* Findings about a Management Team member below C-level are to be passed to the C-level executives | `mgmt.undecided.findings-handover-to-executives-not-agreed` | The findings stay recorded in Employment & separation | Stops and raises the open question (entry, open question 3) |
| *Proposed.* The report is not about one Management Team member below C-level, and who decides its outcome is asked | `mgmt.undecided.governance-report-decider-not-defined` | The findings stay recorded in Employment & separation; nobody is treated as the decider on an assumption | Stops and raises the open question (entry, open question 4) |
| The report or the findings are asked for from outside Human Resources, other than for the decision on the outcome | `mgmt.not-permitted.investigation-findings-requested-outside-human-resources` | Nothing about the individuals is returned (guarantee 6) | Asks for complaint trends in aggregate |
| *Proposed.* An AI agent would receive, route or pass on the report without a person | `mgmt.not-permitted.governance-report-handled-by-ai-agent` | Nothing is received, routed or passed on (guarantee 7) | A person does it |
| *Proposed.* What the person reporting or the person concerned is told is asked | `mgmt.undecided.investigation-notice-to-people-concerned` | Nothing is passed to them on this contract | Stops and raises the open question (entry, open question 8) |

## Rules enforced

- `mgmt:catalog/policy/complaints-about-management-team-members-received-in-governance`: items 2, 4, 5 and 6 show in guarantees 1, 2, 3 and 5, preconditions 2 and 3, and the rows on Governance handling, a C-level executive and an investigator who is the subject.
- `mgmt:catalog/policy/people-risk-reported-in-aggregate-only`: guarantee 6 and the row on requests from outside Human Resources.
- `mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance`: applied in complaint investigation, not here; a report about the code itself is open (entry, open question 5).

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Governance report handling | triggers | Complaint investigation (`mgmt:capability/complaint-investigation`) | Guarantee 3 and output "The report passed on for investigation"; the complaint investigation contract's precondition 1 names governance report handling as a source; journey stages 1 and 4 |
| Governance report handling | triggers | Complainant protection and support (`mgmt:capability/complainant-protection-and-support`) | Guarantee 4; that contract's inputs name governance report handling; graph `relates_to` Organizational well-being; journey stage 3 |

Not shown: precondition 4 depends on complaint investigation's findings, which would be a `requires` edge in the opposite direction to the `triggers` edge above (Open questions, 4). No edge to board reporting (`mgmt:capability/board-reporting`): how a report reaches the board is not decided (journey stage 2 gap).

## Links

- Capability entry: [`../capabilities/governance-report-handling.md`](../capabilities/governance-report-handling.md)
- Specification: [`../specifications/governance-report-handling.feature`](../specifications/governance-report-handling.feature)
- Rules: [`../policies/complaints-about-management-team-members-received-in-governance.md`](../policies/complaints-about-management-team-members-received-in-governance.md); [`../policies/people-risk-reported-in-aggregate-only.md`](../policies/people-risk-reported-in-aggregate-only.md)
- Decisions: Management domain map, Decisions from review: "Who handles a complaint about a Management Team member?", "Who decides the outcome of a complaint about a Management Team member?", "Can a Management Team member's complaint be investigated from inside?"
- Cross-domain contracts it relies on: none. Its hand-overs to complaint investigation and to Organizational well-being stay inside Human Resources (shared kernel). No context-map row carries a report from Employment & separation to the board, or findings to the C-level executives.

## Open questions

1. How a report about a C-level executive reaches the board without passing through Governance (entry, open question 2). Reported, not invented.
2. How the findings reach the C-level executives (entry, open question 3).
3. Who decides a report about Governance that is not about one Management Team member below C-level (entry, open question 4).
4. Whether a `requires` edge from this capability to complaint investigation is wanted beside the `triggers` edge in the other direction (precondition 4).
5. What the law requires of receiving and investigating such a report, and any protection for the person reporting (entry, open question 9). No guarantee states a legal duty.
