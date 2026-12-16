---
id: pt:catalog/contract/sales-target-setting
status: accepted
steward: pt:role/account-executive
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/sales-target-setting
graph_nodes: [pt:capability/sales-target-setting]
sources:
  - pt:catalog/capability/sales-target-setting
  - pt:catalog/specification/sales-target-setting
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - pt:catalog/contract/revenue-expectation-forecasting
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement other 18)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 7)
---

# Sales target setting: capability contract

Promises the team, and the roles that forecast and measure against its targets, that sales targets and their measures stand only when the team has agreed them by consensus, that they are the team's own and not Business Support's, and that no scenario AI models becomes a target unchosen and unagreed. It sits in **Sales & customer contracts** (Product Team, Go-to-Market). Written for `bss:journey/method-application-help`, stage 3, and to hold for `pt:journey/commercial-goal-setting` (stage 2). The grouping of inputs and outputs, and the term "draft of the sales targets", are *Proposed*. It states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Baselines (commercial) | Commercial results reported before targets are agreed | Business analytics (`pt:capability/commercial-results-reporting`, `pt:capability/channel-performance-analysis`; same domain) | no | *Proposed:* Open: when available; whether they are a condition is not recorded |
| The method for choosing goals, measures and targets, and common metric definitions | A method, help in applying it, and metric definitions | Business analytics methods & training, Business Support Team (`bss:capability/goal-and-measure-setting-methods`; graph edge "source of common metric definitions"; context-map row "analytics methods, training", which lands in Business analytics) | no | when the team uses it; *Proposed:* whether metric definitions must be used is open (open question 2) |
| *Proposed.* Modelled scenarios and proposed measures | Scenarios and measures modelled by AI | Open: AI working for the Account executive (graph, mode reason) | no | when used |
| The team's consensus decision on the draft | That the team agreed the draft, or did not | Consensus decisions & escalation (`pt:capability/consensus-decision-making`; graph edge) | no | before the targets stand |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The draft of the sales targets | Targets and their measures, marked as a draft | The team, through Consensus decisions & escalation | *Proposed:* no, as *Proposed* (no named customer); Open (open question 6) |
| The team's sales targets | The targets and measures the team agreed | Pricing & subscriptions (`pt:capability/revenue-expectation-forecasting`) and Business analytics (`pt:capability/commercial-results-reporting`, `pt:capability/channel-performance-analysis`), same domain | *Proposed:* as above |

## Preconditions

1. Before a draft is put to the team: a draft of the sales targets, with their measures, has been recorded (scenario "Sales targets are drafted for the team to agree").
2. Before the targets stand as the team's or are used in the revenue expectation: the team has reached consensus on the draft (scenario "The sales targets become the team's only by consensus"; made true by `pt:capability/consensus-decision-making`; `pt:catalog/invariant/consensus-not-voting`).

## Guarantees

1. A recorded draft states the targets and the measures used to track them, and is marked as a draft the team has not agreed ("Sales targets are drafted for the team to agree"; graph description).
2. Targets and measures stand as the team's sales targets, and can be used in the revenue expectation, only once the team has reached consensus on them ("The sales targets become the team's only by consensus"; `pt:journey/commercial-goal-setting`, stages 4 and 5).
3. Without consensus the draft stays a draft; no vote or tie-breaker makes it the team's targets ("Without consensus there are no agreed sales targets").
4. The targets are the team's own: Business Support supplies the method and help in applying it and sets no target ("The team sets its own targets with Business Support's method"; `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`).
5. *Proposed.* Scenarios and measures modelled by AI enter the draft only as the Account executive chooses them, and none is a target until the team has agreed it ("Scenarios modelled by AI are not targets"; graph, mode reason, candidate).
6. Agreed sales targets stay inside Go-to-Market: they reach Team budget & P&L only as Revenue expectation forecasting's single revenue expectation, over the existing row from Pricing & subscriptions, and are never sent there directly ("Agreed targets reach the budget only through the revenue expectation"; steward survey, Business Support table, Marketing & Analytics Enablement other 18, answered by `pt-go-to-market`).
7. Agreed targets are held in the Team decision record and are reopened only by the team's consensus; where they rested on wrong information, that is corrected on record and members are told, and the targets stay as they are until the team agrees otherwise (steward survey, Management 7; no scenario).

It promises nothing about the period, the measures, or targets for a named customer (open questions 1, 2, 5 and 6).

## Error behaviour

Every code is defined in its team's `contracts/errors.md`; those marked *new* were added with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The draft is to be put to the team and none has been recorded | `pt.not-ready.sales-targets-not-drafted` (*new*) | Nothing is put to the team | Draft the targets and their measures (precondition 1) |
| The targets are to be relied on as the team's, or used in the revenue expectation, and the team has not agreed them | `pt.not-ready.sales-targets-not-agreed` (*new*) | Nothing is given as the team's sales targets (guarantee 2) | Take the draft to the team's consensus decision |
| The team did not reach consensus on the draft | `pt.declined.consensus-not-reached` | The draft stays a draft (guarantee 3) | Keep working on it, ask Business Support for coaching and advice, or escalate as the consensus contract sets out |
| A vote or tie-breaker is proposed to settle the targets | `pt.declined.vote-or-tie-breaker` | Nothing is agreed (guarantee 3) | Return to seeking consensus |
| Business Support is asked to set the team's targets | `bss.declined.goals-and-targets-stay-with-team` | No target is set by Business Support (guarantee 4) | Choose its own targets with the method; may ask for help applying it |
| *Proposed.* Sales targets are looked for and none are recorded | `pt.not-found.sales-targets-not-found` (*new*) | Nothing is returned | Draft the targets |
| *Proposed.* The period the targets cover must be known and no rule sets it | `pt.undecided.commercial-goal-period-undefined` (*new*) | Open | Stop and raise the open question (open question 1) |
| *Proposed.* It must be known what the measures are, or whether they must use common metric definitions | `pt.undecided.goal-measure-definitions-undefined` (*new*) | No measure is given as required on an assumed definition | Stop and raise the open question (open question 2) |
| Agreed targets are to be changed without the team's consensus to reopen them | `pt.not-ready.no-consensus-decision-to-record` | The agreed targets stay as they are (guarantee 7) | Take the change to the team's consensus (Consensus decision-making) |
| The agreed targets are to be sent to Team budget & P&L directly | `pt.not-permitted.sales-targets-sent-to-budget-directly` (new with the steward-survey decisions; replaces the undecided hand-over code) | Nothing is sent (guarantee 6) | Take the targets into Revenue expectation forecasting, whose revenue expectation goes to the budget |
| *Proposed.* A target is to be set for a named customer | `pt.undecided.sales-targets-by-named-customer` (*new*) | No target names a customer | Stop and raise the open question (open question 6) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: precondition 2, guarantees 2 and 3, and the consensus and vote rows.
- `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`: guarantee 4 and the Business Support row.
- Guarantee 5 rests on the graph's mode and mode reason (candidate), not on a catalog rule.

## Related capabilities

Edges within `bss:journey/method-application-help` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/goal-and-measure-setting-methods` | precedes | `pt:capability/sales-target-setting` | Stage 2 before stage 3. Not `requires`: the team needs no method to set targets (Business Support context map, design principles 1 and 2) |
| `pt:capability/marketing-goal-setting` | parallel_with | `pt:capability/sales-target-setting` | Same stage (3); no source orders them. Written in the graph edge's direction |
| `pt:capability/sales-target-setting` | parallel_with | `pt:capability/market-and-competitor-analysis` | Same stage (3); no source makes either use the other's output |

Not reported: edges to the stage 4 referrals (conditional on a question arising); `pt:capability/consensus-decision-making` and `pt:capability/revenue-expectation-forecasting` (not capabilities of this journey; in `pt:journey/commercial-goal-setting` this capability precedes both).

## Links

- Capability entry: [`../capabilities/sales-target-setting.md`](../capabilities/sales-target-setting.md)
- Specification: [`../specifications/sales-target-setting.feature`](../specifications/sales-target-setting.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md); [`marketing-and-analytics-methods-and-training-only`](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md)
- Decisions: Business Support `decisions-steward-survey.md` (Marketing & Analytics Enablement other 18); Product Team `decisions-steward-survey.md` (Management 7).
- Cross-domain contracts it relies on: none written. No context-map row carries the draft to Consensus decisions & escalation (reported in the notes); the targets do not go to Team budget & P&L (guarantee 6). The revenue expectation's own use of the targets is in [`revenue-expectation-forecasting.md`](revenue-expectation-forecasting.md).

## Open questions

1. The period targets are set for, and how often.
2. What the measures are and whether they must use common metric definitions. Needs agreement from `bss-marketing-analytics-enablement`.
3. Settled (steward survey, Management 7): agreed targets are reopened only by the team's consensus (guarantee 7).
4. Settled (Marketing & Analytics Enablement other 18): only through the revenue expectation; no new row. The graph's edge to Team budget & P&L ("use of the targets in the budget and forecast") is to be reworded.
5. Whether the revenue expectation must use the targets.
6. Whether targets may name a customer. Needs agreement from `bss-data-management-security`.
7. Settled: the Account executive drafts the targets (decided scenario "Sales targets are drafted for the team to agree").
