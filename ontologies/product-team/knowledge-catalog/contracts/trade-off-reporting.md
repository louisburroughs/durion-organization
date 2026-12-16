---
id: pt:catalog/contract/trade-off-reporting
status: accepted
steward: pt:role/work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/trade-off-reporting
graph_nodes: [pt:capability/trade-off-reporting]
sources:
  - pt:catalog/capability/trade-off-reporting
  - pt:catalog/specification/trade-off-reporting
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/consensus-decision-making
  - pt:catalog/contract/commitment-and-capacity-matching
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 9)
---

# Trade-off reporting: capability contract

Promises a Product Team's members that a trade-off report put to them for a decision has been checked as fair and complete and approved by the accountable role, and that the report itself decides nothing and changes no plan, roadmap or budget. It sits in **Project management** (Product Team, Management domain). It was written for stage 3 of `pt:journey/budget-revision`, which no longer uses it: in a budget revision, Budget tracking makes a shortfall known and a revised draft budget goes to the team's consensus (steward survey, Finance 9). The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The trade-off to set out | What competes in scope, time or capacity (for example an unplanned need and what it would displace) | Project management (Work coordinator) | no | always |
| Progress of the planned work | How far planned work has come | Project management (`pt:capability/progress-tracking`), shared model | no | when the trade-off touches work under way |
| The matches and the unmatched work | Which planned work is matched to which member's commitment, and which is not | Project management (`pt:capability/commitment-and-capacity-matching`), shared model | yes; the team's own record | when the trade-off touches capacity |
| *Proposed.* A member's capacity | Open: no source says what it is or where it is read from (open question 2) | Open | Open | Open |
| The budget effect of the options | What each option would mean for the team's operating budget | *Proposed:* Team finance steward (graph, contributing role). No context-map row links Project management with Team budget & P&L (open question 3) | no | when the trade-off has a budget effect |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* A drafted trade-off report | The options and their consequences, not yet approved | Work coordinator | depends on the trade-off |
| The trade-off report | The approved report: progress and trade-offs in scope, time and capacity, with the budget effect where supplied | Consensus decisions & escalation (context map, "progress & trade-offs"; Consensus facilitator, for the team's decision agenda) | depends on the trade-off; no content of a TMLU |

## Preconditions

1. A trade-off in scope, time or capacity is before the team (specification, Background).
2. *Proposed.* To approve: a report has been drafted, and the Work coordinator has checked that it is fair and complete ("An approved trade-off report is put to the team for its decision"; graph mode reason, a candidate).

## Guarantees

1. *Proposed.* A trade-off report is put to the team only once the Work coordinator has checked that it is fair and complete and approved it ("An approved trade-off report is put to the team for its decision").
2. *Proposed.* A draft that is not approved is not put to the team as the report, and an earlier approved report is unchanged ("A drafted report is not put to the team until it is approved").
3. The report decides nothing: no option in it stands as the team's decision without the team's consensus, and the report changes no planned work, roadmap, budget, TMLU or allocation ("A trade-off report decides nothing"; `pt:catalog/invariant/consensus-not-voting`).
4. The approved report goes to Consensus decisions & escalation, where the team decides (context map, "Progress and trade-offs inform collective decisions"; "An approved trade-off report is put to the team for its decision").
5. Where the Team finance steward has supplied it, the report states the budget effect of each option; it sets no budget ("A report on an unplanned need states the budget effect and sets no budget").
6. The report carries no content of a member's TMLU (`pt:catalog/policy/team-keeps-its-own-tmlu-records`, point 4). No scenario.

## Error behaviour

Codes marked (exists) are in the team's [`errors.md`](errors.md); the others are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A report is asked for and no trade-off has been stated | `pt.not-ready.trade-off-not-stated` | Nothing is drafted | State what competes (in a budget revision, the unplanned need and its cost), then start again |
| *Proposed.* The report is asked for, or is to go to the team, and only a draft exists that the Work coordinator has not approved | `pt.not-ready.trade-off-report-not-approved` | The draft is not given as the report (guarantee 2) | Take the draft to the Work coordinator |
| *Proposed.* The Work coordinator declined the draft as not fair or not complete | `pt.declined.trade-off-report-not-accepted` | The draft does not stand; an earlier approved report is unchanged | Change the draft and propose it again |
| A report, or a draft, is looked for and none exists for the trade-off | `pt.not-found.trade-off-report-not-found` | Nothing is returned | Have one drafted |
| The report is used to change planned work, the roadmap, the budget, a TMLU or an allocation, or is treated as the team's decision | `pt.not-permitted.trade-off-decided-by-team-only` | Nothing is changed (guarantee 3) | Take the trade-off to the team's consensus decision (Consensus decision-making) |
| *Proposed.* The budget effect is needed and has not been supplied, or it is asked how it reaches the report | `pt.undecided.trade-off-budget-effect-handover` | Open; the report states no budget effect | Stop and raise the open question (open question 3) |
| *Proposed.* A member's capacity is needed to set out the trade-off | `pt.undecided.member-capacity-not-defined` (exists) | Open | Stop and raise the open question (open question 2) |
| *Proposed.* It must be said what a report must contain, or whether it is fair and complete | `pt.undecided.trade-off-report-content` | Open; the Work coordinator's own check stands in for a rule | Stop and raise the open question (open question 1) |

A trade-off on which the team does not reach consensus is the Consensus decision-making contract's `pt.declined.consensus-not-reached`, not an error of this capability.

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: guarantee 3 and the error `pt.not-permitted.trade-off-decided-by-team-only`.
- `pt:catalog/policy/team-keeps-its-own-tmlu-records`: guarantee 6.
- Guarantees 1 and 2 rest on the graph's mode and mode reason, which are candidates.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/trade-off-reporting` | precedes | `pt:capability/consensus-decision-making` | Guarantee 4: the approved report is put to the team, which then decides (context map, "progress & trade-offs"). Not `requires`: the Consensus decision-making contract has no precondition on a report |

No edge to `pt:capability/operating-budget-planning` or `pt:capability/budget-tracking-and-variance`: this capability has left `pt:journey/budget-revision` (steward survey, Finance 9). No edge to `pt:capability/team-decision-record`: it records the team's decision, not the report.

## Links

- Capability entry: [`../capabilities/trade-off-reporting.md`](../capabilities/trade-off-reporting.md)
- Specification: [`../specifications/trade-off-reporting.feature`](../specifications/trade-off-reporting.feature)
- Rules: [`consensus-not-voting`](../invariants/consensus-not-voting.md); [`team-keeps-its-own-tmlu-records`](../policies/team-keeps-its-own-tmlu-records.md)
- Decisions: Product Team domain map, Management domain row "Project management" ("The team manages its own projects; there is no project manager role above it").
- Capability contracts it meets: [`consensus-decision-making.md`](consensus-decision-making.md); [`commitment-and-capacity-matching.md`](commitment-and-capacity-matching.md).
- Cross-domain contracts it relies on: none. The row "progress & trade-offs" runs inside the Management domain, where a model may be shared. No row runs to Team budget & P&L (open question 3).

## Open questions

1. What a trade-off report must contain, and what "fair and complete" is checked against.
2. What a member's capacity is and where it is read from.
3. How the budget effect reaches the report when the Team finance steward supplies it: no context-map row links Project management with Team budget & P&L (Finance domain). The capability no longer takes part in `pt:journey/budget-revision` (steward survey, Finance 9).
4. Who approves: the mode reason says "a member"; the Work coordinator is the candidate owner.
5. Settled (CONFIRMATIONS-3, K-01 to K-03; E-2): a trade-off the team cannot agree on goes to Business Support's facilitation, then to the Management Team, whose decision binds the team on this decision that belongs to it.
6. Whether progress reported back to the Management Team on mandatory cross-team changes (context map) uses this report.
7. Guarantee 6 has no scenario.
