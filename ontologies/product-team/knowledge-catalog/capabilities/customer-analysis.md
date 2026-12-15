---
id: pt:catalog/capability/customer-analysis
status: accepted
steward: pt:role/business-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/customer-analysis]
sources:
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 9)
  - ontologies/product-team/domain-models/domain-map.md (Go-to-Market, Business analytics)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
---

# Customer analysis

Analyzes the customer base, such as segments, acquisition and retention patterns. (Graph description; candidate capability, `props.basis: map`.)

## Where it sits

Business analytics subdomain, Go-to-Market domain, Product Team: "The team's own analysis of usage, customers and results" (domain map). (A subdomain says where the responsibility lives; it does not act.) The team does its own analysis with Business Support's analytics methods and training (context map: "Business analytics | analytics methods, training | Into the Product Team"). The graph relates the capability to Customer success & accounts ("use of the retention and expansion findings").

## Roles

- Accountable: Business analyst (`pt:role/business-analyst`).
- Contributing: Customer insight steward (`pt:role/customer-insight-steward`): "Use of customer findings to support feedback findings".
- In *Introducing or changing prices and plans*, stage 1, the Pricing steward (`pt:role/pricing-steward`) uses the findings.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-autonomous. Provider: in-house. Reason given in the graph: segment, acquisition and retention analysis is recurring pattern-finding on prepared data; a role reviews the findings afterwards.

## Starts when

Evidence about the customer base is wanted: for prices and plans (*Introducing or changing prices and plans*, stage 1, "Gathering of market, usage and cost evidence"), for marketing, for account work, or as recurring analysis.

## Ends when

Findings on the customer base (segments, acquisition, retention) are recorded and available to the roles that use them, and the Business analyst has reviewed them afterwards.

## Exceptions

Settled by decision:

- **Method and version.** Every finding records the analytics method and the version used; a retired method is a notice, and work in progress may finish marked as such (steward survey, Go-to-Market 8).
- **Approval before use for a decision.** Findings that inform positioning, a price or a plan, or an opportunity assessment are approved by the Business analyst role before they are used for it; routine findings are reviewed afterwards (Go-to-Market 9).

Resting on the graph (candidate):

- Findings are produced only from prepared data. Preparing the data, with the governance and privacy requirements that apply to it, is another capability (`pt:capability/analytics-data-preparation`, no entry yet).

Not settled; each is an open question:

- What a finding may say about a single named customer, as opposed to the customer base.
- Findings the Business analyst's review finds wrong after they were used.
- How findings reach subdomains outside Go-to-Market.

## Rules it depends on

- [Privacy requirements are published once for every team](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft). The graph places "the privacy requirements for customer data" on Analytics data preparation; none is recorded as published to Business analytics (open question 2).
- Context map, section 1: "Business analytics | Marketing | insights | Analysis shows what works". A recorded link inside the Go-to-Market domain, not a catalog rule.
- No rule sets the analytics method: Business Support's methods are offered, and the team adopts them on demonstrated value (context map, design principle 2).

## Used by

- `pt:journey/price-and-plan-change` (*Introducing or changing prices and plans*), stage 1, "Gathering of market, usage and cost evidence".
- Product Team journey map: the marketing review journey (stage 2, "Analysis of customers, channels and campaigns"); the analysis request journey (stages 3 and 4, "Analysis"; "Delivery of the findings"); revenue expectations (stage 1, "Gathering of subscription numbers and trends"); account expansion (stage 1); the at-risk account journey (stage 1); and the budget and product review journeys that gather "usage and commercial evidence".
- Business Support journey map: the analytics method journey, stage 5, "Use of the method by teams for their own analysis".

## Specification

[`../specifications/customer-analysis.feature`](../specifications/customer-analysis.feature)

## Contract

[`../contracts/customer-analysis.md`](../contracts/customer-analysis.md) (draft)

## Open questions

1. No capability covers delivering findings or keeping a shared record of analyses the team has done (journey gap, analysis request journey, stage 4). This entry promises that findings are recorded and can be read; it promises no delivery.
2. What customer data may be used in analysis, and whether findings may name a customer who is a person. What US federal and state law, and Canadian law, require is not in the RAG (the states are not listed), and no privacy requirement is published to Business analytics. Evidence needed; no rule is stated.
3. No context-map row carries customer findings to Customer success & accounts or to Customer feedback & discovery (other domains of the team); the graph alone relates them. Inside Go-to-Market (Marketing, Pricing & subscriptions) a shared model is allowed.
4. What the Business analyst's review afterwards tests, and what follows when findings already used are found wrong.
5. Whether the analysis must follow Business Support's common metric definitions so that teams compare like with like.
