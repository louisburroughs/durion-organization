---
id: pt:catalog/capability/product-positioning
status: accepted
steward: pt:role/product-marketer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/product-positioning]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/contract/catalog-stewardship-change-control-to-marketing-accurate-positioning
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-110)
---

# Product positioning

Defines who the product is for and how it is described, using the approved language of the product ontology. The team agrees the positioning by consensus; AI drafts options, and nothing it drafts is the team's positioning until the team has agreed it.

## Where it sits

Marketing subdomain, Go-to-Market domain, Product Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: Product marketer (`pt:role/product-marketer`).
- Contributing: Business analyst (`pt:role/business-analyst`: "customer and segment findings behind the positioning").
- At the team's agreement (`pt:journey/product-positioning`, stage 5) the journey names the Consensus facilitator (`pt:role/consensus-facilitator`); the graph gives that role no edge to this capability.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: "Choosing who the product is for is a strategic judgement the team agrees by consensus; AI drafts options from the ontology."

The team positions its own product. Business Support supplies marketing methods and training, not the positioning (`bss:catalog/policy/marketing-and-analytics-methods-and-training-only`; Product Team context map, Business Support row "Marketing | marketing methods, training"). The product's language comes from the approved catalog through the published language (`pt:catalog/contract/catalog-stewardship-change-control-to-marketing-accurate-positioning`).

## Starts when

The sources show these occasions:

- a new product starts, the market changes, or the team agrees that the current positioning no longer fits (`pt:journey/product-positioning`, trigger);
- a new product or major release is to be launched (`pt:journey/product-launch`, stage 2);
- the product's approved meaning changes or a catalog entry is corrected (`pt:journey/catalog-change-to-market-material`, stage 2);
- the team uses a shared marketing method for its own marketing (`bss:journey/marketing-method-lifecycle`, stage 6).

## Ends when

The team has reached consensus on the positioning and it stands as the team's positioning; or the team has not reached consensus and the draft stays a draft.

## Exceptions

Settled by the graph, the maps and the catalog:

- A draft, or AI-drafted options, are not the team's positioning until the team has agreed them by consensus (graph, mode reason; `pt:catalog/invariant/consensus-not-voting`).
- No vote or tie-breaker settles the positioning (`pt:catalog/invariant/consensus-not-voting`, point 2).
- A description of what the product does that is not in the approved catalog is not used: the positioning speaks the published language (cross-domain contract above).
- Business Support is asked to position the product: it supplies methods and training only.

Not settled; each is an open question:

- Corporate brand rules do not bind a product brand, so they do not bind the positioning (Go-to-Market 12; open-register pt-110). **Proposal:** for material naming both brands, the corporate brand's rules apply to the corporate brand's own name and marks.

Not settled:

- Whether the positioning, once it leaves the company in material, passes Governance's disclosure gate (open question 2).

## Rules it depends on

- [`consensus-not-voting`](../invariants/consensus-not-voting.md) (Product Team invariant).
- [`marketing-and-analytics-methods-and-training-only`](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md) (Business Support policy).
- Product Team domain map, authority table: the team decides "the marketing approach and product pricing within limits". No catalog entry states it.
- Management Team domain map, Decisions from review: the corporate brand sits in Brand & corporate communications; "Product brands stay with their Product Teams." No catalog entry states it.

## Used by

- `bss:journey/marketing-method-lifecycle`, Marketing method from identified need to retirement: stage 6, "Use of the method by teams for their own marketing".
- Also, in the graphs, not taken through phase 5 here: `pt:journey/product-positioning` (stage 3), `pt:journey/product-launch` (stage 2), `pt:journey/catalog-change-to-market-material` (stage 2).

## Specification

[`../specifications/product-positioning.feature`](../specifications/product-positioning.feature)

## Contract

[`../contracts/product-positioning.md`](../contracts/product-positioning.md) (draft)

## Open questions

1. Settled (open-register pt-110, Go-to-Market 12): the corporate brand's usage rules (`mgmt:capability/brand-usage-rules`) do not bind a product's positioning or product brand; the undecided code on corporate brand rules for product marketing is retired. The Proposal for material naming both brands (see Exceptions) stays a Proposal.
2. Settled (Marketing & Analytics Enablement 9): product marketing passes no disclosure gate. The decision records that it needs agreement from `mgmt-strategy-governance`, whose disclosure-gate policy still lists a Product Team's own messages as open.
3. What a positioning must state beyond who the product is for and how it is described (for example segments, competitors, claims), and whether it must follow a method published by Business Support.
4. Whether a market study is a condition of drafting the positioning, or only an input when there is one (the positioning journey puts the study at stage 1; no source makes it a condition).
5. What becomes of material already in circulation when the positioning changes (gap in `pt:journey/catalog-change-to-market-material`, stage 2: no inventory of material in circulation).
6. Whether claims about competitors may be made in the positioning, and under which advertising rules (US federal and state first, then Canada); the RAG holds no source.
