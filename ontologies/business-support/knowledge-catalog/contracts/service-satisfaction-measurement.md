---
id: bss:catalog/contract/service-satisfaction-measurement
status: accepted
steward: bss:role/service-demand-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/service-satisfaction-measurement
graph_nodes: [bss:capability/service-satisfaction-measurement]
sources:
  - bss:catalog/capability/service-satisfaction-measurement
  - bss:catalog/specification/service-satisfaction-measurement
  - bss:catalog/policy/usage-is-not-a-basis-for-charging
  - bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 6)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management other 17)
---

# Service satisfaction measurement: capability contract

Promises Business Support a satisfaction result for a service that rests on what the teams that used it said; and promises every team that being asked is never a condition of being served, never a basis for charging and never exposes the content of coaching. Feedback on the people-practice materials, and from screeners, is not in its scope (steward survey, People Enablement 6).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The recorded request to ask about | That a team requested and used a service, and which service (context map: "Requests are recorded as usage") | Service usage & demand reporting (Service usage recording); the requests come from Service catalog & service levels | no: usage is recorded per team and per service (Team Management other 17) | always |
| That the request has been handled | That the request is closed, so the team can be asked | Service request coordinator (`bss:role/service-request-coordinator`: "Satisfaction prompts at the close of each request"). For Coaching & Advice services, the providing domain's report that help has ended (Coaching & Advice 4); for the others, open | no | always; Open how it is known outside Coaching & Advice |
| The satisfaction answer | What the team says about how well its request was handled, free text included | The team that used the service (graph: Purchasing & outside services in a Product Team). Open: no context-map row carries it (open question 2) | yes: flagged, because a person gives it and free text may be about a person; held in Service usage & demand reporting (entry, Personal data) | when the team chooses to answer |
| Service usage and service level performance | What the result is reported alongside | Service usage & demand reporting (Team usage reporting); Service catalog & service levels (Service level performance reporting) | no | Open |
| The review afterwards | That the Service demand analyst has reviewed a reported result | Service demand analyst (`bss:role/service-demand-analyst`) | no | after the result is reported |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The satisfaction question | A question to a team on how well its request was handled | The team that used the service. Open: no context-map row carries it | no |
| The satisfaction result | For a service, what the teams that used it said, summarised from their answers and reported alongside usage and service level performance | Service demand analyst, for review afterwards; Service catalog & service levels (graph: "destination of the findings for the catalog and service levels"; same domain). Outside this contract: Shared services management in the Management Team (graph only) | no, as written here. Open: to be reviewed by Privacy & data protection (entry, Personal data) |

## Preconditions

1. The team's request for the service has been recorded as service usage (`bss:capability/service-usage-recording`; context map, "Requests are recorded as usage"; specification, first scenario).
2. The request has been handled (graph description, "how well their request was handled"; the Service request coordinator's contribution). When a request counts as handled is open outside Coaching & Advice.
3. At least one team has given a satisfaction answer for the service before a satisfaction result is reported for it (specification, second scenario).

## Guarantees

1. Only a team that used a service is asked, and it is asked about the request it made ("A team that used a service is asked how its request was handled").
2. The satisfaction result rests on the answers teams gave and is reported alongside service usage and service level performance ("The result is reported alongside usage and service level performance and reviewed afterwards").
3. A result is reported without waiting for an approval, and the Service demand analyst reviews it after it has been reported ("The result is reported alongside usage and service level performance and reviewed afterwards"; graph, mode).
4. Feedback on the people-practice materials, and feedback from screeners, is not collected or reported here; it sits in People-practice training & materials ("Feedback on the people-practice materials is not collected here"; People Enablement 6).
5. Being asked is never a condition of being served: a team that gives no answer is served as before ("A team that does not answer is still served"; context map, design principle 2).
6. The satisfaction result is never provided as a basis for charging a team ("The satisfaction result is never a basis for charging a team").
7. No question, answer record or result carries the content of any coaching (context map, design principle 3; gap in `bss:journey/service-satisfaction-feedback`, stage 1). No scenario: how coaching services are asked about is undecided.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A team is to be asked about a service and no request of its own for that service has been recorded | `bss.not-ready.no-recorded-request-to-ask-about` | The team is not asked (guarantee 1) | Have the request recorded as usage (Service usage recording), or do not ask |
| *Proposed.* A team is to be asked and it cannot be told whether its request has been handled | `bss.undecided.request-closure-not-defined` | Open outside Coaching & Advice: no capability closes a request with the requesting team | Stops and raises the open question (entry, open question 5) |
| *Proposed.* A satisfaction result is asked for and no team has answered for the service | `bss.not-ready.no-satisfaction-answers` | No result is made from nothing (guarantee 2). Open: what the reader is told then | Wait for answers |
| The satisfaction result is asked for as a basis for charging a team | `bss.declined.usage-not-a-basis-for-charging` | The result is not provided for that purpose; no team is charged (guarantee 6) | Nothing; teams are not charged for Business Support's services |
| *Proposed.* A team is to be asked about a coaching or conflict coaching service | `bss.undecided.satisfaction-about-coaching-services` | Nothing of the content of coaching is asked for, recorded or reported (guarantee 7) | Stops and raises the open question (entry, open question 6) |
| *Proposed.* A reported result looks poor and a follow-up is expected | `bss.undecided.poor-satisfaction-result-follow-up` | The result stands as reported; nothing is promised about a follow-up | Stops and raises the open question (entry, open question 7). A team's complaint has its own journey |
| *Proposed.* The satisfaction question or answer is to cross to a team as an agreed message | `bss.undecided.satisfaction-handover-message` | Open: no context-map row and no cross-domain contract carries it | Stops and raises the open question (open question 2) |

Feedback on the people-practice materials or from screeners is not an error here: it is taken to People-practice training & materials (guarantee 4).

## Rules enforced

- `bss:catalog/policy/usage-is-not-a-basis-for-charging`: guarantee 6 and the decline.
- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantee 7.
- Enable, don't gate (context map, design principle 2; no catalog entry yet): guarantee 5.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Service satisfaction measurement | requires | Service usage recording (`bss:capability/service-usage-recording`) | Precondition 1 (graph edge, `bss:journey/hiring-practice-training`) |
| Service satisfaction measurement | precedes | Marketing method library (`bss:capability/marketing-method-library`) | Satisfaction evidence is gathered at stage 1 before the review at stage 2 (graph edge; journey-map.md, Periodic review of the method library and training offer) |
| Service satisfaction measurement | precedes | Team process improvement (`bss:capability/team-process-improvement`) | Stage 2 before stage 4; one source of figures (graph edge; `mgmt:journey/service-performance-review`) |
| Service satisfaction measurement | precedes | Service performance review (`mgmt:capability/service-performance-review`) | Stage 2 then stage 3; whether the review needs a satisfaction result is open (graph edge; Management journey-map.md, Reviewing shared-service performance) |

The `parallel_with` Recruiting partner performance review and `precedes` Role and pay framework alignment, which had no basis once People Enablement 6 removed the stage use, are no longer in the graph.

## Links

- Capability entry: [`../capabilities/service-satisfaction-measurement.md`](../capabilities/service-satisfaction-measurement.md)
- Specification: [`../specifications/service-satisfaction-measurement.feature`](../specifications/service-satisfaction-measurement.feature)
- Rules: [`../policies/usage-is-not-a-basis-for-charging.md`](../policies/usage-is-not-a-basis-for-charging.md), [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md)
- Decisions: Business Support domain map, Scope decisions, "Funding"; Decisions from review, "What is shared on escalation?"; steward survey, People Enablement 6 (`ontologies/business-support/domain-models/decisions-steward-survey.md`).
- Cross-domain contracts it relies on: none. The rows "service usage" and "demand for capacity planning" are inside the Service Management domain, where subdomains share a model; no row carries a question, an answer or a result to a team or to the Management Team.

## Open questions

1. No context-map row carries the satisfaction result to the Management Team's Shared services management, which the graph names. No cross-domain contract was written.
2. No context-map row carries the satisfaction question to a team or the answer back; the row "usage reports | Out to the team" names neither and runs one way. Whether the result is part of the usage reports is not stated.
3. When a request counts as handled outside Coaching & Advice (entry, open question 5): precondition 2 cannot be checked for those services until it is defined.
4. What the review afterwards covers, what counts as a poor result and what the follow-up is (entry, open questions 7 and 8). No operation records a follow-up.
5. Whether a satisfaction answer holds personal data, how long it is kept, and what law limits its collection (entry, open question 9). If the flag is confirmed, Data Management & Security must review the Inputs table.
6. How often and what teams are asked (entry, open question 10).
7. The code `bss.declined.usage-not-a-basis-for-charging` is reused; its recorded meaning names service usage and the demand view, not a satisfaction result. The policy's scope is the whole subdomain.
