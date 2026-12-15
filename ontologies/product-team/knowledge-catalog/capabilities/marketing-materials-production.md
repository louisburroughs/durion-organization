---
id: pt:catalog/capability/marketing-materials-production
status: accepted
steward: pt:role/product-marketer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/marketing-materials-production]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/contract/catalog-stewardship-change-control-to-marketing-accurate-positioning
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-110)
---

# Marketing materials production

Produces the team's own marketing content and collateral for the product. Each piece is approved by the accountable role before it is released, because published claims carry brand and legal accountability.

## Where it sits

Marketing subdomain, Go-to-Market domain, Product Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: Product marketer (`pt:role/product-marketer`).
- Contributing: none in the graph. The journeys also name the Catalog steward (`pt:role/catalog-steward`) at the stages where materials are updated or corrected after a change of meaning (`pt:journey/product-launch`, stage 2; `pt:journey/catalog-change-to-market-material`, stage 3), with no graph edge to this capability.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: "AI can draft content from approved ontology language; a role approves each piece because published claims carry brand and legal accountability."

The team produces its own materials. Business Support supplies methods, templates and training, not the materials (`bss:catalog/policy/marketing-and-analytics-methods-and-training-only`; graph edge to Marketing methods & training, "source of marketing methods and training"). The product's language comes from the approved catalog through the published language (`pt:catalog/contract/catalog-stewardship-change-control-to-marketing-accurate-positioning`).

## Starts when

A need for a piece of material is stated (*Proposed* term: the material need: what the piece is for and where it will be used). The sources show these occasions:

- a campaign needs material (`pt:journey/marketing-campaign`, stage 3);
- a new product or major release is to be launched (`pt:journey/product-launch`, stage 2);
- the approved catalog changes or an entry is corrected, and material in use must be reviewed, corrected and reissued (`pt:journey/catalog-change-to-market-material`, stages 2 and 3);
- the team uses a shared marketing method or template for its own marketing (`bss:journey/marketing-method-lifecycle`, stage 6).

## Ends when

The Product marketer has approved the piece and it can be released; or the piece is declined at the check and does not stand.

## Exceptions

Settled by the graph and the maps:

- A piece that has not been approved is not released (graph, mode reason; candidate).
- A piece does not describe the product with meaning that is not in the approved catalog (cross-domain contract above).
- Business Support is asked to produce the material: it supplies methods, templates and training only.
- Corporate brand rules do not bind a product brand (Go-to-Market 12; open-register pt-110). **Proposal:** for material naming both brands, the corporate brand's rules apply to the corporate brand's own name and marks wherever they appear.

Not settled; each is an open question:

- Who checks a piece against advertising and marketing-consent rules before release (gap in `pt:journey/marketing-campaign`, stage 3) (open question 1).
- Whether material passes Governance's disclosure gate before it leaves the company (open question 2).
- How material in circulation is found and corrected after a change of meaning (open question 4).

## Rules it depends on

- [`marketing-and-analytics-methods-and-training-only`](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md) (Business Support policy).
- [`disclosure-gate-for-what-leaves-the-company`](../../../management/knowledge-catalog/policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team policy, draft). Whether it reaches a Product Team's own marketing is open in that policy; this entry does not apply it.
- Product Team domain map, authority table: the team decides "the marketing approach … within limits". No catalog entry states it.
- Management Team domain map, Decisions from review: "Product brands stay with their Product Teams." No catalog entry states it.

## Used by

- `bss:journey/marketing-method-lifecycle`, Marketing method from identified need to retirement: stage 6, "Use of the method by teams for their own marketing".
- Also, in the graphs, not taken through phase 5 here: `pt:journey/marketing-campaign` (stage 3), `pt:journey/product-launch` (stage 2), `pt:journey/catalog-change-to-market-material` (stages 2 and 3).

## Specification

[`../specifications/marketing-materials-production.feature`](../specifications/marketing-materials-production.feature)

## Contract

[`../contracts/marketing-materials-production.md`](../contracts/marketing-materials-production.md) (draft)

## Open questions

1. Settled (Marketing & Analytics Enablement 8): material is checked against advertising and marketing-consent rules in [Marketing material compliance check](marketing-material-compliance-check.md), using Business Support's guidance. The rules are in Business Support's RAG at federal level only (`bss:rag/research-note-marketing-and-consent`, US and Canada federal, evidence not policy); no state or province is checked (E-01).
2. Settled (Marketing & Analytics Enablement 9): product marketing passes no disclosure gate. The decision records that it needs agreement from `mgmt-strategy-governance`, whose disclosure-gate policy still lists a Product Team's own messages as open.
3. Settled (open-register pt-110, Go-to-Market 12): corporate brand rules do not bind product material that carries the product brand only; the undecided code on corporate brand rules for product marketing is retired. The Proposal for material naming both brands stays a Proposal.
4. How material in circulation is kept track of, so that everything affected by a change of meaning can be found and corrected (gap in `pt:journey/catalog-change-to-market-material`, stage 2).
5. Whether the agreed positioning is a condition of producing material, or only an input when there is one.
6. Whether material may name or show a person (a customer reference, a testimonial, an image), and on what consent; no source.
7. Where describing the product with the published language ends and publishing catalog content outside the team begins (`pt.undecided.publication-outside-the-team`, narrowed to that boundary by the fourth open register, pt4-063; a publication of catalog content itself is the team's consensus decision on row 130).
