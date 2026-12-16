---
id: bss:catalog/contract/service-usage-recording
status: accepted
steward: bss:role/service-request-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/service-usage-recording
graph_nodes: [bss:capability/service-usage-recording]
sources:
  - bss:catalog/capability/service-usage-recording
  - bss:catalog/specification/service-usage-recording
  - bss:catalog/policy/usage-is-not-a-basis-for-charging
  - bss:catalog/contract/service-request-intake
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management other 17)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-058; bss3-047)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-110)
---

# Service usage recording: capability contract

Promises Business Support's reporting, planning and satisfaction measurement that a team's recorded service request stands in the record of service usage; and promises every team that the recording asks nothing of it, decides nothing about its request and is never a basis for charging. Limited to the journey *Equipping a team to hire and interview* (`bss:journey/hiring-practice-training`, stage 1).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The recorded service request | That a team asked, for which service, as the team worded it (output of Service request intake). In this journey: that a team asked for hiring or interviewing training | Service catalog & service levels (Service request intake; context-map row "service usage": "Requests are recorded as usage") | no: the usage record takes the team and the service only (Team Management other 17) | for every service except screening |
| Screening delivered | That a screening was delivered to the requesting team; no candidate data | Candidate screening support (`bss:capability/preliminary-candidate-screening`; People Enablement 1) | no | for a screening, after delivery |
| Count of deal requests | How many deal requests a team made to Contract support in the period: a count only, one per team per period, never with deal terms, customer names, values or the request's wording. The request itself goes straight to Contract support and not through Service request intake (bss3-047) | Contract support (bss4-058, fourth open register, 11 December 2026). Which Contract support capability sends it is not named | no | for deal requests, once per team per period |
| *Proposed.* The fixed rules for recording | What a usage record holds and how a request becomes one (graph, reason for the mode: "under fixed rules") | Open: not recorded. The Service demand analyst (`bss:role/service-demand-analyst`) contributes the "Shape of the usage record needed for reporting and planning" | no | always; Open (open question 2) |
| *Proposed.* What the team used beyond its request | That the service asked for was delivered | Open: no source says what it is or where it comes from (open question 1) | Open | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Recorded service usage | That a team requested a Business Support service, and which service; as a record of use and never as a charge | Held in Service usage & demand reporting, for Team usage reporting, Demand and capacity planning and Service satisfaction measurement (same subdomain); read by the Service demand analyst and the Service request coordinator | no: per team and per service only, no named individuals (Team Management other 17); the requester's name and the request as the team worded it are never copied into it (confirmed with Data Management & Security, Q-110) |

## Preconditions

1. The team's service request has been recorded at intake (`bss:capability/service-request-intake`, contract guarantees 1 and 5; context map, "Requests are recorded as usage"; specification, first scenario); or, for a screening, a report that it was delivered has come from Candidate screening support (People Enablement 1; specification, screening scenario); or, for deal requests, the period's count for the team has been reported from Contract support (bss4-058).
2. Service usage has been recorded before it is read (specification, fifth scenario).

## Guarantees

1. A recorded service request is recorded as service usage: the record of service usage shows that the team asked for that service ("A team's recorded training request is recorded as service usage").
2. *Proposed.* Recorded service usage rests on the recorded service request only; nothing is recorded where no service request was recorded ("A team's recorded training request is recorded as service usage"; "No service usage is recorded where no service request was recorded"; graph, reason for the mode).
3. Recording asks the team to approve nothing, and neither approves nor refuses the team's request; it is never a condition of being served ("Recording service usage asks nothing of the team"; context map, design principle 2).
4. Recorded service usage is never provided as a basis for charging a team, and no team is charged for its use of Business Support services ("Recorded service usage is never a basis for charging a team").
5. Recorded service usage is there for the Service demand analyst to draw on, to report usage back to the team, to plan Business Support's capacity and to ask the team how its request was handled ("Recorded service usage is there for reporting, planning and satisfaction measurement"; precondition 1 of the contracts for Team usage reporting, Demand and capacity planning and Service satisfaction measurement).
6. Recorded service usage says nothing about the team's vacancy, candidates or hiring decision (entry, Exceptions; journey outcome, "the team runs its own hiring"). No scenario: the specification states what the record rests on (guarantee 2).
7. A screening is recorded as service usage after it is delivered, from Candidate screening support's report, as that a screening was delivered to the team; the record holds no candidate data ("A delivered screening is recorded as service usage with no candidate data"; People Enablement 1).
8. Recorded service usage is counted per team and per service only and names no individual; the requester's name and the request as the team worded it are never copied into the usage record ("Recorded service usage names no individual"; Team Management other 17; confirmed with Data Management & Security, Q-110, second confirmation cycle, 10 December 2026).
9. Deal requests are recorded as service usage from Contract support's count only: one count per team per period, never with deal terms, customer names, values or the request's wording. The deal request itself still goes straight to Contract support and never through Service request intake, so guarantee 2's "recorded service request" does not apply to it ("A team's deal requests are recorded as one count per period"; bss4-058, fourth open register, 11 December 2026; bss3-047).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* Service usage is to be recorded and no service request is recorded for that team and service | `bss.not-found.no-service-request-recorded` | No service usage is recorded (guarantee 2) | The team asks for the service if it wants it; usage is recorded once the request is |
| Service usage is asked for and none has been recorded | `bss.not-ready.service-usage-not-recorded` | Nothing is returned in its place | Have the requests recorded as usage, then ask again |
| The record of service usage is asked for as a basis for charging a team | `bss.declined.usage-not-a-basis-for-charging` | The record is not provided for that purpose; no team is charged (guarantee 4) | Nothing; teams are not charged for Business Support's services |
| *Proposed.* Something is to be recorded of what a team used beyond its request (that the service was delivered, or how much of it) | `bss.undecided.use-beyond-request-not-defined` | The recorded request stands as service usage (guarantee 1); nothing more is recorded | Stops and raises the open question (open question 1) |
| *Proposed.* A request for a confidential service (coaching, conflict coaching) is to be recorded as service usage | `bss.undecided.confidential-service-use-in-usage-record` | Open: what may be recorded without revealing who was coached is not decided. Does not arise in this journey | Stops and raises the open question (gap in `bss:journey/individual-coaching-engagement`) |
| *Proposed.* A request for a service the catalog does not list is to be recorded as service usage | `bss.undecided.unlisted-request-as-usage` | Open: whether unmet requests are recorded as usage or kept separately is not decided | Stops and raises the open question (gap in `bss:journey/unlisted-request-handling`) |
| *Proposed.* The team withdraws or changes its request after it was recorded as service usage | `bss.undecided.service-request-withdrawn-or-changed` | Open | Stops and raises the open question (entry, open question 5) |
| *Proposed.* Recorded service usage is asked for by a role outside Service usage & demand reporting and Service catalog & service levels | `bss.undecided.service-usage-readers` | Nothing is provided; the record stays available inside the Service Management domain (guarantee 5) | Stops and raises the open question (open question 4). A team reads its own usage in its usage report (Team usage reporting) |

## Rules enforced

- `bss:catalog/policy/usage-is-not-a-basis-for-charging`: guarantee 4 and the decline.
- Enable, don't gate, and "never routine approval gates" (context map, design principle 2 and design rules; no catalog entry yet): guarantee 3.

## Related capabilities

Edges inside `bss:journey/hiring-practice-training` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Service usage recording | requires | Service request intake (`bss:capability/service-request-intake`) | Precondition 1 holds only because intake recorded the request (intake contract, guarantees 1 and 5; context map, "Requests are recorded as usage"). Both are in stage 1 |
| Service satisfaction measurement (`bss:capability/service-satisfaction-measurement`) | requires | Service usage recording | That contract's precondition 1 names this capability: the team's request "has been recorded as service usage". Stage 6 after stage 1 |

Outside this journey: Preliminary candidate screening (`bss:capability/preliminary-candidate-screening`) `triggers` Service usage recording, for a screening recorded after delivery (People Enablement 1; in the graph). Contract support's deal-request count reaches Service usage recording (bss4-058); no source names the sending capability, so no edge is reported.

No edge to Hiring and interviewing training and materials (`bss:capability/hiring-and-interviewing-training`) is reported: its contract takes the team's asking as its precondition and does not name recorded usage, and no source says the training waits for the record. Whether usage is also recorded after the training is delivered is open question 1.

## Links

- Capability entry: [`../capabilities/service-usage-recording.md`](../capabilities/service-usage-recording.md)
- Specification: [`../specifications/service-usage-recording.feature`](../specifications/service-usage-recording.feature)
- Rules: [`../policies/usage-is-not-a-basis-for-charging.md`](../policies/usage-is-not-a-basis-for-charging.md)
- Decisions: Business Support domain map, Scope decisions, "Funding". No "Decisions from review" row concerns usage recording.
- Cross-domain contracts it relies on: none. The row "service usage" is inside the Service Management domain, where subdomains share a model. Usage reaches a Product Team only as a usage report, under [`service-usage-demand-reporting-to-team-budget-pl-usage-reports.md`](service-usage-demand-reporting-to-team-budget-pl-usage-reports.md), which belongs to Team usage reporting.

## Open questions

1. When usage is recorded (at the request, at delivery, or both) and what is recorded of what a team used beyond its request (entry, open question 1). Guarantee 1 covers the request only, as the context map does. The answer could move this capability to another stage of the journey.
2. The fixed rules usage is captured under, and the shape of the usage record (entry, open question 2). Until they are written, "under fixed rules" cannot be checked.
3. Which teams' requests are recorded (entry, open question 3), and whether hiring and interviewing training is a listed service (entry, open question 4).
4. Who may read recorded service usage outside the Service Management domain; `mgmt:journey/service-performance-review` uses this capability and no context-map row carries service usage to the Management Team (entry, open question 6).
5. Confidential services, unlisted requests, and a request withdrawn or changed (entry, open question 5).
6. How long a usage record is kept (entry, open question 7). That it holds no personal data is decided (Team Management other 17) and confirmed with Data Management & Security (Q-110, 10 December 2026); how small-team counts are shown is policy content still open (Data Management & Security 18).
7. The codes `bss.not-found.no-service-request-recorded`, `bss.not-ready.service-usage-not-recorded` and `bss.undecided.service-request-withdrawn-or-changed` are reused; their recorded meanings name intake and the demand view, not usage recording.
