---
id: pt:catalog/contract/support-demand-planning
status: accepted
steward: pt:role/support-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/support-demand-planning
graph_nodes: [pt:capability/support-demand-planning]
sources:
  - pt:catalog/capability/support-demand-planning
  - pt:catalog/specification/support-demand-planning
  - pt:catalog/contract/support-request-handling
  - pt:catalog/contract/support-performance-measurement
  - pt:catalog/contract/commitment-and-capacity-matching
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
---

# Support demand planning: capability contract

Promises the Support specialist and the team that the volume of support requests is forecast, that actual volume is compared with the forecast for periods that have passed, and that the support effort needed is made known, without a person approving each forecast and with the effort estimate reviewed afterwards; and that none of it is a member's commitment or the team's decision. Written for `pt:journey/support-service-review`, stage 2. It states no law. The names "support demand forecast", "forecast comparison" and "support effort needed", and the grouping of inputs and outputs, are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Customer support requests | How many support requests were raised, and when | Customer support (`pt:catalog/contract/support-request-handling`, guarantee 1) | no, as counts; the requests themselves may name a customer contact and stay in Customer support | always |
| Support performance results | The team's measures of how requests were handled for a period | Customer support (`pt:catalog/contract/support-performance-measurement`, guarantee 1); same subdomain | no | *Proposed:* when the effort needed is worked out from them; Open (open question 2) |
| *Proposed.* The forecast periods | Which periods a forecast covers | Open: none is recorded (open question 1) | no | Open |
| *Proposed.* Usage and customer analysis | Analysis of usage and customers for the forecast | Business analytics (graph relation). Open: no context-map row (open question 4) | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Support demand forecast | Forecast volume of support requests for a period | Support specialist; held in Customer support | no |
| Forecast comparison | Actual volume set against the forecast for a period that has passed | Support specialist; held in Customer support | no |
| Support effort needed | The support effort the forecast points to | Support specialist, for the design of the support service (stage 3) and the matching of support effort to commitments (stage 4). *Proposed:* To Project management: Open, no context-map row (open question 3) | no |

## Preconditions

1. Customer support requests are held in Customer support (Support request handling, guarantee 1; scenario "Support demand is forecast and the effort needed is made known").
2. To compare: a support demand forecast was recorded for a period that has passed, and the customer support requests for that period are held in Customer support (scenarios "Actual volume is compared with the forecast" and "No comparison is made for a period with no support requests held").

## Guarantees

1. A support demand forecast is recorded *Proposed:* without a person approving it, and the support effort needed is available to the Support specialist ("Support demand is forecast and the effort needed is made known"; graph description and mode reason).
2. *Proposed.* The effort estimate is reviewed for the team after it is recorded (same scenario; graph mode reason "the team reviews the resulting effort estimate"). Which role reviews is Open (open question 5).
3. For a period that has passed, actual volume is compared with the forecast and the comparison recorded; no comparison is recorded for a period with no support requests held ("Actual volume is compared with the forecast"; "No comparison is made for a period with no support requests held").
4. The support effort needed is never given as a member's commitment or as the team's decision on support ("The effort needed is evidence, not a commitment or a decision"; `pt:catalog/contract/commitment-and-capacity-matching`, guarantee 1; `pt:catalog/invariant/consensus-not-voting`).
5. The forecasting stays with the team in Customer support; Business Support's published analytics methods may be used without approval ("The team forecasts its own support demand"; `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`).

It promises nothing about the forecast periods, how volume becomes effort, how the effort needed reaches Project management, analysis from Business analytics, or promised service levels (open questions 1 to 4 and 6).

## Error behaviour

`pt.not-ready.support-request-volume-not-available`, `pt.not-found.support-demand-forecast-not-found`, `pt.declined.support-effort-is-not-a-commitment`, `pt.undecided.support-forecast-periods-undefined`, `pt.undecided.support-effort-basis-undefined`, `pt.undecided.support-effort-to-project-management-handover-not-agreed` and `pt.undecided.support-effort-review-not-defined` are new with this contract and are proposed in the notes. The other codes exist.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed:* Demand is to be forecast, or a period compared, and no customer support requests are held for it | `pt.not-ready.support-request-volume-not-available` | Nothing is forecast or compared for it (preconditions 1 and 2) | Checks the period, or waits until requests are held |
| *Proposed.* A forecast, a comparison or the effort needed is looked for and none is recorded for the period | `pt.not-found.support-demand-forecast-not-found` | Nothing is returned | Checks which period is meant, or has demand planned |
| The effort needed is asked for as a member's commitment | `pt.declined.support-effort-is-not-a-commitment` | Nothing is matched to a member (guarantee 4) | Takes it to Commitment and capacity matching |
| The effort needed or the forecast is asked for as the team's decision on support | `pt.declined.support-measures-are-not-a-decision` | Nothing is decided (guarantee 4) | Takes the change to the team's consensus decision |
| *Proposed.* A forecast is asked for a period and no rule says which periods a forecast covers | `pt.undecided.support-forecast-periods-undefined` | Nothing is forecast on an assumed period | Stops and raises the open question (open question 1) |
| *Proposed.* The effort needed is to be worked out and no basis turns volume into effort | `pt.undecided.support-effort-basis-undefined` | No effort is stated on an assumed basis | Stops and raises the open question (open question 2) |
| *Proposed.* The support effort needed is to pass from Customer support to Project management | `pt.undecided.support-effort-to-project-management-handover-not-agreed` | Nothing crosses on an unrecorded link; the effort stays available to the Support specialist | Stops and raises the open question (open question 3) |
| *Proposed.* Usage or customer analysis is to come from Business analytics to Customer support | `pt.undecided.analysis-findings-handover-not-agreed` | Nothing is taken in on an unrecorded link | Stops and raises the open question (open question 4) |
| *Proposed.* The effort estimate is to be reviewed, and which role reviews it or what follows a review that does not accept it is not recorded | `pt.undecided.support-effort-review-not-defined` | The estimate stands as recorded and is not withdrawn on an assumed rule | Stops and raises the open question (open question 5) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: guarantee 4 and its declined errors.
- `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`: guarantee 5.
- Guarantees 1 to 3 rest on the graph's description, candidate mode and mode reason; no catalog rule states them.

## Related capabilities

Edges within `pt:journey/support-service-review` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Support performance measurement (`pt:capability/support-performance-measurement`) | precedes | Support demand planning | Stage 1 before stage 2 (journey map). Order only: the effort needed may be worked out from the results, but no source says so (open question 2) |
| Analytics data preparation (`pt:capability/analytics-data-preparation`) | precedes | Support demand planning | Stage 1 before stage 2. Order only: the graph names Business analytics as source of analysis for the forecast, and no context-map row carries it (open question 4) |
| Support demand planning | precedes | Support service design (`pt:capability/support-service-design`) | Stage 2 before stage 3; the journey reviews the service "from measured performance and forecast demand". Order only: no source makes the forecast a precondition of a design |
| Support demand planning | precedes | Commitment and capacity matching (`pt:capability/commitment-and-capacity-matching`) | Stage 2 before stage 4; the graph relates this capability to Project management for "matching of the support effort needed to members' commitments". Order only: no context-map row carries the effort needed (open question 3) |

## Links

- Capability entry: [`../capabilities/support-demand-planning.md`](../capabilities/support-demand-planning.md)
- Specification: [`../specifications/support-demand-planning.feature`](../specifications/support-demand-planning.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md), [`marketing-and-analytics-methods-and-training-only`](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md)
- Decisions: none recorded for this capability.
- Cross-domain contracts it relies on: none. No context-map row carries the support effort needed to Project management or analysis from Business analytics.

## Open questions

1. Which periods a forecast covers, how far ahead, and how often it is made and compared.
2. How the forecast volume becomes the support effort needed, and whether Support performance measurement's results are used.
3. No context-map row carries the support effort needed from Customer support to Project management, although the graph and the journey ("leads to Management: project management (support effort)") send it there.
4. No context-map row carries usage and customer analysis from Business analytics to Customer support.
5. Which role reviews the effort estimate for the team after it is recorded, and what follows when the review does not accept it.
6. Whether the effort needed must allow for service levels promised to customers in the contract register (Sales & customer contracts); no row reaches Customer support.
7. How long forecasts and comparisons are kept.
