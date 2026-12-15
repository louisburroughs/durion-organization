---
id: pt:catalog/policy/team-records-the-components-its-product-ships
status: accepted
steward: pt:role/product-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [pt:capability/shipped-component-inventory, pt:subdomain/product-engineering]
rule_kind: application-policy
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/technical/domain-models/domain-map.md
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
---

# The team records the third-party and open-source components its product ships, with the Technical Team's tooling

The record of what a product ships is the Product Team's own. The tooling comes from the Technical Team; no other record stands in for it.

## Statement

1. **The team records it.** Each Product Team records the third-party and open-source components its own product ships, including the AI models it depends on (Finance other 18).
2. **With the Technical Team's tooling.** It does so using tooling from the Technical Team.
3. **Not the Technical Team's register.** The Technical Team keeps a register of what it has recommended and who adopted it; that register is not the record of what a product ships, and this record is not that register.

## Where it comes from

- Product Team domain map, Decisions from review: "Who records the third-party and open-source components the product ships? **The Product Team**, using tooling from the Technical Team." (`ontologies/product-team/domain-models/domain-map.md`).
- Management domain map, Decisions from review: "Who records which third-party and open-source components each product ships? Each **Product Team**, for its own product, using tooling from the Technical Team. The Technical Team keeps a register of what it has recommended and who adopted it." The Technical domain map records the same decision.
- Statement 3: the Technical Team's side, [`tech:catalog/policy/one-register-of-recommendations-and-adoptions`](../../../technical/knowledge-catalog/policies/one-register-of-recommendations-and-adoptions.md), point 3.
- The graph places it as the candidate capability `pt:capability/shipped-component-inventory` in Product engineering (`props.basis: map`).

## Standing of this entry

A policy, not an invariant: a choice about where a responsibility sits, which a recorded decision could change. The domain maps cited are themselves `status: draft`. It states no law.

## What this entry does not say

- Which tooling the Technical Team supplies, and on which context-map row it reaches the team (the rows into the Product Team name "pipeline tooling, CI checks" for DevOps and "packaged reusable assets" for Product engineering; none names the inventory tooling).
- Who outside the team may read the record beyond the two context-map rows that carry it out to Business Support and to the Technical Team.
- Whether the record shows a component's licence clearance, and how it relates to the clearance records kept in Business Support and the Technical Team.
- How long the record is kept: the retention schedule sets no period.
- Any law on disclosing the components a product ships (US or Canada): none is in the RAG.

## Governs

- [`../capabilities/shipped-component-inventory.md`](../capabilities/shipped-component-inventory.md)
