---
id: pt:catalog/capability/usage-analysis
status: accepted
steward: pt:role/business-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/usage-analysis]
sources:
  - ontologies/product-team/domain-models/domain-map.md (Go-to-Market, Business analytics)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/contract/roadmap-prioritization
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 9)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-069)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-070)
---

# Usage analysis

Analyzes how customers use the product and reports usage insights for the roadmap. (Graph description; candidate capability, `props.basis: map`.)

## Where it sits

Business analytics subdomain, Go-to-Market domain, Product Team: "The team's own analysis of usage, customers and results" (domain map). (A subdomain says where the responsibility lives; it does not act.) The usage insights go to Product roadmap & improvement, in the Product Evolution domain (context map, section 1: "Business analytics | Product roadmap & improvement | usage insights | Usage shapes the roadmap"). The team does its own analysis with Business Support's analytics methods and training (context map: "Business analytics | analytics methods, training | Into the Product Team").

## Roles

- Accountable: Business analyst (`pt:role/business-analyst`).
- Contributing: Roadmap steward (`pt:role/roadmap-steward`): "Intake of usage insights for the roadmap"; Customer insight steward (`pt:role/customer-insight-steward`): "Use of usage findings to support feedback findings".
- In *Introducing or changing prices and plans*, stage 1, the Pricing steward (`pt:role/pricing-steward`) uses the insights.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-autonomous. Provider: in-house. Reason (graph, reworded to Go-to-Market 9; open register pt-069): AI can analyse usage data continuously and report insights; routine usage insights are reviewed afterwards, and insights that inform a decision are approved by the Business analyst before use. The approval is the operation `approve-insight-for-decision` (open register pt-070).

## Starts when

Usage data is there to analyse: continuously (graph), or when evidence on usage is wanted for prices and plans (*Introducing or changing prices and plans*, stage 1), for the roadmap, for capacity planning or for an account review.

## Ends when

Usage insights are recorded and reported: to Product roadmap & improvement for the roadmap, and readable by the other roles that use them.

## Exceptions

Settled by decision:

- **Method and version.** Every usage insight records the analytics method and the version used; a retired method is a notice, and work in progress may finish marked as done with a retired method (steward survey, Go-to-Market 8).
- **Review.** Routine usage insights are reviewed afterwards by the Business analyst role; insights that inform a decision (a price or a plan, positioning, an opportunity assessment) are approved by the Business analyst role before they are used for it (Go-to-Market 9).

Settled by a recorded entry or rule:

- Usage insights are not a roadmap decision. The roadmap is the team's collective decision ([Roadmap prioritization](roadmap-prioritization.md); [consensus, never voting](../invariants/consensus-not-voting.md)); the team judges the insights when it uses them.

Resting on the graph (candidate):

- Insights are produced only from prepared data (`pt:capability/analytics-data-preparation`, no entry yet).

Not settled; each is an open question:

- What usage data about a customer, or about a person using the product, may be analysed.
- Insights found wrong after the team has used them.
- How insights reach subdomains other than Product roadmap & improvement.

## Rules it depends on

- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team, draft): the roadmap the insights inform is decided by the team.
- [Privacy requirements are published once for every team](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft). None is recorded as published to Business analytics (open question 1).
- Context map, section 1: "usage insights". A recorded link, realized in the [cross-domain contract](../contracts/business-analytics-to-product-roadmap-improvement-usage-insights.md).

## Used by

- `pt:journey/price-and-plan-change` (*Introducing or changing prices and plans*), stage 1, "Gathering of market, usage and cost evidence".
- Product Team journey map: capacity planning (stage 1, "Gathering of load and usage trends"); the analysis request journey (stages 3 and 4); revenue expectations (stage 1); the account review journey (stage 1, "Preparation from account health and usage"); practitioner research (stage 2, "Gathering of cases and evidence"); and the budget, product review and roadmap journeys that gather usage evidence.
- Business Support journey map: the analytics method journey, stage 5, "Use of the method by teams for their own analysis".

## Specification

[`../specifications/usage-analysis.feature`](../specifications/usage-analysis.feature)

## Contract

[`../contracts/usage-analysis.md`](../contracts/usage-analysis.md) (draft)

## Open questions

1. What usage data may be analysed, and whether an insight may name a customer or a person using the product. What US federal and state law, and Canadian law, require is not in the RAG (the states are not listed), and no privacy requirement is published to Business analytics. Evidence needed; no rule is stated.
2. The glossary defines usage insights as analysis "of how the product is used and of its results"; the graph description of this capability covers usage only, and results are reported by another capability (Commercial results reporting). Which capability produces the "results" part of the term is open.
3. No context-map row carries usage insights to SRE (capacity planning), Customer success & accounts, Customer feedback & discovery or Knowledge acquisition & practitioner research; the journeys and the graph relate them. Inside Go-to-Market (Pricing & subscriptions, Marketing) a shared model is allowed.
4. No capability covers delivering findings or keeping a shared record of analyses (journey gap, analysis request journey, stage 4).
5. Settled (Go-to-Market 9): routine insights are reviewed afterwards and insights that inform a decision are approved before use. The graph's mode reason is brought into line (open register pt-069), and the tool design has an operation recording the approval before use (pt-070).
