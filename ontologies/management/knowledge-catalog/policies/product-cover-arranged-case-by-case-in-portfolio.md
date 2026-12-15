---
id: mgmt:catalog/policy/product-cover-arranged-case-by-case-in-portfolio
status: accepted
steward: mgmt:role/portfolio-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/product-cover-arrangement, mgmt:subdomain/product-portfolio-management]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md (Strategy & Governance, Product portfolio management; Decisions from review, "Who keeps a product running when its Product Team cannot?" and "Which Management subdomain arranges cover for a product whose team cannot run it?")
  - ontologies/product-team/domain-models/domain-map.md (Decisions from review, "What is reserved to the Management Team in an emergency?")
  - ontologies/management/domain-models/context-map.md (section 3, Product Teams and Product portfolio management, "Cover for a product whose team cannot run it")
  - ontologies/product-team/domain-models/context-map.md (section 4, Management Team, Product succession & continuity)
---

# Cover for a product whose team cannot run it is arranged case by case in Product portfolio management

When a Product Team cannot run its product, the Management Team arranges cover, case by case, from whoever is available. Arranging it sits in Product portfolio management.

1. **The Management Team arranges cover** for a product whose Product Team cannot run it.[^1] The Product Team domain map lists it among what is reserved to the Management Team in an emergency.[^2]
2. **Case by case, from whoever is available.** There is no standing operator.[^1]
3. **The Technical Team still runs nothing in production.** Cover does not make the Technical Team the product's operator.[^1] A Technical Team member covers only by joining the team (S&G 11).
4. **It sits in Product portfolio management.**[^3]
5. **The cover goes out to the team.** The context maps carry "Cover for a product whose team cannot run it" from Product portfolio management to the Product Team's Product succession & continuity.[^4]

## Classification

`application-policy`: a choice about where a responsibility sits and how it is met, changeable by decision. It is not an invariant and rests on no outside law.

## Governs

- [Product cover arrangement](../capabilities/product-cover-arrangement.md)

## Open questions

- What "cannot run its product" means, and who reports it when no member of the team is available (gap at stage 1 of `mgmt:journey/product-cover-arrangement`).
- Whether arranging cover is reserved only in an emergency (Product Team domain map) or also outside one (Management domain map, which names no emergency); and whether it waits for Enterprise risk's decision on whether the situation is a declared emergency (stage 2 of the same journey).
- Where the people who step in may come from (inside Durion only, or outside), and on what terms.

[^1]: `ontologies/management/domain-models/domain-map.md`, Decisions from review: "Who keeps a product running when its Product Team cannot? The Management Team arranges cover case by case from whoever is available. There is no standing operator, and the Technical Team still runs nothing in production."
[^2]: `ontologies/product-team/domain-models/domain-map.md`, Decisions from review, "What is reserved to the Management Team in an emergency?": "... and arranging cover when the team cannot run its product."
[^3]: `ontologies/management/domain-models/domain-map.md`, Decisions from review: "Which Management subdomain arranges cover for a product whose team cannot run it? Product portfolio management."; Product portfolio management row: "arranging cover for a product whose team cannot run it".
[^4]: `ontologies/management/domain-models/context-map.md`, section 3: Product Teams | Product portfolio management | Cover for a product whose team cannot run it | Out to the team. `ontologies/product-team/domain-models/context-map.md`, section 4: Product succession & continuity | Cover for a product whose team cannot run it | Into the Product Team.
