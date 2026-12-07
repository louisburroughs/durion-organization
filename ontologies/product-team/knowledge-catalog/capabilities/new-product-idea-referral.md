---
id: pt:catalog/capability/new-product-idea-referral
status: draft
steward: TBD
version: 0.1.0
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

Candidates from the graph; none is agreed.

- Accountable: Innovation liaison (`pt:role/innovation-liaison`).
- Contributing: Venture proposer (`pt:role/venture-proposer`: intake of referred ideas as candidate new product proposals).

## How it is done

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can spot ideas beyond the product's scope and draft the referral; a role holder decides whether to pass each one on.

## Starts when

An innovation held in Local innovation points beyond the product's existing scope (graph description; `pt:journey/new-product-proposal`, trigger: "An innovation, customer need or scope review points to a product outside the existing mandate"). Innovations reach Local innovation as discoveries made while building (context map: "Product engineering | Local innovation | discoveries"). The trigger also names a customer need and a scope review; whether an idea from either passes through this capability is open (open question 1).

## Ends when

The Innovation liaison has decided to pass the idea on and the new product idea is with New product & ontology proposals (context map: "Local innovation | New product & ontology proposals | new product ideas"), or the Innovation liaison has decided not to pass it on and nothing is referred.

## Exceptions

Settled by the domain map:

- The innovation falls within the existing product's scope. Improving the product within its existing scope sits in Product roadmap & improvement (domain map, Product Evolution), so it is not passed on as a new product idea. How it then reaches the roadmap is open: no context-map row runs from Local innovation to Product roadmap & improvement (open question 5).

Not settled; each is an open question:

- It cannot be said whether the innovation is inside or outside the existing product's scope: where the line falls is not defined.
- The Venture proposer does not take the referred idea up.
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

1. Whether an idea that comes from a customer need or a scope review, and not from an innovation, passes through this capability or reaches New product & ontology proposals another way. The journey's trigger names all three origins; the graph description and the only context-map row name innovations.
2. Whether the referral ends when the idea is passed on, or only when the Venture proposer takes it up, and whether the Venture proposer may decline to take it up. The graph gives the Venture proposer "intake of referred ideas"; two existing contracts word their precondition differently ("referred" in Opportunity assessment, "taken up" in Proposed ontology drafting).
3. Where the line between inside and outside the existing product's scope falls, and how the scope is stated (glossary, "Existing product scope": not recorded).
4. What a referral must contain. *Proposed:* the innovation, and why it points beyond the existing product's scope; it names no person.
5. What happens to an innovation found to be within the existing scope, or within another team's product. No context-map row carries either.
6. Whether an innovation referred as a new product idea is also shared with the Technical Team (domain map: Local innovation's innovations are "shared with the Technical Team to generalize and reuse"), and in which order.
7. Whether the team must agree a referral by consensus, or only the proposal that may follow (context map: "The roadmap and proposals are collective decisions").
8. Whether a local trial (`pt:capability/local-innovation-trials`: "before sharing or proposing it") must come before a referral.
