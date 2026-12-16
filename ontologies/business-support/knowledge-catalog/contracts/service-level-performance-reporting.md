---
id: bss:catalog/contract/service-level-performance-reporting
status: accepted
steward: bss:role/service-demand-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/service-level-performance-reporting
graph_nodes: [bss:capability/service-level-performance-reporting]
sources:
  - bss:catalog/capability/service-level-performance-reporting
  - bss:catalog/specification/service-level-performance-reporting
  - bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 4)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-06)
  - pt:catalog/invariant/consensus-not-voting
---

# Service level performance reporting: capability contract

Promises the Business Support Team a service level performance report for a service, measured against the service level published for it and nothing else, to hand when a capacity shortfall is looked for; and promises every team that a report carries no coaching content and decides no remedy. Limited to the journey *Responding to a capacity shortfall* (`bss:journey/capacity-shortfall-response`, stage 1). The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The published service level | What a team can expect of the service; the baseline of the measurement | Service catalog & service levels (Service catalog owner, `bss:role/service-catalog-owner`: "Published service levels as the measurement baseline"; Service level definition, `bss:catalog/contract/service-level-definition`) | no | always. Open: no service level has a value |
| *Proposed.* Request and response records | That a request for the service was made and answered, and when (graph: "computed from request timestamps") | Service catalog & service levels (Service request coordinator, `bss:role/service-request-coordinator`: "Request and response records for the measurement") | no. Open: whether a record names the person who asked or answered (entry, Personal data) | always. Open: no capability records when a request was answered (open question 3) |
| *Proposed.* The period measured | The period a report covers | Open: not defined (open question 2) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The service level performance report | For a service, how it performed against its published service level | Service demand analyst (`bss:role/service-demand-analyst`), for stage 1 of the shortfall journey (decisions-steward-survey.md, Service Management 4: the report "feeds stage 1 of the shortfall journey"); Service catalog & service levels, where the capability sits beside Service level definition (same decision; graph: the analyst's "Service level performance and demand evidence for the review of service levels"). Open: Shared services management in the Management Team (graph only) and Team Management, where no context-map row reaches (open question 1) | no |

## Preconditions

1. A service level has been published for the service (`bss:capability/service-level-definition`; specification, first and second scenarios).
2. *Proposed.* Requests for the service and the responses to them have been recorded (`bss:capability/service-request-intake` and `bss:capability/service-usage-recording` for the requests; specification, first scenario). Open: where a response is recorded.
3. A report has been issued before it is read (specification, third scenario).

## Guarantees

1. A report shows how the service performed against its published service level *Proposed:* and rests on the recorded requests and responses only ("A service's performance is reported against its published service level").
2. Nothing is reported as performance for a service with no published service level, and no service level is assumed in its place ("Nothing is reported as performance for a service with no published service level").
3. An issued report is to hand for the Service demand analyst beside the demand view when the Business Support Team looks for a capacity shortfall ("The report is to hand when Business Support looks for a capacity shortfall"; journey stage 1).
4. A report never decides how a shortfall is closed; that remains the team's decision by consensus (same scenario; journey stage 3).
5. A report carries no content of any coaching ("Coaching content does not appear in a service level performance report"; context map, design principle 3).
6. *Proposed.* A report never sets or changes a service level; the levels are defined in Service catalog & service levels (graph, "definition of the service levels measured"). No scenario.

## Error behaviour

`bss.not-ready.service-usage-not-recorded`, `bss.undecided.request-closure-not-defined` and `bss.undecided.capacity-shortfall-measure` exist in [`errors.md`](errors.md); the others are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A report is to be issued or is asked for and no service level has been published for the service | `bss.not-ready.service-level-not-published` | No performance is reported and no level is assumed (guarantee 2) | Has a service level published for the service (Service level definition), then asks again |
| *Proposed.* No request for the service has been recorded to measure | `bss.not-ready.service-usage-not-recorded` | No report is issued from nothing | Has the requests recorded (Service usage recording), then asks again |
| *Proposed.* It cannot be told whether or when a recorded request was answered | `bss.undecided.request-closure-not-defined` | Nothing is reported for that request; no answer time is assumed | Stops and raises the open question (open question 3) |
| A report is asked for and none has been issued for the service | `bss.not-found.service-level-performance-report-not-issued` | Nothing is returned in its place | Asks again once the report has been issued |
| *Proposed.* A report is to be issued and no rule says what the service level promises, how performance against it is measured or over what period | `bss.undecided.service-level-performance-measure` | Nothing is measured on an assumption | Stops and raises the open question (open question 2) |
| *Proposed.* A report is to say that a service level is slipping, or that there is a shortfall | `bss.undecided.capacity-shortfall-measure` | The report states performance only (guarantee 1); it names no shortfall | Stops and raises the open question (entry, open question 5) |
| *Proposed.* A report is asked for by a role outside the Service Management domain, or is to be handed to another domain or team as an agreed message | `bss.undecided.service-level-performance-report-readers` | Open: no context-map row and no cross-domain contract carries it. The report stays to hand for the Service demand analyst (guarantee 3) | Stops and raises the open question (open question 1) |
| *Proposed.* The performance of a coaching or conflict coaching service is to be shown | `bss.undecided.confidential-service-in-performance-report` | No coaching content is shown (guarantee 5); how the service's performance itself is shown is open | Stops and raises the open question (entry, open question 10) |

## Rules enforced

- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantee 5.
- `pt:catalog/invariant/consensus-not-voting` (worded for a Product Team; for Business Support the domain map's "Making the team's own collective decisions by consensus"): guarantee 4.
- Guarantees 1 and 6 rest on the graph's description (a candidate, `basis: proposal`), not on a catalog rule.
- No rule on what a service level is or on its values exists; none is enforced.

## Related capabilities

Edges inside `bss:journey/capacity-shortfall-response` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Service level performance reporting | parallel_with | Demand and capacity planning (`bss:capability/demand-and-capacity-planning`) | Both are used in stage 1 and read side by side; neither contract takes the other's result as a precondition (journey stage 1; that contract's preconditions) |
| Service level performance reporting | precedes | Service catalog publication (`bss:capability/service-catalog-publication`) | Stage 1 comes before stage 2 in the journey map; no precondition there rests on a report, and stage 2 carries a gap (no capability covers telling teams of a shortfall) |

No edge to Team capacity planning or Consensus decision-making (stage 3): their contracts do not name a service level performance report. Service level definition (`bss:capability/service-level-definition`) makes precondition 1 true but is not used by this journey, so no edge is reported.

## Links

- Capability entry: [`../capabilities/service-level-performance-reporting.md`](../capabilities/service-level-performance-reporting.md)
- Specification: [`../specifications/service-level-performance-reporting.feature`](../specifications/service-level-performance-reporting.feature)
- Rules: [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md)
- Decisions: Business Support domain map, Decisions from review, "How does Business Support run itself?" and "What is shared on escalation?". No decision names this capability.
- Decisions: decisions-steward-survey.md, Service Management 4 (the capability is wanted and sits in Service catalog & service levels, beside defining the service levels).
- Cross-domain contracts it relies on: none. The service level comes from the same subdomain and the usage records from the other subdomain of the same domain, where the model is shared; no row carries a report out of the domain.

## Open questions

1. No context-map row carries a service level performance report to Team Management, to the Management Team's Shared services management (the row "service agreements" starts in Service catalog & service levels) or to the teams a service is for. No cross-domain contract was written.
2. What a service level promises, how performance against it is measured, the period a report covers and how often it is issued (entry, open questions 2 to 4).
3. Where and when a response to a request is recorded: no capability closes a request (entry, open question 6).
4. When a service level counts as slipping (entry, open question 5). No guarantee names a shortfall.
5. The AI summary of misses and its review afterwards (entry, open question 9). No guarantee is written for it.
6. Whether a request or response record holds personal data (entry, Personal data). If it does, the Inputs table changes and Data Management & Security must review it.
7. The capability is a proposal (`basis: proposal`) that the steward survey has confirmed is wanted (Service Management 4); guarantees 1 and 6 still rest on its description alone.
