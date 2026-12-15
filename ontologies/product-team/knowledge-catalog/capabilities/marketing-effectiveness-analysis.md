---
id: pt:catalog/capability/marketing-effectiveness-analysis
status: accepted
steward: pt:role/business-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/marketing-effectiveness-analysis]
sources:
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 8)
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md (Go-to-Market; What the team decides)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - pt:catalog/capability/analytics-data-preparation
---

# Marketing effectiveness analysis

Measures which positioning, materials and campaigns work and feeds the insights back to marketing. (Graph description; candidate capability, `props.basis: proposal`.)

## Where it sits

Business analytics subdomain, Go-to-Market domain, Product Team: "The team's own analysis of usage, customers and results" (domain map). (A subdomain says where the responsibility lives; it does not act.) The insights go to Marketing, in the same domain (graph: "destination of the insights"; context map, section 1: "Business analytics | Marketing | insights | Analysis shows what works"). Go-to-Market shares one model (context map, section 2), so no cross-domain contract is needed for that row. The team uses Business Support's analytics methods and training as it chooses ("Business analytics | analytics methods, training | Into the Product Team").

## Roles

- Accountable: Business analyst (`pt:role/business-analyst`).
- Contributing: Product marketer (`pt:role/product-marketer`), "campaign data and use of the insights".
- In *Launching a product or major release to market*, stage 6, the Roadmap steward (`pt:role/roadmap-steward`) reviews the launch beside it.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-autonomous. Provider: in-house. Reason given in the graph: measuring what works against agreed measures is recurring analysis; marketing reviews the insights when it acts on them.

*Proposed* (shape only): the output is called **marketing effectiveness insights**.

## Starts when

A campaign has run and its effectiveness is to be measured (`pt:journey/marketing-campaign`, stage 6); a launch is reviewed (`pt:journey/product-launch`, stage 6); the team's reporting cycle comes round (`pt:journey/commercial-results-reporting`, stage 2); or the team uses a shared analytics method for its own analysis (`bss:journey/analytics-method-lifecycle`, stage 5).

## Ends when

Insights on which positioning, materials and campaigns work, measured against the agreed measures, are recorded and Marketing can read them; the Product marketer reviews them when Marketing acts on them (`pt:journey/marketing-campaign`, outcome: "its results are measured and fed back into marketing").

## Exceptions

Settled by decision:

- **Method, version and baselines.** Every insight records the analytics method and the version used; before measures are agreed, results are recorded as baselines, starting values without judgement; a retired method is a notice and work in progress may finish marked as such (steward survey, Go-to-Market 8).

Resting on the sources:

- **The data has not been prepared.** No insights are produced; preparing the data is [Analytics data preparation](analytics-data-preparation.md).
- **No measures are agreed.** Nothing is measured against measures nobody agreed (graph, mode reason: "against agreed measures"; candidate). The team agrees its marketing goals and their measures in *Setting sales and marketing goals* (`pt:journey/commercial-goal-setting`, outcome).
- **Insights are taken as a decision.** They decide nothing: the marketing approach is the team's to decide (domain map, "What the team decides": "decide the marketing approach and product pricing within limits").

Not settled; each is an open question:

- What a measure of "what works" consists of for positioning or materials, as against a campaign.
- Whether an insight may concern a single prospect or customer who is a person.
- How insights reach roles outside Go-to-Market (the Roadmap steward at a launch review).

## Rules it depends on

- [Marketing and analytics: methods and training only](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md) (Business Support Team, draft): the team measures its own marketing; a method supplied sets no measure for the team.
- [Privacy requirements are published once for every team](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): none is recorded as published to Business analytics (open question 2).
- No law is stated. What US federal law (and the law of the states involved, not listed), then Canadian law, require of measuring campaigns that track prospects or customers is not in the RAG (open question 2).

## Used by

- `bss:journey/analytics-method-lifecycle`, stage 5, "Use of the method by teams for their own analysis".
- `pt:journey/marketing-campaign` (*Running a marketing campaign*), stage 6, "Measurement of effectiveness".
- `pt:journey/product-launch` (*Launching a product or major release to market*), stage 6, "Launch review".
- `pt:journey/commercial-results-reporting` (*Reporting commercial results*), stage 2, "Analysis of customers, channels and campaigns".

## Specification

[`../specifications/marketing-effectiveness-analysis.feature`](../specifications/marketing-effectiveness-analysis.feature)

## Contract

[`../contracts/marketing-effectiveness-analysis.md`](../contracts/marketing-effectiveness-analysis.md) (draft)

## Open questions

1. **What is measured.** The agreed measures come from the team's marketing goals; no source says what they are, or how positioning and materials (not only campaigns) are measured.
2. **Personal data.** Campaign data can track prospects and customers who are persons. Whether an insight may name one, and what US federal and state law, and Canadian law, require, is not in the RAG. Needs agreement from `bss-data-management-security`.
3. **Insights to roles outside Go-to-Market** (the Roadmap steward in a launch review; Improvement outcome review in Product Evolution): no context-map row carries them. Needs agreement from `pt-product-evolution`.
4. **Data from outside agencies and channels** engaged for a campaign (Product Team context map, section 3, "Marketing channels & agencies | Marketing | campaigns"): whether their campaign data reaches Business analytics through Marketing is not recorded.
5. **What the Product marketer's review tests**, and what follows when insights already acted on are found wrong.
