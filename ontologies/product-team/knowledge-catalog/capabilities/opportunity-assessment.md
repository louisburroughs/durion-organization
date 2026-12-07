---
id: pt:catalog/capability/opportunity-assessment
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/opportunity-assessment]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 9)
---

# Opportunity assessment

Assembles the case for a new product idea, including who it serves and why it falls outside the existing product's scope. The assessment supports a proposal; it decides nothing about a venture.

## Where it sits

New product & ontology proposals subdomain, Product Evolution domain, Product Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

Candidates from the graph; none is agreed.

- Accountable: Venture proposer (`pt:role/venture-proposer`).
- Contributing: Business analyst (`pt:role/business-analyst`: customer and usage analysis for the opportunity case); Customer insight steward (`pt:role/customer-insight-steward`: evidenced customer needs beyond the existing product's scope).
- The journey `pt:journey/new-product-proposal` also names the Product marketer at this stage; the graph gives that role no edge to this capability (open question 5).

## How it is done

Candidate. Mode: AI-led and human-approved, with AI-assisted as secondary mode. Provider: in-house. Reason given in the graph: AI can research and assemble the case; a person supplies customer insight and approves the claims about who it serves.

## Starts when

A new product idea has been referred to New product & ontology proposals (context map: "Local innovation | New product & ontology proposals | new product ideas"; `pt:journey/new-product-proposal`, stage 1, "Referral of the idea"). The journey's trigger also names a customer need or a scope review as the origin of an idea; how such an idea arrives without a referral is open (open question 1).

## Ends when

The opportunity assessment is approved by the accountable role and can support a proposal, or the idea is found to fall within the existing product's scope and goes no further here.

## Exceptions

Settled by the domain map:

- The idea falls within the existing product's scope. Improving the product within its existing scope sits in Product roadmap & improvement (domain map, Product Evolution), so the idea is not a new product idea and no assessment for a proposal is approved. How the idea then reaches the roadmap is open: no context-map row runs from New product & ontology proposals to Product roadmap & improvement.

Not settled; each is an open question:

- The claims about who the product serves cannot be evidenced.
- The idea is found to belong to another Product Team's product.
- The assessment is still being prepared when the team wants to submit a proposal.

## Rules it depends on

- No catalog policy or invariant governs this capability yet.
- Product Team domain map, Product Evolution: "Proposing a new ontology or application. The Management Team decides whether to authorize a new venture." The assessment is part of proposing; it never authorizes.
- Product Team domain map, open question 5: the incubation criteria for new products are not defined, so the assessment cannot be checked against them.

## Used by

- `mgmt:journey/new-venture-to-running-team`, stage 1, "Preparation of the proposal".
- `pt:journey/new-product-proposal`, stage 2, "Assessment of the opportunity" (not taken through phase 5).

## Specification

[`../specifications/opportunity-assessment.feature`](../specifications/opportunity-assessment.feature)

## Contract

[`../contracts/opportunity-assessment.md`](../contracts/opportunity-assessment.md) (draft)

## Open questions

1. How an idea that does not come from Local innovation (a customer need, a scope review) reaches this capability: only the row from Local innovation exists.
2. What an assessment must contain beyond who the product serves and why it falls outside the existing scope. The incubation criteria are open (domain map, open question 5).
3. No context-map row carries customer needs from Customer feedback & discovery, or usage analysis from Business analytics, into New product & ontology proposals; the graph's contributing roles imply both.
4. Whether evidence of customer needs may identify a customer or a person. *Proposed:* the assessment states needs by kind and names no person; the evidence stays where it is held.
5. Whether the Product marketer contributes (named in the journey stage, not in the graph's edges to this capability).
6. What happens to an idea found to be within the existing scope, or within another team's product.
7. Whether the team must agree the assessment by consensus, or only the proposal it supports (context map: "The roadmap and proposals are collective decisions").
