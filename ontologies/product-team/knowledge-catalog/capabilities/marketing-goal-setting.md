---
id: pt:catalog/capability/marketing-goal-setting
status: accepted
steward: pt:role/product-marketer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/marketing-goal-setting]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/business-support/knowledge-graph/graph.yaml
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 7)
---

# Marketing goal setting

Sets the product's marketing goals and the measures they are judged by, per segment and channel, for the team to agree. The capability drafts; the goals are the team's only once the team has agreed them by consensus.

## Where it sits

Marketing subdomain, Go-to-Market domain, Product Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: Product marketer (`pt:role/product-marketer`).
- Contributing: Business analyst (`pt:role/business-analyst`: baselines and reporting of results against the goals).
- The team's agreement sits in Consensus decisions & escalation (graph edge: "the team's agreement of the goals by consensus"); in `pt:journey/commercial-goal-setting`, stage 4, the Consensus facilitator (`pt:role/consensus-facilitator`) takes part there, not in this capability.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: goals are commitments the team agrees by consensus; AI supplies the data and candidate measures.

The team sets its own goals. Business Support supplies the method for choosing goals and measures and help in applying it, and sets no goal or measure for the team ([Marketing and analytics: methods and training only](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md); Product Team domain map, Go-to-Market: "The team produces its own marketing and analysis using Business Support's methods and training").

## Starts when

One of these, each from a journey map (candidates):

- The team's planning or budgeting cycle begins (`pt:journey/commercial-goal-setting`, trigger; stage 3, "Drafting of marketing goals").
- The team commits the marketing portion of its profit share (`pt:journey/profit-funded-marketing-and-r-d`, stage 1, "Commitment of the marketing fund").
- The team applies a shared method to its own goals, after asking Business Support how to apply it (`bss:journey/method-application-help`, stage 3, "Application by the team").

## Ends when

The team has agreed by consensus the marketing goals and their measures, and they stand as the team's marketing goals and agreed measures (`pt:journey/commercial-goal-setting`, outcome: "The team has agreed sales targets and marketing goals with measures and baselines"); or the team has not reached consensus and the draft stays a draft.

## Exceptions

Settled by recorded text:

- The team does not reach consensus on the draft: there are no agreed marketing goals; no vote or tie-breaker settles them ([Consensus, never voting](../invariants/consensus-not-voting.md)).
- The team asks Business Support to set its goals or measures: Business Support declines and supplies the method and help in applying it; the goals stay the team's ([Marketing and analytics: methods and training only](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md); `bss:journey/method-application-help`, outcome: "the work and the decisions stay with the team").

Resting on the graph's mode (candidate):

- Data and candidate measures supplied by AI are not goals: the Product marketer chooses what goes in the draft, and the team agrees it.

Not settled; each is an open question:

- The agreed goals are to be changed before the period ends.
- No baselines have been reported when the goals are drafted.
- The goals are to be set against the marketing fund the team committed, and the fund is not enough for them.

## Rules it depends on

- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team, draft): the goals are the team's only by consensus.
- [Marketing and analytics: methods and training only](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md) (Business Support, draft): Business Support sets no goal or measure for the team.
- Product Team domain map, authority table: the team decides "the marketing approach and product pricing within limits". No catalog entry states it.

## Used by

- `bss:journey/method-application-help`, *Help for a team applying a method*: stage 3, "Application by the team".
- Also, in the graphs, not taken through phase 5 here: `pt:journey/commercial-goal-setting` (*Setting sales and marketing goals*, stage 3, "Drafting of marketing goals") and `pt:journey/profit-funded-marketing-and-r-d` (*Committing profit-share funds to marketing and R&D*, stage 1). The entry and contract are written to hold for them.

## Specification

[`../specifications/marketing-goal-setting.feature`](../specifications/marketing-goal-setting.feature)

## Contract

[`../contracts/marketing-goal-setting.md`](../contracts/marketing-goal-setting.md) (draft)

## Open questions

1. Which periods marketing goals are set for, and how often. No rule records a planning or budgeting cycle's length.
2. What the measures are, which segments and channels the goals are set per, and whether a measure must use Business Support's common metric definitions (`bss:capability/reporting-standards-definition`; the context-map row "analytics methods, training" lands in Business analytics, not Marketing).
3. Settled (steward survey, Management 7): agreed goals, like every decision in the Team decision record, are reopened only by the team's consensus.
4. Whether baselines must be reported before goals are drafted. `pt:journey/commercial-goal-setting` puts baselines at stage 1; no source makes them a condition.
5. How the goals relate to the marketing fund in `pt:journey/profit-funded-marketing-and-r-d`: whether goals must fit what the fund pays for, and whether committing the fund needs goals first. Not recorded.
6. Where help with applying the goal-setting method stops and the team's own goal-setting begins (gap in `bss:journey/method-application-help`, stage 2; held on Business Support's side).
7. Whether the agreed goals are entered in the team decision record (`pt:capability/team-decision-record` is at stage 4 of `pt:journey/commercial-goal-setting`, not in this journey).
