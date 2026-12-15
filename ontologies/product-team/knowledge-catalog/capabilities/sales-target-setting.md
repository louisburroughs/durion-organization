---
id: pt:catalog/capability/sales-target-setting
status: accepted
steward: pt:role/account-executive
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/sales-target-setting]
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
  - pt:catalog/contract/revenue-expectation-forecasting
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement other 18)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 7)
---

# Sales target setting

Sets the product's sales goals and the measures used to track them, for the team to agree. The capability drafts; the targets are the team's only once the team has agreed them by consensus, and only then are they used in revenue expectations.

## Where it sits

Sales & customer contracts subdomain, Go-to-Market domain, Product Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: Account executive (`pt:role/account-executive`).
- Contributing: Business analyst (`pt:role/business-analyst`: baselines and metric definitions for the targets); Team finance steward (`pt:role/team-finance-steward`: intake of the targets into the budget and forecast).
- `bss:journey/method-application-help`, stage 3, names the Product marketer and the Business analyst and not the Account executive (open question 7).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: targets are commitments the team agrees by consensus and affect its budget; AI models scenarios and proposes measures.

The team sets its own targets. Business Support supplies the method for choosing goals, measures and targets, and common metric definitions (graph edge to Business analytics methods & training: "source of common metric definitions"), and sets no target for the team ([Marketing and analytics: methods and training only](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md)).

## Starts when

One of these, each from a journey map (candidates):

- The team's planning or budgeting cycle begins (`pt:journey/commercial-goal-setting`, trigger; stage 2, "Drafting of sales targets").
- The team applies a shared method to its own targets, after asking Business Support how to apply it (`bss:journey/method-application-help`, stage 3, "Application by the team").

## Ends when

The team has agreed by consensus the sales targets and their measures, and they stand as the team's sales targets, ready for use in the revenue expectation (`pt:journey/commercial-goal-setting`, stages 4 and 5); or the team has not reached consensus and the draft stays a draft.

## Exceptions

Settled by recorded text:

- The targets are to reach the team's budget: they reach Team budget & P&L only as the revenue expectation, never directly (steward survey, Marketing & Analytics Enablement other 18).
- The team does not reach consensus on the draft: there are no agreed sales targets; no vote or tie-breaker settles them ([Consensus, never voting](../invariants/consensus-not-voting.md)).
- The team asks Business Support to set its targets: Business Support declines and supplies the method and help in applying it ([Marketing and analytics: methods and training only](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md)).

Resting on the graph's mode (candidate):

- Scenarios modelled by AI and measures it proposes are not targets: the Account executive chooses what goes in the draft, and the team agrees it.

Not settled; each is an open question:

- The agreed targets are to be changed before the period ends.
- A target is to be set for a named customer, who may be a person.

## Rules it depends on

- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team, draft).
- [Marketing and analytics: methods and training only](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md) (Business Support, draft).

## Used by

- `bss:journey/method-application-help`, *Help for a team applying a method*: stage 3, "Application by the team".
- Also, in the graphs, not taken through phase 5 here: `pt:journey/commercial-goal-setting` (*Setting sales and marketing goals*, stage 2, "Drafting of sales targets"). The entry and contract are written to hold for it.

## Specification

[`../specifications/sales-target-setting.feature`](../specifications/sales-target-setting.feature)

## Contract

[`../contracts/sales-target-setting.md`](../contracts/sales-target-setting.md) (draft)

## Open questions

1. The period targets are set for, and how often.
2. What the measures are, and whether a measure must use Business Support's common metric definitions. The graph names Business analytics methods & training as their source; the context-map row "analytics methods, training" lands in Business analytics, not Sales & customer contracts.
3. Settled (steward survey, Management 7): agreed targets, like every decision in the Team decision record, are reopened only by the team's consensus.
4. **How the agreed targets reach Team budget & P&L.** Settled (steward survey, Business Support table, Marketing & Analytics Enablement other 18): the targets stay inside Go-to-Market and reach Team budget & P&L only as Revenue expectation forecasting's single revenue expectation, over the existing row; no new row. Stage 5 of commercial goal setting hands over the forecast, not the targets. The graph's edge to Team budget & P&L ("use of the targets in the budget and forecast") is to be reworded.
5. Whether the revenue expectation must use the targets (the Revenue expectation forecasting contract leaves this open, its open question 3).
6. Whether targets may be broken down by customer; if a customer can be a person, a target would be personal data. *Proposed:* targets state the product's results by kind (plan, segment, channel) and name no customer.
7. Who drafts and puts the targets at stage 3 of `bss:journey/method-application-help`: the journey names the Product marketer and the Business analyst, the graph makes the Account executive accountable. Role questions are parked until roles are agreed.
8. Whether the agreed targets are entered in the team decision record.
