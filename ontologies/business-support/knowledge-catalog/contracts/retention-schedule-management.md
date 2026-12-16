---
id: bss:catalog/contract/retention-schedule-management
status: accepted
steward: bss:role/records-manager
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/retention-schedule-management
graph_nodes: [bss:capability/retention-schedule-management]
sources:
  - bss:catalog/capability/retention-schedule-management
  - bss:catalog/specification/retention-schedule-management
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - mgmt:catalog/policy/employment-and-payroll-records-kept
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - mgmt:catalog/contract/employee-record-keeping
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 14)
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
---

# Retention schedule management: capability contract

Promises whoever holds a record that the retention schedule states how long that kind of record is kept, that a period is published only once the Records manager has approved it, that a period is not shorter than a legal minimum the repository records, and that carrying the period out stays with the holder. Written for one journey: the close-out of a resignation or retirement (`mgmt:journey/voluntary-separation`, stage 7), where the record is the employee record of a person whose employment has ended, held in the Management Team's Employment & separation.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* The kind of record | Which kind of record a period is to be set or read for; here, the employee record of a former employee | Open. For this journey, Employment & separation (Management Team), which holds the record; no context-map row carries it (open question 2) | no | always |
| *Proposed.* The legal requirements for retention | The minimum periods the law sets for the kind of record, each with its jurisdiction. Held for employment and payroll records at US federal and Canada federal level only (`mgmt:catalog/policy/employment-and-payroll-records-kept` and its research notes) | Open. No context-map row carries legal requirements for retention to this subdomain (open question 3) | no | always |
| Retention rules for personal data | The rules privacy places on how long personal data is kept. Not written | Privacy & data protection (context map: "retention rules") | no | when the kind of record holds personal data |
| *Proposed.* The jurisdictions in scope | The US states and Canadian provinces whose rules apply. Not recorded | Open | no | Open |
| *Proposed.* The Records manager's approval | That the Records manager approved the proposed period, or did not | Records manager | no | before a period is published |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The proposed retention period | A period for the kind of record, with the legal requirements and retention rules behind it and the jurisdiction of each | Records manager | no |
| The published retention period | How long the kind of record is kept and when it is disposed of | Whoever holds the record; here Employment & separation (Management Team). Open: no context-map row carries it (open question 2) | no |
| *Proposed.* The record of the approval | That the Records manager approved the period, and when | Held in Records management & retention | no |

No input or output is personal data: the schedule is a rule about kinds of record. The employee record itself never enters this capability; it stays in Employment & separation.

## Preconditions

1. A kind of record is named for which a period is to be set, changed or read (Inputs; scenario "A retention period is published only once the Records manager has approved it", Given).
2. The legal requirements for retention that the repository holds for the kind of record are at hand, each with its jurisdiction (`mgmt:catalog/policy/employment-and-payroll-records-kept`; scenario "A proposed period shorter than a recorded legal minimum is not published", Given). Partly true: US federal and Canada federal only.
3. For a kind of record that holds personal data: Privacy & data protection has handed over retention rules for personal data (context map; scenario "A period for records that hold personal data follows the retention rules from Privacy & data protection", Given). Not yet true: none is written.
4. For reading a period: the retention schedule sets a period for the kind of record (scenario "Whoever holds the record carries out the published period", Given). Not yet true for employee records (entry, open question 2).

## Guarantees

1. *Proposed.* A retention period is published only once the Records manager has approved it ("A retention period is published only once the Records manager has approved it").
2. A published period applies to every record of its kind, wherever it is held, and is carried out by whoever holds the record; no record is closed, kept or disposed of here ("Whoever holds the record carries out the published period").
3. A period shorter than a legal minimum the repository records for the kind of record is not published ("A proposed period shorter than a recorded legal minimum is not published"). US federal and Canada federal only.
4. A proposed period for records that hold personal data follows the retention rules handed over from Privacy & data protection ("A period for records that hold personal data follows the retention rules from Privacy & data protection").
5. The schedule lifts no legal hold ("The retention schedule lifts no legal hold").
6. *Proposed.* Every proposed and published period names the jurisdiction of each legal requirement behind it, and what is not covered (repository jurisdiction rule; *Proposed* shape, no scenario covers it).
7. *Proposed.* The published period for a kind of record, and the record of its approval, can be read afterwards (Outputs; *Proposed* shape, no scenario covers it).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A period is proposed and the Records manager has not yet approved it | `bss.not-ready.retention-period-not-approved` | Nothing is published (guarantee 1) | Waits for the approval |
| *Proposed.* The Records manager does not accept the proposed period | `bss.declined.retention-period-not-accepted` | Nothing is published; a period already published stays as it is | Proposes a changed period |
| The proposed period is shorter than a recorded legal minimum | `bss.declined.retention-period-below-legal-minimum` | Nothing is published (guarantee 3) | Proposes a period that meets the minimum |
| No period is published for the kind of record asked about | `bss.not-found.no-retention-period-published` | Nothing is returned; the holder disposes of nothing on an assumed period | Asks for a period to be set |
| *Proposed.* No period is set for the employee records of former employees | `bss.undecided.employee-record-retention-period` | The record is kept; none is disposed of on an assumed period | Stops and raises the open question with Records management & retention (entry, open question 2) |
| *Proposed.* The US states or Canadian provinces whose rules apply are not recorded | `bss.undecided.retention-jurisdictions-in-scope` | A period is proposed only with the open point named; no state or province is chosen | Stops and raises the open question (entry, open question 5) |
| *Proposed.* A retention rule for personal data points to a shorter period than a legal minimum | `bss.undecided.retention-rule-against-legal-minimum` | Nothing is published on an assumed answer | Stops and raises the open question (entry, open question 6) |
| *Proposed.* The published period is to be passed to a holder and no hand-over is defined | `bss.undecided.retention-schedule-handover-message` | The period is published in the schedule; nothing is reported as handed over | Stops and raises the open question (entry, open question 3) |

`bss.not-ready.retention-period-not-passed` and `bss.declined.records-under-legal-hold` (existing) are raised by the capabilities that hold and dispose of records, not here. The period for the records of candidates not hired is set: 2 years from the end of the hiring, never from before the decision not to hire, unless a legal hold applies (The Board, third open register, P-18, 10 December 2026; whether law requires another period is evidence still owed, bss3-089). `bss.undecided.candidate-record-retention-period` retires.

## Rules enforced

- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: guarantee 2.
- `mgmt:catalog/policy/employment-and-payroll-records-kept` (external constraint; US federal and Canada federal only): precondition 2; guarantee 3 and its error.
- The context-map link Privacy & data protection to Records management & retention ("retention rules"; "Retention follows privacy rules"): precondition 3; guarantee 4. A context-map row, not a catalog rule.
- The graph's mode (AI-led and human-approved, candidate): guarantee 1.

## Related capabilities

Edges to capabilities of this journey only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Retention schedule management | parallel_with | Employee record keeping (`mgmt:capability/employee-record-keeping`) | Both are used at stage 7, "Closing and retention of the employee record"; no source orders them |

Not reported, because the sources do not show it: `Employee record keeping requires Retention schedule management`. The decision that the holder carries the rule out points that way, but Employee record keeping's contract covers the opening of a record only and no context-map row carries the schedule to Employment & separation. No edge from the stage 6 capability (Exit feedback collection): the schedule does not depend on it.

## Links

- Capability entry: [`../capabilities/retention-schedule-management.md`](../capabilities/retention-schedule-management.md)
- Specification: [`../specifications/retention-schedule-management.feature`](../specifications/retention-schedule-management.feature)
- Rules: [`../policies/retention-schedule-and-legal-holds-reach-everything.md`](../policies/retention-schedule-and-legal-holds-reach-everything.md), [`../../../management/knowledge-catalog/policies/employment-and-payroll-records-kept.md`](../../../management/knowledge-catalog/policies/employment-and-payroll-records-kept.md)
- Decisions: Business Support and Management domain maps, Decisions from review, "How far do legal holds and the retention schedule reach?" and "Who may request a legal hold?"
- Cross-domain contracts it relies on: none. The link Privacy & data protection to Records management & retention is inside one domain, which shares a model. No context-map row carries the retention schedule to Employment & separation, so no cross-domain contract was written (open question 2).

## Open questions

1. Whether stage 7 sets a period or reads one (entry, open question 1). The contract covers both; which the journey means decides whether the stage waits on an approval.
2. No context-map row carries the kind of record in, or the published period out, between Records management & retention and Employment & separation (entry, open question 3). Needs agreement from `mgmt-human-resources`.
3. Where the legal requirements for retention come from: no context-map row carries them to this subdomain (entry, open question 4).
4. Preconditions 3 and 4 are not yet true: no retention rule for personal data and no period is written (entry, open question 2).
5. State and provincial law, and where a Canadian employee's record is hosted (entry, open question 5).
6. Whether more than the Records manager's approval is needed (entry, open question 11).
7. How the schedule is published and a change announced, and how the holder reports that the rule was carried out (entry, open questions 9 and 10).
