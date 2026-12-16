---
id: pt:catalog/contract/marketing-goal-setting
status: accepted
steward: pt:role/product-marketer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/marketing-goal-setting
graph_nodes: [pt:capability/marketing-goal-setting]
sources:
  - pt:catalog/capability/marketing-goal-setting
  - pt:catalog/specification/marketing-goal-setting
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 7)
---

# Marketing goal setting: capability contract

Promises the team, and the roles that measure marketing against its goals, that marketing goals and their measures stand only when the team has agreed them by consensus, that they are the team's own and not Business Support's, and that nothing AI supplied becomes a goal unchosen and unagreed. It sits in **Marketing** (Product Team, Go-to-Market). Written for `bss:journey/method-application-help`, stage 3, and to hold for `pt:journey/commercial-goal-setting` (stage 3) and `pt:journey/profit-funded-marketing-and-r-d` (stage 1). The grouping of inputs and outputs, and the term "draft of the marketing goals", are *Proposed*. It states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* Baselines (commercial) | Commercial results reported before goals are agreed | Business analytics (`pt:capability/commercial-results-reporting`, `pt:capability/channel-performance-analysis`; same domain) | no | Open: when available; whether they are a condition is not recorded (open question 4) |
| The method for choosing goals and measures | A method, and help in applying it | Marketing methods & training and Business analytics methods & training, Business Support Team (`bss:capability/goal-and-measure-setting-methods`; context-map rows "marketing methods, training" and "analytics methods, training") | no | when the team uses it; not a condition (Business Support context map, design principles 1 and 2) |
| *Proposed.* Data and candidate measures | Data and candidate measures supplied by AI | Open: AI working for the Product marketer (graph, mode reason) | no | when used |
| *Proposed.* The marketing fund committed | The marketing portion of the profit share the team committed | Profit participation allocation (context-map row "marketing fund"; `pt:journey/profit-funded-marketing-and-r-d`, stage 1) | no | Open: in that journey only; how it bears on the goals is not recorded (open question 5) |
| The team's consensus decision on the draft | That the team agreed the draft, or did not | Consensus decisions & escalation (`pt:capability/consensus-decision-making`; graph edge) | no | before the goals stand |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The draft of the marketing goals | Goals and measures per segment and channel, marked as a draft | The team, through Consensus decisions & escalation | no |
| The team's marketing goals and agreed measures | The goals and measures the team agreed | Marketing; Business analytics (`pt:capability/marketing-effectiveness-analysis`, `pt:capability/channel-performance-analysis`, `pt:capability/commercial-results-reporting`; same domain) | no |

Nothing leaves the Product Team from this capability.

## Preconditions

1. Before a draft is put to the team: a draft of the marketing goals, with their measures per segment and channel, has been recorded (scenario "Marketing goals are drafted for the team to agree").
2. Before the goals stand as the team's: the team has reached consensus on the draft (scenario "The marketing goals become the team's only by consensus"; made true by `pt:capability/consensus-decision-making`; `pt:catalog/invariant/consensus-not-voting`).

## Guarantees

1. A recorded draft states the goals and the measures they are judged by, per segment and channel, and is marked as a draft the team has not agreed ("Marketing goals are drafted for the team to agree"; graph description).
2. Goals and measures stand as the team's marketing goals and agreed measures only once the team has reached consensus on them; then the team's roles can read them ("The marketing goals become the team's only by consensus").
3. Without consensus the draft stays a draft; no vote or tie-breaker makes it the team's goals ("Without consensus there are no agreed marketing goals"; `pt:catalog/invariant/consensus-not-voting`).
4. The goals are the team's own: Business Support supplies the method and help in applying it and chooses no goal or measure ("The team sets its own goals with Business Support's method"; `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`).
5. *Proposed.* Data and candidate measures supplied by AI enter the draft only as the Product marketer chooses them, and none is a goal until the team has agreed it ("Candidate measures from AI are not goals"; graph, mode reason, candidate).
6. *Proposed:* Agreed goals are held in the Team decision record; they are reopened only by the team's consensus; where they rested on wrong information, that is corrected on record and members are told, and the goals stay as they are until the team agrees otherwise (steward survey, Management 7; no scenario).

It promises nothing about the period the goals cover, what the measures are, whether they use common metric definitions, or how goals bear on the marketing fund (open questions 1, 2, 4 and 5).

## Error behaviour

Codes marked *new* are proposed in the notes for the team's `contracts/errors.md`; the others exist.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The draft is to be put to the team and none has been recorded | `pt.not-ready.marketing-goals-not-drafted` (*new*) | Nothing is put to the team | Draft the goals and their measures (precondition 1) |
| The goals are to be relied on as the team's and the team has not agreed them | `pt.not-ready.marketing-goals-not-agreed` (*new*) | Nothing is given as the team's marketing goals (guarantee 2) | Take the draft to the team's consensus decision |
| The team did not reach consensus on the draft | `pt.declined.consensus-not-reached` | The draft stays a draft (guarantee 3) | Keep working on it, ask Business Support for coaching and advice, or escalate as the consensus contract sets out |
| A vote or tie-breaker is proposed to settle the goals | `pt.declined.vote-or-tie-breaker` | Nothing is agreed (guarantee 3) | Return to seeking consensus |
| Business Support is asked to choose the team's goals or measures | `bss.declined.goals-and-targets-stay-with-team` | The team still holds the method; no goal is set by Business Support (guarantee 4) | Choose its own goals with the method; may ask for help applying it |
| *Proposed.* Marketing goals are looked for and none are recorded | `pt.not-found.marketing-goals-not-found` (*new*) | Nothing is returned | Draft the goals |
| *Proposed.* The period the goals cover must be known and no rule sets it | `pt.undecided.commercial-goal-period-undefined` (*new*) | Open | Stop and raise the open question (open question 1) |
| *Proposed.* It must be known what the measures, segments or channels are, or whether a measure must use common metric definitions | `pt.undecided.goal-measure-definitions-undefined` (*new*) | No measure is given as required on an assumed definition | Stop and raise the open question (open question 2) |
| Agreed goals are to be changed without the team's consensus to reopen them | `pt.not-ready.no-consensus-decision-to-record` | The agreed goals stay as they are (guarantee 6) | Take the change to the team's consensus (Consensus decision-making) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: precondition 2, guarantees 2 and 3, and the consensus and vote rows.
- `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`: guarantee 4 and the Business Support row.
- Guarantee 5 rests on the graph's mode and mode reason (candidate), not on a catalog rule.

## Related capabilities

Edges within `bss:journey/method-application-help` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/goal-and-measure-setting-methods` | precedes | `pt:capability/marketing-goal-setting` | Stage 2 (advice on applying the method) before stage 3 (application by the team). Not `requires`: the team needs no method to set goals (Business Support context map, design principles 1 and 2) |
| `bss:capability/marketing-method-library` | precedes | `pt:capability/marketing-goal-setting` | Stage 2 before stage 3; mere order |
| `pt:capability/marketing-goal-setting` | parallel_with | `pt:capability/sales-target-setting` | Same stage (3); no source orders them (in `pt:journey/commercial-goal-setting` they are stages 2 and 3, also with no dependency) |
| `pt:capability/marketing-goal-setting` | parallel_with | `pt:capability/market-and-competitor-analysis` | Same stage (3); no source makes either use the other's output |

Not reported: edges to the stage 4 referrals (legal and privacy questions arise only when a question arises; no source orders them); `pt:capability/consensus-decision-making` and `pt:capability/commercial-results-reporting`, which make precondition 2 true and supply baselines but are not capabilities of this journey.

## Links

- Capability entry: [`../capabilities/marketing-goal-setting.md`](../capabilities/marketing-goal-setting.md)
- Specification: [`../specifications/marketing-goal-setting.feature`](../specifications/marketing-goal-setting.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md); [`marketing-and-analytics-methods-and-training-only`](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md)
- Decisions: Product Team steward survey, Management 7. Product Team domain map, Go-to-Market and the authority table.
- Cross-domain contracts it relies on: none written. The rows "Marketing | marketing methods, training" and "Business analytics | analytics methods, training" are owned on Business Support's side. The draft reaches Consensus decisions & escalation (Management domain) with no context-map row (reported in the notes).

## Open questions

1. The period goals are set for, and how often.
2. What the measures are, which segments and channels, and whether measures must use common metric definitions. Needs agreement from `bss-marketing-analytics-enablement`.
3. Settled (steward survey, Management 7): agreed goals are reopened only by the team's consensus (guarantee 6).
4. Whether baselines are a condition of drafting.
5. How the goals bear on the marketing fund committed from the profit share. Needs agreement from `pt-finance`.
6. No context-map row carries a Go-to-Market matter to Consensus decisions & escalation; the consensus contract accepts matters from any of the team's domains.
