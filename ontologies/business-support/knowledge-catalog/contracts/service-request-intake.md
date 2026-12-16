---
id: bss:catalog/contract/service-request-intake
status: accepted
steward: bss:role/service-request-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/service-request-intake
graph_nodes: [bss:capability/service-request-intake]
sources:
  - bss:catalog/capability/service-request-intake
  - bss:catalog/specification/service-request-intake
  - bss:catalog/policy/usage-is-not-a-basis-for-charging
  - bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management other 18)
---

# Service request intake: capability contract

Promises a team that its request for a Business Support service is recorded as the person who asked worded it and routed to the domain that provides the service, and that intake never approves, refuses or charges for the request. Covers the requests for Coaching & Advice services (steward survey, Coaching & Advice 4). A team's screening request does not pass through intake (People Enablement 1).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Service request | That a person in a team asks for a Business Support service, in the team's own terms: consensus facilitation, conflict coaching, individual or team coaching, TMLU facilitation or a walk. Made through the team's own request operation; AI may only draft it (Coaching & Advice 4) | The requesting team's Consensus decisions & escalation (for a Product Team, `pt:capability/facilitation-and-mediation-requests`); for TMLU facilitation, its Responsibilities & TMLUs; for a walk, its Project management | yes for conflict coaching and individual coaching (it shows who asks); otherwise no. What the record may hold is open (open question 6) | always |
| The published request route for the service | Which Business Support domain provides the service asked for | Service catalog & service levels (Service catalog publication) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The recorded service request | That the team asked, for which service, as the person who asked worded it | Held in Service catalog & service levels; available to Service usage & demand reporting (context-map row "service usage": "Requests are recorded as usage") | as the input |
| The routed service request | The recorded request, passed to the domain that provides the service | Consensus facilitation & escalation support, Conflict coaching & advice, Team & individual coaching or TMLU facilitation (Coaching & Advice 4; context-map rows in both teams' maps) | as the input |
| *Proposed.* Routings for review | Which request was routed to which domain | Service request coordinator (`bss:role/service-request-coordinator`), for the review afterwards | no |

## Preconditions

1. A person in a team has asked Business Support for a service through the team's own request operation (Coaching & Advice 4). A new team's acceptance of the facilitation offered at start-up is such a request.
2. A request route is published for the service asked for (`bss:capability/service-catalog-publication`; graph edge of the Service catalog owner, "Upkeep of the published request routes"). Consensus facilitation, conflict coaching, TMLU facilitation, coaching and walks are listed (Coaching & Advice 4).

## Guarantees

1. The request is recorded ("A team's request for a Coaching & Advice service is recorded and routed to the domain that provides it").
2. The request is routed to the Business Support domain that provides the service ("A team's request for a Coaching & Advice service is recorded and routed to the domain that provides it").
3. The request is taken as the team worded it; the team is not required to adopt Business Support's internal model to be served ("A team asks in its own terms"; context map, design principle 1).
4. Intake never approves or refuses a request and is never a condition a team must meet; it tests no condition of the service asked for ("Intake is a service to the team and never an approval gate"; graph description of the Service request coordinator; *Proposed:* the last clause, entry open question 4).
5. The recorded request is available to be recorded as service usage, and neither the request nor its record is a basis for charging a team ("A request is recorded as service usage and never as a basis for charging"; "Intake is a service to the team and never an approval gate").
6. *Proposed.* A request routed to a domain that does not provide the service is reviewed afterwards by the Service request coordinator and then routed to the domain that does ("A misrouted request is reviewed afterwards and reaches the domain that provides the service"; graph mode reason, candidate).
7. Intake records and routes only a request a person made; AI never makes the request ("Only a request a person made is recorded"; Coaching & Advice 4).
8. Intake receives no screening request and holds no candidate data; a screening request goes straight to Candidate screening support ("A screening request does not pass through intake"; People Enablement 1).
9. Intake does not close a request itself: a request for a Coaching & Advice service closes with the team when the providing domain reports that the help has ended ("A request closes when the providing domain reports that help has ended"; Coaching & Advice 4).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The service asked for is not in the catalog, so no request route is published for it | `bss.not-found.service-not-in-catalog` | The request is not routed as a listed service. Open: whether it is still recorded, and where it goes | Open: the candidate journey `bss:journey/unlisted-request-handling` covers it, with gaps of its own (entry, open question 7) |
| *Proposed.* It cannot be told which domain provides the service asked for | `bss.undecided.providing-domain-not-determined` | The request stays recorded (guarantee 1); no rule says what happens next | Stops and raises the open question (entry, open question 7) |
| *Proposed.* The request is to be handed to a providing domain outside Coaching & Advice as an agreed message | `bss.undecided.service-request-handover-message` | Open: for Coaching & Advice the row is decided (Coaching & Advice 4); a screening request does not pass through intake but goes straight to Candidate screening support (People Enablement 1); for the other providing domains no context-map row or cross-domain contract carries the request | Stops and raises the open question (open question 1) |
| *Proposed.* A request is asked about and none is recorded for that team and service | `bss.not-found.no-service-request-recorded` | Nothing is changed | The team asks for the service if it wants it |
| The record of requests is asked for as a basis for charging a team | `bss.declined.usage-not-a-basis-for-charging` | The record is not provided for that purpose; no team is charged (guarantee 5) | Nothing; teams are not charged for Business Support's services |
| *Proposed.* The team withdraws or changes its request after intake | `bss.undecided.service-request-withdrawn-or-changed` | Open | Stops and raises the open question (entry, open question 7) |
| *Proposed.* A request needs confidential handling (coaching) and something about it is to be recorded | `bss.undecided.confidential-request-record` | Open: what the intake record may hold is not decided; coaching content is never recorded | Stops and raises the open question (gap in `bss:journey/service-request-fulfilment`, stage 3) |

Conditions of the service asked for are not tested here: a request for individual coaching made on a member's behalf is refused in Team & individual coaching (`bss.not-ready.individual-coaching-not-requested`), not at intake (*Proposed:* guarantee 4).

## Rules enforced

- `bss:catalog/policy/usage-is-not-a-basis-for-charging`: guarantee 5 and the decline.
- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: the confidential-request row; intake records no coaching content.
- Context-map design principles 1 and 2 and the context-map design rule "never routine approval gates" (no catalog entry yet): guarantees 3 and 4.

## Related capabilities

The graph holds no typed edge between this capability and the Coaching & Advice capabilities it routes to. The edge `precedes` Screening criteria definition (`bss:capability/screening-criteria-definition`) is to be removed (People Enablement 1; listed in the People Enablement pass 1 notes).

Service catalog publication (`bss:capability/service-catalog-publication`) makes precondition 2 true; no edge is reported.

## Links

- Capability entry: [`../capabilities/service-request-intake.md`](../capabilities/service-request-intake.md)
- Specification: [`../specifications/service-request-intake.feature`](../specifications/service-request-intake.feature)
- Rules: [`../policies/usage-is-not-a-basis-for-charging.md`](../policies/usage-is-not-a-basis-for-charging.md), [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md)
- Decisions: Business Support domain map, Scope decisions, "Funding"; steward survey, Coaching & Advice 3 and 4, People Enablement 1, Team Management other 18 (`ontologies/business-support/domain-models/decisions-steward-survey.md`).
- Cross-domain contracts it relies on: none written. The rows to Consensus facilitation & escalation support, Conflict coaching & advice and TMLU facilitation are decided (Coaching & Advice 4); the row "Coaching is requested like any other service" to Team & individual coaching is in the context map.

## Open questions

1. The cross-domain contracts for the decided rows to Coaching & Advice are not written; for the other providing domains no row carries a request.
2. Whether `bss:journey/recruiting-partner-engagement` stage 1 still uses intake (entry, open question 11).
3. What the review of a misroute covers, how soon, and what the team is told (entry, open question 5). Guarantee 6 rests on the graph's candidate reason for the mode only.
4. Whether intake tests any condition of the service asked for (entry, open question 4). Guarantee 4's last clause is a proposed shape.
5. Unlisted requests, a providing domain that cannot be determined, and a request withdrawn or changed (entry, open question 7).
6. What the record of a request for conflict coaching or individual coaching may hold (entry, Personal data). Data Management & Security must review it.
7. Which teams may ask for services other than Coaching & Advice's (entry, open question 8), and whether any service level applies to intake (entry, open question 9).
