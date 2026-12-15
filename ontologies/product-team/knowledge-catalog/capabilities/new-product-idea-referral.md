---
id: pt:catalog/capability/new-product-idea-referral
status: accepted
steward: pt:role/innovation-liaison
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/new-product-idea-referral]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/contract/opportunity-assessment
  - pt:catalog/contract/proposed-ontology-drafting
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 7)
---

# New product idea referral

Passes innovations that point beyond the product's existing scope on as new product ideas. A referral hands an idea to New product & ontology proposals; it proposes no venture and decides nothing about one.

## Where it sits

Local innovation subdomain, Product Evolution domain, Product Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: Innovation liaison (`pt:role/innovation-liaison`).
- Contributing: Venture proposer (`pt:role/venture-proposer`: intake of referred ideas as candidate new product proposals).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can spot ideas beyond the product's scope and draft the referral; a role holder decides whether to pass each one on.

## Starts when

An innovation held in Local innovation points beyond the product's existing scope (graph description; `pt:journey/new-product-proposal`, trigger: "An innovation, customer need or scope review points to a product outside the existing mandate"). Innovations reach Local innovation as discoveries made while building (context map: "Product engineering | Local innovation | discoveries"). The trigger also names a customer need and a scope review; an idea from either does not pass through this capability but goes straight to New product & ontology proposals (decisions from the steward survey, Product Evolution 7).

## Ends when

The Venture proposer has taken the referred idea up, or declined it with reasons (Product Evolution 7), after the Innovation liaison passed it on to New product & ontology proposals (context map: "Local innovation | New product & ontology proposals | new product ideas"); or the Innovation liaison has decided not to pass it on and nothing is referred. The Innovation liaison passes an idea on alone, without the team's consensus; consensus is needed to submit the proposal that may follow (Product Evolution 1).

## Exceptions

Settled by the domain map:

- The innovation falls within the existing product's scope. Improving the product within its existing scope sits in Product roadmap & improvement (domain map, Product Evolution), so it is not passed on as a new product idea. How it then reaches the roadmap is open: no context-map row runs from Local innovation to Product roadmap & improvement (open question 5).

Not settled; each is an open question:

- It cannot be said whether the innovation is inside or outside the existing product's scope: where the line falls is not defined.
- The idea is found to belong to another Product Team's product.
- The same innovation is also to be shared with the Technical Team to generalize and reuse.

## Rules it depends on

- No catalog policy or invariant governs this capability yet.
- Product Team domain map, Product Evolution: "Improving the product within its existing scope" sits in Product roadmap & improvement; "Proposing a new ontology or application. The Management Team decides whether to authorize a new venture." sits in New product & ontology proposals. A referral is neither an improvement nor a proposal, and never authorizes.
- Product Team context map, "Local innovation | New product & ontology proposals | new product ideas | Some innovations become new products". Both subdomains are in Product Evolution, whose coupling is a partnership with a shared model (roadmap item, innovation, proposal), so no cross-domain contract applies.

## Used by

- `pt:journey/new-product-proposal`, stage 1, "Referral of the idea".

## Specification

[`../specifications/new-product-idea-referral.feature`](../specifications/new-product-idea-referral.feature)

## Contract

[`../contracts/new-product-idea-referral.md`](../contracts/new-product-idea-referral.md) (draft)

## Open questions

1. *Settled (Product Evolution 7):* an idea from a customer need or a scope review goes straight to New product & ontology proposals, not through this capability.
2. *Settled (Product Evolution 7):* the referral ends when the Venture proposer takes the idea up or declines it with reasons; take-up is the one end point, so Opportunity assessment's precondition now also reads "taken up".
3. Where the line between inside and outside the existing product's scope falls, and how the scope is stated (glossary, "Existing product scope": not recorded).
4. What a referral must contain. *Proposed:* the innovation, and why it points beyond the existing product's scope; it names no person.
5. What happens to an innovation found to be within the existing scope, or within another team's product. No context-map row carries either.
6. Whether an innovation referred as a new product idea is also shared with the Technical Team (domain map: Local innovation's innovations are "shared with the Technical Team to generalize and reuse"), and in which order.
7. *Settled (Product Evolution 1):* the Innovation liaison refers alone; the team's consensus is needed to submit the proposal that may follow.
8. Whether a local trial (`pt:capability/local-innovation-trials`: "before sharing or proposing it") must come before a referral.
