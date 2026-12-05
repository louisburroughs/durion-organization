---
id: bss:catalog/contract/service-request-intake
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/service-request-intake
graph_nodes: [bss:capability/service-request-intake]
sources:
  - bss:catalog/capability/service-request-intake
  - bss:catalog/specification/service-request-intake
  - bss:catalog/policy/usage-is-not-a-basis-for-charging
  - bss:catalog/policy/screening-is-advisory
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
---

# Service request intake: capability contract

Promises a team that its request for a Business Support service is recorded as the team worded it and routed to the domain that provides the service, and that intake never approves, refuses or charges for the request. Limited to the journey *Preliminary screening of candidates for a team* (`bss:journey/candidate-screening-request`, stage 1).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Service request | That a team asks for a Business Support service, in the team's own terms. In this journey a screening request: that a team with an open role asks for screening | In this journey the Membership coordinator (`pt:role/membership-coordinator`). Open: which Product Team subdomain the request comes from; the graph and the context maps name Purchasing & outside services (open question 1) | no. Open: whether the record names the person who asked (entry, Personal data) | always |
| The published request route for the service | Which Business Support domain provides the service asked for | Service catalog & service levels (Service catalog publication) | no | always. Open: whether preliminary screening is listed (entry, open question 3) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The recorded service request | That the team asked, for which service, as the team worded it | Held in Service catalog & service levels; available to Service usage & demand reporting (context-map row "service usage": "Requests are recorded as usage") | no (as above) |
| The routed service request | The recorded request, passed to the domain that provides the service | In this journey Candidate screening support (journey stage 2). No context-map row carries it (open question 1) | no (as above) |
| Routings for review | Which request was routed to which domain | Service request coordinator (`bss:role/service-request-coordinator`), for the review afterwards | no (as above) |

## Preconditions

1. A team has asked Business Support for a service; in this journey, a team with an open role asks for candidates to be screened (journey trigger; specification, first scenario; `bss:catalog/policy/screening-is-advisory`, point 1).
2. A request route is published for the service asked for (`bss:capability/service-catalog-publication`; graph edge of the Service catalog owner, "Upkeep of the published request routes"). Open: whether preliminary screening is listed (entry, open question 3).

## Guarantees

1. The request is recorded ("A team's screening request is recorded and routed to the domain that provides screening").
2. The request is routed to the Business Support domain that provides the service; a screening request reaches Candidate screening support ("A team's screening request is recorded and routed to the domain that provides screening").
3. The request is taken as the team worded it; the team is not required to adopt Business Support's internal model to be served ("A team asks in its own terms"; context map, design principle 1).
4. Intake never approves or refuses a request and is never a condition a team must meet; it tests no condition of the service asked for ("Intake is a service to the team and never an approval gate"; graph description of the Service request coordinator; *Proposed:* the last clause, entry open question 4).
5. The recorded request is available to be recorded as service usage, and neither the request nor its record is a basis for charging a team ("A request is recorded as service usage and never as a basis for charging"; "Intake is a service to the team and never an approval gate").
6. A request routed to a domain that does not provide the service is reviewed afterwards by the Service request coordinator and then routed to the domain that does ("A misrouted request is reviewed afterwards and reaches the domain that provides the service"; graph mode reason, candidate).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The service asked for is not in the catalog, so no request route is published for it | `bss.not-found.service-not-in-catalog` | The request is not routed as a listed service. Open: whether it is still recorded, and where it goes | Open: the candidate journey `bss:journey/unlisted-request-handling` covers it, with gaps of its own (entry, open question 7) |
| It cannot be told which domain provides the service asked for | `bss.undecided.providing-domain-not-determined` | The request stays recorded (guarantee 1); no rule says what happens next | Stops and raises the open question (entry, open question 7) |
| The request is to be handed to the providing domain as an agreed message | `bss.undecided.service-request-handover-message` | Open: no context-map row and no cross-domain contract carries a request from Service catalog & service levels to the providing domain, other than to Team & individual coaching | Stops and raises the open question (open question 1) |
| A request is asked about and none is recorded for that team and service | `bss.not-found.no-service-request-recorded` | Nothing is changed | The team asks for the service if it wants it |
| The record of requests is asked for as a basis for charging a team | `bss.declined.usage-not-a-basis-for-charging` | The record is not provided for that purpose; no team is charged (guarantee 5) | Nothing; teams are not charged for Business Support's services |
| The team withdraws or changes its request after intake | `bss.undecided.service-request-withdrawn-or-changed` | Open | Stops and raises the open question (entry, open question 7) |
| A request needs confidential handling (coaching) and something about it is to be recorded | `bss.undecided.confidential-request-record` | Open: what the intake record may hold is not decided; only process history may be shared, never content. Does not arise in this journey | Stops and raises the open question (gap in `bss:journey/service-request-fulfilment`, stage 3) |

Conditions of the service asked for are not tested here: `bss.not-ready.role-not-open` is raised in Candidate screening support (contracts for Screening criteria definition and Preliminary candidate screening), not at intake (*Proposed:* guarantee 4).

## Rules enforced

- `bss:catalog/policy/usage-is-not-a-basis-for-charging`: guarantee 5 and the decline.
- `bss:catalog/policy/screening-is-advisory`: precondition 1 (point 1, at a team's request) and guarantee 4 (point 3, not a gate).
- Context-map design principles 1 and 2 and the context-map design rule "never routine approval gates" (no catalog entry yet): guarantees 3 and 4.

## Related capabilities

Edges inside `bss:journey/candidate-screening-request` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Service request intake | precedes | Screening criteria definition (`bss:capability/screening-criteria-definition`) | Stage 1 before stage 2. Not reported as `requires`: that contract's precondition "The team has asked for screening" takes the request from the requesting team directly, and whether it holds only because intake recorded it is open question 1 |

Service catalog publication (`bss:capability/service-catalog-publication`) makes precondition 2 true but is not used by this journey, so no edge is reported.

## Links

- Capability entry: [`../capabilities/service-request-intake.md`](../capabilities/service-request-intake.md)
- Specification: [`../specifications/service-request-intake.feature`](../specifications/service-request-intake.feature)
- Rules: [`../policies/usage-is-not-a-basis-for-charging.md`](../policies/usage-is-not-a-basis-for-charging.md), [`../policies/screening-is-advisory.md`](../policies/screening-is-advisory.md)
- Decisions: Business Support domain map, Scope decisions, "Funding" and "People enablement". No "Decisions from review" row concerns intake.
- Cross-domain contracts it relies on: none. The row "service usage" is inside the Service Management domain, where subdomains share a model. The Product Teams row "service catalog, service levels" names no request and ends at Purchasing & outside services; no row reaches Candidate screening support. The neighbouring contract [`candidate-screening-support-to-membership-hiring-screened-candidates`](candidate-screening-support-to-membership-hiring-screened-candidates.md) lists the screening request as something Candidate screening support requires of the team directly.

## Open questions

1. Whether a screening request passes through intake or goes straight to Candidate screening support, and by which context-map row it travels (entry, open questions 1 and 2). No cross-domain contract was written; guarantee 2 has no agreed message behind it.
2. Whether preliminary screening is listed in the service catalog with a request route (entry, open question 3): precondition 2 cannot be checked until the catalog's content exists.
3. What the review of a misroute covers, how soon, and what the team is told (entry, open question 5). Guarantee 6 rests on the graph's candidate reason for the mode only.
4. Whether intake tests any condition of the service asked for (entry, open question 4). Guarantee 4's last clause is a proposed shape.
5. Unlisted requests, a providing domain that cannot be determined, a request withdrawn or changed, and closing a request with the team (entry, open question 7).
6. Whether the record of a request holds personal data (entry, Personal data). If it does, the Inputs and Outputs tables change and Data Management & Security must review it.
7. Which teams may ask (entry, open question 8), and whether any service level applies to intake (entry, open question 9).
