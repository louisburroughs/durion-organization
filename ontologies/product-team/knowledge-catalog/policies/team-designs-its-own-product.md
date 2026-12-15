---
id: pt:catalog/policy/team-designs-its-own-product
status: accepted
steward: pt:role/product-designer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [pt:subdomain/product-design-ux, pt:capability/user-experience-design, pt:capability/accessibility-design, pt:capability/usability-testing, pt:capability/product-design-system-upkeep]
rule_kind: application-policy
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/domain-map.md
---

# The team designs its own product, using the Technical Team's design methods where they help

The user experience and interface of a product are designed by the product's own team. The Technical Team supplies design methods, reusable design systems and accessibility practice; the team adopts them where they help.

## Statement

1. **The team designs its own product.** Designing a product's user experience and interface, and keeping the product's own design system, sits in the team's **Product design & UX** subdomain.
2. **The Technical Team supplies methods, not designs.** The Technical Team supplies design methods, reusable design systems and accessibility practice, in its Design systems & UX practices subdomain. It does not design a Product Team's product.
3. **Adopted where they help.** The team uses the Technical Team's design methods and systems where they help; they are offered to the team as a published service, which the team adopts for its demonstrated value; the team needs no approval to use them or not.

## Where it comes from

- Product Team domain map, Decisions from review: "Who covers design and user experience? The team designs its own product: a new Product Development subdomain, **Product design & UX**. The Technical Team supplies design methods and reusable design systems." (`ontologies/product-team/domain-models/domain-map.md`).
- Product Team domain map, Product Development, Product design & UX: "Designing the product's user experience and interface, and keeping the product's own design system, using the Technical Team's design methods where they help".
- Technical Team domain map, Design systems & UX practices: "Design methods, reusable design systems and accessibility practice that teams can adopt. Each Product Team designs its own product." and Decisions from review, "Who covers design and user experience?" (`ontologies/technical/domain-models/domain-map.md`).
- Product Team context map, Between domains: "Technical Team → Product Development and Product Ontology | Open host service | Methods, tooling and reusable assets, adopted by demonstrated value."; Technical Team row "Product design & UX | design methods & systems | Into the Product Team".

## Standing of this entry

A policy, not an invariant: a choice about where a responsibility sits, which a recorded decision could change. The domain maps cited are themselves `status: draft`. It states no law.

## What this entry does not say

- Which accessibility requirements bind a product. That depends on the product's customers and where they are (US states, and Canadian provinces if the product sells there) and is not decided (journey map, *Keeping the product's design system and accessibility current*, stage 3, gap). No law is stated here.
- Whether an approved standard will ever make a Technical Team design system mandatory. Approved standards are constraints a team accepts as they are; none on design is written.
- Who approves a design inside the team (the graph's candidate roles only).

## Governs

- [`../capabilities/user-experience-design.md`](../capabilities/user-experience-design.md)
- [`../capabilities/accessibility-design.md`](../capabilities/accessibility-design.md)
- [`../capabilities/usability-testing.md`](../capabilities/usability-testing.md)
- [`../capabilities/product-design-system-upkeep.md`](../capabilities/product-design-system-upkeep.md)
