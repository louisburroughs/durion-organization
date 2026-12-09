---
id: bss:catalog/contract/people-practice-materials-feedback
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/people-practice-materials-feedback
graph_nodes: [bss:capability/people-practice-materials-feedback]
sources: [bss:catalog/capability/people-practice-materials-feedback, bss:catalog/specification/people-practice-materials-feedback, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 6 and 7), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-030, bss-031, bss-038)]
---

# People-practice materials feedback: capability contract

Promises that feedback on the people-practice materials from teams and screeners is collected, and that the training gaps it shows are stated for the people-practice trainer. It sits in People-practice training & materials. It revises no material and buys no programme.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Team feedback on the materials | What a team found about the materials it used | Membership & hiring (Product Team); the row "people-practice training", two-way (People Enablement 6) | no | when a team gives feedback |
| Screener feedback on the materials and guides | What screeners found about the screening guides | Candidate screening support (`bss:role/candidate-screener`); same domain | no | when a screener gives feedback |
| Scheduled review point | That the review of the materials falls due | `bss:journey/people-practice-materials-upkeep`, trigger | no | for the scheduled review |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Feedback held on the materials | The collected and grouped feedback | `bss:role/people-practice-trainer`; the materials capabilities in the same subdomain | no |
| Stated training gap | What people-practice training is asked for and in-house material does not cover | External training programme sourcing (same subdomain); for stage 1 of `bss:journey/external-training-programme-adoption` | no |

## Preconditions

1. Feedback has been given on the materials, or the scheduled review has fallen due (scenarios "A team's feedback on the materials is collected" and "A screener's feedback on the screening guides is collected").
2. For a stated gap: feedback has been collected that shows something in-house material does not cover (scenario "A training gap is identified from the feedback").

## Guarantees

1. Feedback from teams and screeners is held for the people-practice trainer and names no member (scenarios "A team's feedback on the materials is collected", "A screener's feedback on the screening guides is collected").
2. A training gap is stated as the people-practice trainer judged it, and is available to External training programme sourcing (scenarios "A training gap is identified from the feedback" and "The people-practice trainer decides what the feedback shows").
3. Feedback is available to the alignment of the materials with the published frameworks (scenario "Feedback comes before alignment of the materials with the frameworks").
4. No feedback of the Technical Team's own members is collected here (scenario "The Technical Team's own members' feedback is not collected here"; open register bss-038).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A gap is to be stated and no source defines what a training gap is | `bss.undecided.training-gap-not-defined` | The gap is recorded as the people-practice trainer stated it; no assumed definition is used | Raises the open question (entry, open question 1) |

## Rules enforced

No rule entry. Guarantee 1 follows the principle that Business Support holds nothing about an individual here.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/people-practice-materials-feedback` | precedes | `bss:capability/role-and-pay-framework-alignment` | Feedback comes before alignment (People Enablement 6) |
| `bss:capability/people-practice-materials-feedback` | precedes | `bss:capability/external-training-programme-sourcing` | The gap comes before the search (People Enablement 7) |

Both edges already exist in the graph.

## Links

- Capability entry: [`../capabilities/people-practice-materials-feedback.md`](../capabilities/people-practice-materials-feedback.md)
- Specification: [`../specifications/people-practice-materials-feedback.feature`](../specifications/people-practice-materials-feedback.feature)
- Decisions: steward survey People Enablement 6 and 7; open register bss-030, bss-031, bss-038.
- Cross-domain contracts it relies on: [`people-practice-training-materials-to-membership-hiring-training.md`](people-practice-training-materials-to-membership-hiring-training.md) carries the "people-practice training" row for hiring and interviewing only; extending it to feedback is for a later run.

## Open questions

1. What counts as a training gap, and how often feedback is reviewed.
2. Whether the cross-domain contract for the row "people-practice training" is widened to carry feedback in.
3. How long feedback is kept.
