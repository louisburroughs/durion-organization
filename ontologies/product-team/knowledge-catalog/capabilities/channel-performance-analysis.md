---
id: pt:catalog/capability/channel-performance-analysis
status: accepted
steward: pt:role/business-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/channel-performance-analysis]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md (Go-to-Market; Decisions from review, sales partners)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - pt:catalog/capability/analytics-data-preparation
  - pt:catalog/capability/commercial-results-reporting
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 8)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-068)
---

# Channel performance analysis

Measures how each sales and marketing channel performs and reports the findings to the team. (Graph description; candidate capability, `props.basis: proposal`.)

## Where it sits

Business analytics subdomain, Go-to-Market domain, Product Team: "The team's own analysis of usage, customers and results" (domain map). (A subdomain says where the responsibility lives; it does not act.) The findings go to Sales & customer contracts ("destination of findings on sales channels") and Marketing ("destination of findings on marketing channels") (graph), both in the same domain, which shares one model (context map, section 2). The context map's row "Business analytics | Marketing | insights" carries the marketing side; no row is needed inside the domain for the sales side.

## Roles

- Accountable: Business analyst (`pt:role/business-analyst`).
- Contributing: Account executive (`pt:role/account-executive`), "sales channel data and use of the findings"; Product marketer (`pt:role/product-marketer`), "marketing channel data and use of the findings".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-autonomous. Provider: in-house. Reason (graph, reworded to Go-to-Market 8; open register pt-068): channel measurement against baselines recorded as starting values is recurring analysis; the team reviews the findings when it receives them.

*Proposed* (shape only): the output is called **channel findings**.

## Starts when

Channels are reviewed (`pt:journey/sales-channel-review`, stage 1); baselines are prepared for the team's sales targets and marketing goals (`pt:journey/commercial-goal-setting`, stage 1), which is before the measures are agreed; the reporting cycle comes round (`pt:journey/commercial-results-reporting`, stage 2); or the team uses a shared analytics method for its own analysis (`bss:journey/analytics-method-lifecycle`, stage 5).

## Ends when

Findings on how each channel performs are recorded, each with the method and version used, and Sales & customer contracts and Marketing can read them; the team reviews them when it receives them.

## Exceptions

Settled by decision (steward survey, Go-to-Market 8):

- **Every finding records its basis**: the analytics method and the version used.
- **Baselines before measures are agreed** are recorded as starting values, with no judgement against a measure.
- **A new product with no history**: stage 1 of *Choosing and reviewing sales channels* produces market evidence and baselines instead of channel findings.
- **A method is retired**: the team receives a notice; analysis in progress may finish, marked as done with a retired method.

Resting on the sources:

- **The data has not been prepared.** No findings are produced; preparing the data is [Analytics data preparation](analytics-data-preparation.md).
- **Findings are taken as a decision.** They decide nothing: the channels are chosen by the team (`pt:journey/sales-channel-review`, stages 2 and 3, Sales channel selection and consensus).
- **Sales partners.** Resellers, referral partners and marketplaces are out of scope for now (domain map, Decisions from review, "Who owns sales partners ...?"); the channel review is limited to direct and self-service channels until that changes (journey gap, `pt:journey/sales-channel-review`, stage 2).

Not settled; each is an open question:

- Whether a finding may concern a single customer or prospect who is a person.

## Rules it depends on

- [Marketing and analytics: methods and training only](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md) (Business Support Team, draft).
- [Privacy requirements are published once for every team](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): none is recorded as published to Business analytics.
- Product Team domain map, Decisions from review, "Who owns sales partners (resellers, referral partners, marketplaces)?": out of scope for now. Recorded; no catalog entry.
- No law is stated (open question 3).

## Used by

- `bss:journey/analytics-method-lifecycle`, stage 5, "Use of the method by teams for their own analysis".
- `pt:journey/sales-channel-review` (*Choosing and reviewing sales channels*), stage 1, "Analysis of channel performance".
- `pt:journey/commercial-goal-setting` (*Setting sales and marketing goals*), stage 1, "Preparation of baselines".
- `pt:journey/commercial-results-reporting` (*Reporting commercial results*), stage 2, "Analysis of customers, channels and campaigns".

## Specification

[`../specifications/channel-performance-analysis.feature`](../specifications/channel-performance-analysis.feature)

## Contract

[`../contracts/channel-performance-analysis.md`](../contracts/channel-performance-analysis.md) (draft)

## Open questions

1. **Baselines before measures are agreed.** Settled (steward survey, Go-to-Market 8): baselines are recorded as starting values without judgement; for a new product, stage 1 of the channel review produces market evidence and baselines. The graph's mode reason now says "against baselines recorded as starting values" (open register pt-068).
2. **What a channel is and what "performance" holds**: which channels (direct sales, self-service sign-up, each marketing channel) and which measures. Not recorded.
3. **Personal data.** Whether a finding may concern a customer or prospect who is a person, and what US federal and state law, and Canadian law, require. Not in the RAG. Needs agreement from `bss-data-management-security`.
4. **Channel data from outside channels and agencies** (context map, section 3, "Marketing channels & agencies | Marketing | campaigns") and from the billing service (self-service sign-ups): no row brings it to Business analytics.
5. **What the team's review tests**, and which role holds it; the graph names "the team".
