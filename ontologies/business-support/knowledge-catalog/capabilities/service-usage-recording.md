---
id: bss:catalog/capability/service-usage-recording
status: accepted
steward: bss:role/service-request-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/service-usage-recording]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/policy/usage-is-not-a-basis-for-charging
  - bss:catalog/contract/service-request-intake
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management other 17)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-058; bss3-047)
---

# Service usage recording

Recording what each team requests and uses from Business Support, as a record of use and never as a basis for charging. This entry is limited to what the journey *Equipping a team to hire and interview* uses of it: a team's request for hiring or interviewing training, once recorded at intake, is recorded as service usage.

## Where it sits

Subdomain **Service usage & demand reporting**, in the Business Support Team's **Service Management** domain. (A subdomain says where the responsibility sits; it does not act.) The domain map gives the subdomain's responsibility as "What each team uses, reported transparently, to plan Business Support's capacity (not to charge teams)".

The graph relates the capability to Service catalog & service levels ("source of the requests recorded as usage"). The context map carries the row inside the domain: "Service catalog & service levels | Service usage & demand reporting | service usage | Requests are recorded as usage". The two subdomains are in one domain and share a model (context map, shared kernel: "Service, service level, request, usage").

## Roles

- **Accountable:** Service request coordinator (`bss:role/service-request-coordinator`).
- **Contributing:** Service demand analyst (`bss:role/service-demand-analyst`): "Shape of the usage record needed for reporting and planning".
- **In this journey, stage 1:** the stage names the Service request coordinator and the Membership coordinator of the Product Team (`pt:role/membership-coordinator`). The Membership coordinator makes the request at intake and has no part in recording it as usage; the graph has no edge from that role to this capability.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **deterministic**; provider **in-house**. Reason given there: "Usage is captured automatically from request records under fixed rules, with no judgement on any single case."

The fixed rules themselves are not recorded anywhere (open question 2).

*Proposed (shape only):* what is kept is called a **usage record**: one for each recorded service request, saying which team asked for which service. The glossary has *Service usage* for the whole; it has no name for one record.

## Starts when

A team's service request has been recorded at intake (`bss:capability/service-request-intake`; context map, "Requests are recorded as usage"). In `bss:journey/hiring-practice-training`, stage 1, "Intake of the training request": "A team asks Business Support for hiring or interviewing training, typically ahead of filling a vacancy" (journey trigger), and the request has been recorded. The journey map gives no separate trigger for this capability inside the stage.

A team's screening request is the exception: it goes straight to Candidate screening support, not through intake, and the screening is recorded as service usage after it is delivered, from Candidate screening support's report that a screening was delivered, with no candidate data (steward survey, People Enablement 1; Team Management other 18).

## Ends when

The team's request stands in the record of service usage, where Team usage reporting, Demand and capacity planning and Service satisfaction measurement can draw on it (their contracts' precondition 1). In this journey the training then goes ahead (stages 2 to 5) and the team is later asked how its request was handled (stage 6).

## Exceptions

Settled by a recorded source:

- **Recording is not a gate.** It is a record of what was asked, made from the request record; it approves nothing, refuses nothing and asks nothing of the team. Interfaces to Product Teams are "services or published constraints with help to meet them, never routine approval gates" (context-map design rules; context map, design principle 2).
- **Charging.** The record is never a basis for charging a team ([usage is not a basis for charging](../policies/usage-is-not-a-basis-for-charging.md), whose scope names this capability).
- **Nothing to record.** Usage is captured "from request records" (graph, reason for the mode): where no request has been recorded at intake, no usage is recorded, except a delivered screening and deal requests (next two points).
- **A screening.** Recorded after delivery, from Candidate screening support's report, as that a screening was delivered to a team; the record holds no candidate data, and the service desk holds none (People Enablement 1).
- **Deal requests.** A deal request goes straight to Contract support, not through intake (bss3-047). Contract support reports each team's deal requests as a count only, one per team per period, never with deal terms, customer names, values or the request's wording, and that count is recorded as service usage (bss4-058, fourth open register, 11 December 2026). Which Contract support capability sends the count is not named.
- **Named people.** Usage is counted per team and per service only, with no named individuals and so no personal data (Team Management other 17); the requester's name and the request as the team worded it are never copied into the usage record (confirmed with Data Management & Security, Q-110, second confirmation cycle, 10 December 2026).
- **The team's hiring.** The record says that a team asked for training. It says nothing about the team's vacancy, candidates or hiring decision, which stay with the team (journey outcome: "the team runs its own hiring").

Not settled; each is an open question:

- What is recorded of what a team *used*, beyond that it asked: the graph description says "requests and uses"; the context map row speaks of requests only.
- A request for a confidential service (coaching): "What may be recorded as usage without revealing who was coached is not decided" (gap in `bss:journey/individual-coaching-engagement`). It does not arise in this journey.
- A request for a service the catalog does not list: "Whether unmet requests are recorded as usage or kept separately is not decided" (gap in `bss:journey/unlisted-request-handling`). It does not arise in this journey if the training is listed.
- A request withdrawn or changed after it was recorded as usage.

## Rules it depends on

- [Usage is not a basis for charging](../policies/usage-is-not-a-basis-for-charging.md) (Business Support Team, draft). Its Scope section names this capability; its `graph_nodes` do not yet list it (parked).
- "Enable, don't gate" (context map, design principle 2) and the context-map design rule "never routine approval gates". Recorded, but no catalog entry exists.
- The confidentiality wall around coaching (context map, design principle 3). Recorded, but no catalog entry exists; it belongs to Coaching & Advice. It does not arise in this journey.

No rule is recorded for what a usage record holds, when it is made, how long it is kept or who may read it. Each is an open question below, not an entry.

## Used by

- `bss:journey/hiring-practice-training`, "Equipping a team to hire and interview", stage 1, Intake of the training request.
- Also, per the graphs (not taken through phase 5): `bss:journey/legal-awareness-training`, `bss:journey/method-library-review`, `bss:journey/team-usage-reporting` and `bss:journey/demand-and-capacity-planning`, each at stage 1; `bss:journey/unlisted-request-handling`, `bss:journey/outside-buying-clarification` and `bss:journey/new-team-service-onboarding`, each at stage 4; `bss:journey/team-coaching-engagement` stage 5; `bss:journey/individual-coaching-engagement` stage 6; `bss:journey/service-request-fulfilment` stage 7; `mgmt:journey/service-performance-review` stage 1. Their uses are outside this entry.
- `bss:journey/candidate-screening-request` stage 5, after delivery (People Enablement 1; the stage and the edge `bss:capability/preliminary-candidate-screening` `triggers` this capability are listed in the People Enablement pass 1 notes).

## Specification

[`../specifications/service-usage-recording.feature`](../specifications/service-usage-recording.feature)

## Contract

[`../contracts/service-usage-recording.md`](../contracts/service-usage-recording.md) (draft)

## Personal data

Usage is counted per team and per service only, with no named individuals and so no personal data (Team Management other 17; confirmed with Data Management & Security, Q-110, 10 December 2026): the requester's name and the request as the team worded it are never copied into the usage record. A usage record does not name the person who asked or the members who were trained, and a screening's record holds no candidate data (People Enablement 1). Nothing about a person is stored in this repository.

## Open questions

1. **When usage is recorded: at the request, at delivery, or both.** This journey records usage at stage 1, with intake, before any training is given. `bss:journey/service-request-fulfilment` records it at stage 7, after the service is delivered, and the coaching journeys at the close of the engagement. The graph description says "requests and uses"; the context map row says "Requests are recorded as usage". No source says whether one record is made at the request and completed later, or whether a request never delivered counts as usage. The specification writes only the part the context map supports: a recorded request is recorded as usage. The answer could move this capability to another stage of this journey. *(Settled for screening, People Enablement 1: recorded after delivery.)*
2. **The fixed rules usage is captured under** (what a usage record holds, how services are named in it, how repeat requests are counted) are not recorded. The Service demand analyst's contribution, "Shape of the usage record needed for reporting and planning", is not written.
3. **Which teams' requests are recorded.** The domain map says "each team"; this journey takes the same request from the Business Support, Management and Technical Teams' own Membership & hiring ("Comes from"). The context maps carry rows to Product Teams only. This entry follows the domain map: any team's recorded request.
4. **Whether hiring and interviewing training is listed in the service catalog**, so that its request is a listed request. The catalog's content is not in the repository.
5. **Confidential services, unlisted requests, and a request withdrawn or changed** after it was recorded: see Exceptions.
6. **Who may read the record of service usage.** Inside the subdomain, reporting, planning and satisfaction measurement draw on it. `mgmt:journey/service-performance-review` uses this capability at stage 1, and no context-map row carries service usage to the Management Team (the row with Shared services management carries "Service agreements").
7. **Retention.** "Whether service usage records are company records under the retention schedule is not stated" (gap in the journey *Closing a team's service relationship*, stage 3). No period is recorded.
8. *(Closed, Q-110, 10 December 2026.)* **Personal data** (see above): none, per team and per service only (Team Management other 17), confirmed with Data Management & Security. How small-team counts are shown follows Business Support's data classification (Data Management & Security 18), policy content still open.
9. **Role question, parked:** who holds the Service request coordinator role is a role question for the Management domain map's open questions.
