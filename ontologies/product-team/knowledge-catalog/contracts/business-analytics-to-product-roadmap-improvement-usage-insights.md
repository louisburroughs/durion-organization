---
id: pt:catalog/contract/business-analytics-to-product-roadmap-improvement-usage-insights
status: accepted
steward: pt:role/business-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/business-analytics
  to: pt:subdomain/product-roadmap-improvement
  carries: usage insights
  maps: [ontologies/product-team/domain-models/context-map.md]
graph_nodes: [pt:subdomain/business-analytics, pt:subdomain/product-roadmap-improvement]
sources:
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/capability/usage-analysis
  - pt:catalog/specification/usage-analysis
  - pt:catalog/contract/usage-analysis
  - pt:catalog/contract/roadmap-prioritization
  - pt:catalog/invariant/consensus-not-voting
---

# Business analytics to Product roadmap & improvement, usage insights: cross-domain contract

Promises Product roadmap & improvement (Product Team, Product Evolution) that the team's own analysis of how the product is used reaches it as usage insights. The link is inside one team but between two of its domains (Go-to-Market and Product Evolution), so only an agreed message crosses.

## Context-map link realized

- Product Team context map, section 1, Subdomain connections: "Business analytics | Product roadmap & improvement | usage insights | Usage shapes the roadmap" (`ontologies/product-team/domain-models/context-map.md`).

The graph gives the same link as the capability's relation to Product roadmap & improvement: "destination of the usage insights".

## Owner

Business analytics (Product Team, Go-to-Market) owns the meaning of "usage insights", and so governs this contract. Product roadmap & improvement is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Usage insights | Analysis of how the product is used, across customers | *Proposed:* Open: insights are about usage across customers; whether one may name a customer or a person is open | Once recorded from prepared data (`pt:catalog/contract/usage-analysis`, guarantees 1 and 2) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing recorded | The map shows nothing flowing back. Whether Product roadmap & improvement puts questions to Business analytics on this link is Open (question 1) | no | Open |

## Permitted interactions

An **agreed message** between two domains of one team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Business analytics | Report usage insights produced from prepared data | Report as an insight anything from data that has not been prepared; present an insight as a roadmap decision |
| Product roadmap & improvement | Use the insights as evidence when the roadmap is prioritized, in the product results report, and (inside the domain) in Product health assessment | Treat an insight as the team's decision; the roadmap is decided by the team's consensus |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Usage insights | Product Team | In the glossary, as analysis "of how the product is used and of its results"; this capability's graph description covers usage only (question 2) |
| Roadmap (agreed roadmap) | Product Team | In the glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* Usage insights are looked for and none are recorded | `pt.not-found.usage-insights-not-found` | Asks the Business analyst, or prioritizes without them (whether insights are a condition of prioritization is open in the Roadmap prioritization contract) |
| The usage data has not been prepared | `pt.not-ready.analytics-data-not-prepared` | Waits |
| An insight is asked for as the roadmap | `pt.declined.analysis-findings-are-not-a-decision` | Takes the insights to Roadmap prioritization |

## Links

- Capability contracts on each side: [`usage-analysis.md`](usage-analysis.md); [`roadmap-prioritization.md`](roadmap-prioritization.md); [`product-results-reporting.md`](product-results-reporting.md).
- Specifications: [`../specifications/usage-analysis.feature`](../specifications/usage-analysis.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions: none

## Open questions

1. Whether anything flows back (questions for analysis). The map shows one direction only. Needs agreement from `pt-product-evolution`.
2. Whether usage insights include the product's results, as the glossary says, and which capability produces that part.
3. Personal data in insights; no privacy requirement is published to Business analytics.
4. Whether insights are pushed as they are recorded or read when the roadmap is prioritized.
