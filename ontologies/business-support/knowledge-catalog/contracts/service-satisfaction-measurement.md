---
id: bss:catalog/contract/service-satisfaction-measurement
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/service-satisfaction-measurement
graph_nodes: [bss:capability/service-satisfaction-measurement]
sources:
  - bss:catalog/capability/service-satisfaction-measurement
  - bss:catalog/specification/service-satisfaction-measurement
  - bss:catalog/policy/usage-is-not-a-basis-for-charging
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
---

# Service satisfaction measurement: capability contract

Promises the review of the people-practice materials a satisfaction result that rests on what the teams that used the people-practice services said; and promises every team that being asked is never a condition of being served, never a basis for charging and never exposes the content of coaching. Limited to the journey *Keeping people-practice materials current* (`bss:journey/people-practice-materials-upkeep`, stage 1).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The recorded request to ask about | That a team requested and used a service, and which service (context map: "Requests are recorded as usage") | Service usage & demand reporting (Service usage recording); the requests come from Service catalog & service levels | no. Open: whether a usage record names the person who asked | always |
| That the request has been handled | That the request is closed, so the team can be asked | Service request coordinator (`bss:role/service-request-coordinator`: "Satisfaction prompts at the close of each request"). Open: no capability covers closing a request | no | always; Open how it is known |
| The satisfaction answer | What the team says about how well its request was handled, free text included | The team that used the service (graph: Purchasing & outside services in a Product Team). Open: no context-map row carries it (open question 2) | yes: flagged, because a person gives it and free text may be about a person; held in Service usage & demand reporting (entry, Personal data) | when the team chooses to answer |
| Service usage and service level performance | What the result is reported alongside | Service usage & demand reporting (Team usage reporting; Service level performance reporting; no catalog entry yet) | no | Open |
| Feedback from screeners | What Candidate screeners say about the materials and guides | Open: no capability covers it (entry, open question 1) | Open | Open |
| The review afterwards | That the Service demand analyst has reviewed a reported result | Service demand analyst (`bss:role/service-demand-analyst`) | no | after the result is reported |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The satisfaction question | A question to a team on how well its request was handled | The team that used the service. Open: no context-map row carries it | no |
| The satisfaction result | For a service, what the teams that used it said, summarised from their answers and reported alongside usage and service level performance | Service demand analyst, for review afterwards; Service catalog & service levels (graph: "destination of the findings for the catalog and service levels"; same domain); in this journey People-practice training & materials (People-practice trainer), on the journey map only (open question 1). Outside this journey: Shared services management in the Management Team (graph only) | no, as written here. Open: to be reviewed by Privacy & data protection (entry, Personal data) |

## Preconditions

1. The team's request for the service has been recorded as service usage (`bss:capability/service-usage-recording`; context map, "Requests are recorded as usage"; specification, first scenario).
2. The request has been handled (graph description, "how well their request was handled"; the Service request coordinator's contribution). When a request counts as handled is open.
3. At least one team has given a satisfaction answer for the service before a satisfaction result is reported for it (specification, second scenario).

## Guarantees

1. Only a team that used a service is asked, and it is asked about the request it made ("A team that used a service is asked how its request was handled").
2. The satisfaction result rests on the answers teams gave and is reported alongside service usage and service level performance ("The result is reported alongside usage and service level performance and reviewed afterwards").
3. A result is reported without waiting for an approval, and the Service demand analyst reviews it after it has been reported ("The result is reported alongside usage and service level performance and reviewed afterwards"; graph, mode).
4. The satisfaction result for the people-practice services is available to the review of the people-practice materials; it decides nothing about the materials, whose releases the People-practice trainer approves ("The satisfaction result informs the review of the people-practice materials").
5. Being asked is never a condition of being served: a team that gives no answer is served as before ("A team that does not answer is still served"; context map, design principle 2).
6. The satisfaction result is never provided as a basis for charging a team ("The satisfaction result is never a basis for charging a team").
7. No question, answer record or result carries the content of any coaching (context map, design principle 3; gap in `bss:journey/service-satisfaction-feedback`, stage 1). No scenario: how coaching services are asked about is undecided.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A team is to be asked about a service and no request of its own for that service has been recorded | `bss.not-ready.no-recorded-request-to-ask-about` | The team is not asked (guarantee 1) | Have the request recorded as usage (Service usage recording), or do not ask |
| A team is to be asked and it cannot be told whether its request has been handled | `bss.undecided.request-closure-not-defined` | Open: no capability closes a request with the requesting team | Stops and raises the open question (entry, open question 5) |
| A satisfaction result is asked for and no team has answered for the service | `bss.not-ready.no-satisfaction-answers` | No result is made from nothing (guarantee 2). Open: what the review is told then | Wait for answers, or go on with the review without a result |
| The satisfaction result is asked for as a basis for charging a team | `bss.declined.usage-not-a-basis-for-charging` | The result is not provided for that purpose; no team is charged (guarantee 6) | Nothing; teams are not charged for Business Support's services |
| A team is to be asked about a coaching or conflict coaching service | `bss.undecided.satisfaction-about-coaching-services` | Nothing of the content of coaching is asked for, recorded or reported (guarantee 7) | Stops and raises the open question (entry, open question 6) |
| A reported result looks poor and a follow-up is expected | `bss.undecided.poor-satisfaction-result-follow-up` | The result stands as reported; nothing is promised about a follow-up | Stops and raises the open question (entry, open question 7). A team's complaint has its own journey |
| Feedback from screeners is to be collected with the teams' answers | `bss.undecided.screener-feedback-collection` | The result rests on teams' answers only (guarantee 2) | Stops and raises the open question (entry, open question 1) |
| The satisfaction question, answer or result is to cross to a team or to another domain as an agreed message | `bss.undecided.satisfaction-handover-message` | Open: no context-map row and no cross-domain contract carries it | Stops and raises the open question (open questions 1 and 2) |

## Rules enforced

- `bss:catalog/policy/usage-is-not-a-basis-for-charging`: guarantee 6 and the decline.
- The confidentiality wall around coaching (context map, design principle 3; no catalog entry yet): guarantee 7.
- Enable, don't gate (context map, design principle 2; no catalog entry yet): guarantee 5.

## Related capabilities

Edges inside `bss:journey/people-practice-materials-upkeep` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Service satisfaction measurement | parallel_with | Recruiting partner performance review (`bss:capability/recruiting-partner-performance-review`) | Both are used in stage 1, "Collection of feedback from teams and screeners"; neither needs the other's result (journey map) |
| Service satisfaction measurement | precedes | Role and pay framework alignment (`bss:capability/role-and-pay-framework-alignment`) | Stage 1 comes before stage 2 in the journey map; no precondition of the alignment rests on a satisfaction result |

Service usage recording (`bss:capability/service-usage-recording`) makes precondition 1 true but is not used by this journey, so no edge is reported.

## Links

- Capability entry: [`../capabilities/service-satisfaction-measurement.md`](../capabilities/service-satisfaction-measurement.md)
- Specification: [`../specifications/service-satisfaction-measurement.feature`](../specifications/service-satisfaction-measurement.feature)
- Rules: [`../policies/usage-is-not-a-basis-for-charging.md`](../policies/usage-is-not-a-basis-for-charging.md)
- Decisions: Business Support domain map, Scope decisions, "Funding"; Decisions from review, "What is shared on escalation?"
- Cross-domain contracts it relies on: none. The rows "service usage" and "demand for capacity planning" are inside the Service Management domain, where subdomains share a model; no row carries a question, an answer or a result to a team, to People-practice training & materials or to the Management Team.

## Open questions

1. No context-map row carries the satisfaction result from Service usage & demand reporting to People-practice training & materials, nor (outside this journey) to the Management Team's Shared services management. No cross-domain contract was written.
2. No context-map row carries the satisfaction question to a team or the answer back; the row "usage reports | Out to the team" names neither and runs one way. Whether the result is part of the usage reports is not stated.
3. Feedback from screeners (entry, open question 1): guarantee 2 follows the graph description, which speaks of teams that used a service.
4. When a request counts as handled (entry, open question 5): precondition 2 cannot be checked until it is defined.
5. What the review afterwards covers, what counts as a poor result and what the follow-up is (entry, open questions 7 and 8). No operation records a follow-up.
6. Whether a satisfaction answer holds personal data, how long it is kept, and what law limits its collection (entry, open question 9). If the flag is confirmed, Data Management & Security must review the Inputs table.
7. How often and what teams are asked, and whether this journey asks afresh or draws on answers already given (entry, open question 10).
8. The code `bss.declined.usage-not-a-basis-for-charging` is reused; its recorded meaning names service usage and the demand view, not a satisfaction result. The policy's scope is the whole subdomain.
