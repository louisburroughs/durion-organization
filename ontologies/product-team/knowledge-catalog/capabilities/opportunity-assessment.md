---
id: pt:catalog/capability/opportunity-assessment
status: accepted
steward: pt:role/venture-proposer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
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

- Accountable: Venture proposer (`pt:role/venture-proposer`).
- Contributing: Business analyst (`pt:role/business-analyst`: customer and usage analysis for the opportunity case); Customer insight steward (`pt:role/customer-insight-steward`: evidenced customer needs beyond the existing product's scope).
- The journey `pt:journey/new-product-proposal` also names the Product marketer at this stage; the graph gives that role no edge to this capability (open question 5).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved, with AI-assisted as secondary mode. Provider: in-house. Reason given in the graph: AI can research and assemble the case; a person supplies customer insight and approves the claims about who it serves.

## Starts when

A new product idea has been taken up in New product & ontology proposals: an idea from a local innovation through New product idea referral (context map: "Local innovation | New product & ontology proposals | new product ideas"; `pt:journey/new-product-proposal`, stage 1), and an idea from a customer need or a scope review straight (decisions from the steward survey, Product Evolution 7).

## Ends when

The opportunity assessment is approved by the accountable role and can support a proposal, or the idea is found to fall within the existing product's scope and goes no further here. An assessment is approved only if it carries evidence of customer needs, from discovery research or feedback already held, with its basis stated; a market study is used where one exists but is not a condition (Product Evolution 8). Research into a new product idea, including among non-customers, sits in Customer feedback & discovery under the Research privacy safeguards widened to cover it, and Marketing studies the new market (Product Evolution 9). The Venture proposer approves alone; the team's consensus is needed to submit the proposal (Product Evolution 1).

## Exceptions

Settled by the domain map and the steward survey:

- The claims about who the product serves cannot be evidenced: the assessment is not approved and supports no proposal (Product Evolution 8).

- The idea falls within the existing product's scope. Improving the product within its existing scope sits in Product roadmap & improvement (domain map, Product Evolution), so the idea is not a new product idea and no assessment for a proposal is approved. How the idea then reaches the roadmap is open: no context-map row runs from New product & ontology proposals to Product roadmap & improvement.

Not settled; each is an open question:

- The idea is found to belong to another Product Team's product.
- The assessment is still being prepared when the team wants to submit a proposal.

## Rules it depends on

- No catalog policy or invariant governs this capability yet.
- Product Team domain map, Product Evolution: "Proposing a new ontology or application. The Management Team decides whether to authorize a new venture." The assessment is part of proposing; it never authorizes.
- Incubation criteria are set per venture by Product portfolio management when it authorizes the venture, with no company-wide figures (fourth open register P-36 and C-08, The Board, 11 December 2026; draft); the assessment is not checked against them.

## Used by

- `mgmt:journey/new-venture-to-running-team`, stage 1, "Preparation of the proposal".
- `pt:journey/new-product-proposal`, stage 2, "Assessment of the opportunity" (not taken through phase 5).

## Specification

[`../specifications/opportunity-assessment.feature`](../specifications/opportunity-assessment.feature)

## Contract

[`../contracts/opportunity-assessment.md`](../contracts/opportunity-assessment.md) (draft)

## Open questions

1. *Settled (Product Evolution 7):* an idea from a customer need or a scope review comes straight to New product & ontology proposals. Only the row from Local innovation exists in the context map.
2. What an assessment must contain beyond who the product serves, why it falls outside the existing scope and evidence of customer needs with its basis (Product Evolution 8). Incubation criteria are settled as set per venture at authorization (fourth open register P-36, C-08).
3. No context-map row carries usage analysis from Business analytics into New product & ontology proposals (customer needs and the market study arrive on rows drawn for Product Evolution 9); the graph's contributing roles and Product Evolution 8 and 9 imply them.
4. Whether evidence of customer needs may identify a customer or a person. *Proposed:* the assessment states needs by kind and names no person; the evidence stays where it is held, under the Research privacy safeguards widened by Product Evolution 9.
5. Whether the Product marketer contributes (named in the journey stage, not in the graph's edges to this capability).
6. What happens to an idea found to be within the existing scope, or within another team's product.
7. *Settled (Product Evolution 1):* the team's consensus is needed for the proposal it supports, not for the assessment.
