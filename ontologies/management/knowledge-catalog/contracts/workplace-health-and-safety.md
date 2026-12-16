---
id: mgmt:catalog/contract/workplace-health-and-safety
status: accepted
steward: mgmt:role/well-being-and-safety-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/workplace-health-and-safety
graph_nodes: [mgmt:capability/workplace-health-and-safety]
sources:
  - mgmt:catalog/capability/workplace-health-and-safety
  - mgmt:catalog/specification/workplace-health-and-safety
  - mgmt:catalog/contract/leave-administration
  - mgmt:catalog/contract/well-being-programmes
  - mgmt:catalog/capability/device-provisioning-and-lifecycle
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 7)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 16)
---

# Workplace health and safety: capability contract

Promises an employee who reports a hazard, an injury or an illness, or who returns from a long absence, that the matter is recorded and followed up by a person; promises Compliance the incident facts it tracks obligations and reporting from; and promises that nothing about a person's health and safety leaves Human Resources as people risk except in aggregate. It decides no workplace accommodation and no workers' compensation claim: no capability covers either.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A report of a hazard, an injury or an illness | What was reported; it may hold facts about a person's health | The employee; held in Organizational well-being | yes | when a report is made |
| *Proposed.* That an employee returns to work after a long absence | A fact about the employee. Open: who passes it, and that it never carries the reason is not decided (entry, open question 4) | Leave administration (Payroll & benefits) | yes | at a return from a long absence |
| Where the person works | The work location | Employee record keeping (Employment & separation); held there | yes | when an obligation depends on the place |
| The health and safety obligations | Published obligations and their controls | Compliance (context-map row "Health and safety obligations; reporting back") | no | when an obligation is applied |
| *Proposed.* What Workplace technology & support can supply | Devices and equipment people work with. Open: no context-map row carries the request (entry, open question 6) | Workplace technology & support | no | when a cause lies in equipment |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The health and safety record | The report and its follow-up | Organizational well-being; held there | yes |
| The incident facts | The facts of an incident, for the tracking of obligations and reporting, with nothing that identifies a person (Risk & Compliance 7) | Compliance | no |
| *Proposed.* The request for a device or equipment | That a person's device or equipment is to be supplied or replaced | Workplace technology & support. Open: no context-map row | yes |
| Health and safety trends | Trends in aggregate, as people risk; never individual data | Enterprise risk, by way of aggregate people-risk reporting (Organizational well-being) | no |

## Preconditions

1. A report has been made, or an employee's return from a long absence is known to Organizational well-being ("A report of a hazard, injury or illness is received and followed up by a person"; "A return from a long absence is followed up by a person").
2. Where an obligation is applied: Compliance has published the health and safety obligations for the place where the person works (`mgmt:capability/obligations-register-publication`; "Compliance tracks the obligations and the reporting").
3. Where trends are passed on: reports have been recorded ("Health and safety trends leave Human Resources only in aggregate").

## Guarantees

1. Each report is recorded in Organizational well-being ("A report of a hazard, injury or illness is received and followed up by a person").
2. A person holding the Well-being and safety coordinator role follows up each report and each return from a long absence; *Proposed:* an AI agent may assist and does not decide the follow-up (same scenario; "A return from a long absence is followed up by a person"; graph, mode reason).
3. The incident facts are passed to Compliance, which tracks the obligations and the reporting; nothing is reported to a regulator from Organizational well-being ("Compliance tracks the obligations and the reporting"; Decisions from review, "Who owns workplace health and safety?").
4. Where a cause lies in a device or equipment, it is asked of Workplace technology & support; this capability issues no device ("A cause that lies in equipment is remedied through Workplace technology & support").
5. Health and safety trends leave Human Resources as people risk only in aggregate; no individual data is passed ("Health and safety trends leave Human Resources only in aggregate"; Management domain map, Organizational well-being).
6. The follow-up of a return administers no leave and plans no cover ("A return from a long absence is followed up by a person"; Decisions from review, "Where does a team member's long absence sit?").
7. An obligation is applied only as Compliance has published it for the place where the person works; no place is assumed (entry, Rules it depends on; no scenario of its own).
8. Nothing that identifies a person reaches Risk & Compliance: incident facts go to Compliance without it, and named health and safety evidence that law requires is kept in Organizational well-being and inspected there. A group too small to hide a person is merged with another or withheld, and the reason is given to Enterprise risk (Risk & Compliance 7).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* No report or follow-up is recorded for what is asked | `mgmt.not-found.health-and-safety-report-not-recorded` | Nothing is returned or passed on | Checks what is asked for, or records the report |
| An obligation depends on the place and the record does not state where the person works | `mgmt.not-ready.work-location-not-recorded` (existing) | No place is assumed (guarantee 7) | Has the work location recorded |
| No health and safety obligations are published for the place where the person works | `mgmt.not-ready.health-and-safety-obligations-not-published-for-work-location` | No obligation is applied (guarantee 7); the report is still recorded and followed up | Asks Compliance for the obligations for that place |
| *Proposed.* A request for a workplace accommodation is made | `mgmt.undecided.workplace-accommodation-request` | The request is not decided here | Stops and raises the open question: accommodation sits in Organizational well-being (steward survey Human Resources 16), but no capability there covers it yet (journey gap; entry, open question 2) |
| *Proposed.* A workers' compensation claim arises from a report | `mgmt.undecided.workers-compensation-claim` | No claim is made or decided here | Stops and raises the open question (journey gap; entry, open question 3) |
| Health and safety data about one person is asked for from outside Human Resources | `mgmt.not-permitted.individual-health-and-safety-data-requested` | Nothing about a person is returned (guarantee 5) | Asks for trends in aggregate |
| *Proposed.* The group is so small that a trend could show one person | `mgmt.undecided.health-and-safety-aggregation-level` | No trend is returned for that group as it stands: it is merged with another or withheld, with the reason given to Enterprise risk (guarantee 8) | Merges or withholds the group; a group of fewer than 5 people is too small (third open register, P-15) |
| *Proposed.* How a request for a device or equipment reaches Workplace technology & support is asked | `mgmt.undecided.equipment-request-route` | The need is recorded in the follow-up; no device is issued here (guarantee 4) | Stops and raises the open question (entry, open question 6) |
| *Proposed.* What the follow-up of a return from a long absence holds, or what may be asked about a person's own workplace, is asked | `mgmt.undecided.return-to-work-follow-up-content` | The return is followed up by a person; nothing further is assumed | Stops and raises the open question (entry, open questions 4 and 5) |

## Rules enforced

- `mgmt:catalog/policy/obligations-published-once-for-every-domain`: precondition 2 and guarantee 7.
- The decision on workplace health and safety (Management domain map, Decisions from review; no catalog rule): guarantees 1 to 3.
- "Aggregate people-risk signals for enterprise risk (never individual data)" (Management domain map; no catalog entry): guarantee 5.
- The decision on a long absence (Decisions from review; no catalog rule): guarantee 6.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Workplace health and safety | parallel_with | Leave administration (`mgmt:capability/leave-administration`) | Both are in stage 6 of `mgmt:journey/long-absence`; no source orders them. The return is an input here, and who passes it is open, so no `requires` edge is reported |
| Workplace health and safety | parallel_with | Device provisioning and lifecycle (`mgmt:capability/device-provisioning-and-lifecycle`) | Both are in stage 6 of `mgmt:journey/long-absence` and in stage 3 of `mgmt:journey/health-and-safety-report`; no source orders them and no context-map row carries a request |
| Well-being programmes (`mgmt:capability/well-being-programmes`) | precedes | Workplace health and safety | Order of the journey only: well-being support during the absence is stage 5, the return is stage 6 |
| Workplace health and safety | requires | Obligations register publication (`mgmt:capability/obligations-register-publication`) | Precondition 2: an obligation is applied only as published. The capability is in stage 2 of this journey, for the leave rights |

## Links

- Capability entry: [`../capabilities/workplace-health-and-safety.md`](../capabilities/workplace-health-and-safety.md)
- Specification: [`../specifications/workplace-health-and-safety.feature`](../specifications/workplace-health-and-safety.feature)
- Rules: [`../policies/obligations-published-once-for-every-domain.md`](../policies/obligations-published-once-for-every-domain.md)
- Decisions: Management domain map, Decisions from review: "Who owns workplace health and safety?", "Where does a team member's long absence sit?", "Who leads when a government agency opens an inquiry or audit?"
- Cross-domain contracts it relies on: none exists. The context-map row "Health and safety obligations; reporting back" (Compliance to Organizational well-being) has no cross-domain contract; Compliance owns the obligations it exposes, so it is not written here. The row "Aggregate people risk (no individual data)" (Organizational well-being to Enterprise risk) has none either; it is carried by aggregate people-risk reporting ([contract](aggregate-people-risk-reporting.md)).

## Open questions

1. Settled (guarantee 8; Risk & Compliance 7): incident facts identify nobody, and named evidence the law requires stays in Organizational well-being. `mgmt.undecided.incident-facts-identifying-a-person` is no longer used here.
2. The request for a device or equipment crosses to Shared Operations with no context-map row. Reported, not invented.
3. The input "That an employee returns to work after a long absence" has no stated source: leave administration records the return, and its contract passes nothing about a person's leave outside Payroll & benefits.
4. Whether the "reporting back" half of the Compliance row is this capability's incident facts, and whether a cross-domain contract for that half would be Organizational well-being's to write.
5. A workplace accommodation and a workers' compensation claim have no capability (journey gaps); the two `undecided` codes stand in until one is decided. Accommodation is placed in Organizational well-being (steward survey Human Resources 16), which settles where it sits but names no capability, so `mgmt.undecided.workplace-accommodation-request` is kept (second open register, Confirmation 16 review, 10 December 2026). Likewise `mgmt.undecided.health-and-safety-aggregation-level` is kept: Risk & Compliance 7 settles what happens to a group too small to hide a person (guarantee 8), not the size below which a group is too small.
6. Aggregate people-risk reporting has no contract yet; guarantee 5 is stated from this side only.
