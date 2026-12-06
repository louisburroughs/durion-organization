---
id: pt:catalog/policy/catalog-updated-before-behavior-changes
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [pt:subdomain/catalog-stewardship-change-control, pt:capability/catalog-change-control]
rule_kind: application-policy
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - guidelines/product-ontology/README.md
  - guidelines/product-ontology/03-knowledge-authority.md
  - mgmt:rag/organizational-operating-model
---

# The catalog is updated before the product's behaviour changes

Draft. Not agreed until the steward approves it.

A change to the product's business meaning is made in the catalog first. Contracts, tests, code and tool metadata follow it; the product's behaviour never changes ahead of its catalog.

## Statement

1. **Catalog first.** When the product's business meaning needs to change, the catalog is updated before the product's behaviour changes.
2. **In this order.** Consult the catalog; resolve and approve the rule; update the catalog; trace the affected capabilities through the knowledge graph; then update the specifications, contracts, tests, code and affected tool metadata.
3. **Meaning, not every fix.** It applies to changes of business meaning. An ordinary implementation fix needs no new domain rule.

## Where it comes from

- Product Team domain map, Product Ontology, Catalog stewardship & change control: "The authoritative catalog: approving meaning, updating it before behavior changes, and tracing the impact." (`ontologies/product-team/domain-models/domain-map.md`).
- Product Team context map, section 1: "Catalog stewardship & change control | Contracts & MCP tool catalog | rules to enforce | Contracts make catalog rules enforceable"; "Contracts & MCP tool catalog | Product engineering | contracts, MCP catalog | Code is built to the contracts".
- Product ontology guidelines, rule 3 (*Established*): "Update the catalog before changing business behavior." Guide 3, "Change control" (*Established*): statements 2 and 3.
- Operating model (a working draft, evidence and not policy): "Update the catalog before changing business behavior"; "Knowledge-first change control applies to changes in business meaning; ordinary implementation fixes need not invent a new domain rule."

## Standing of this entry

Draft. A policy, not an invariant: a practice Durion has chosen, which a recorded decision could change. It states no law.

## What this entry does not say

- Who approves a change of meaning: the Catalog steward alone or the team by consensus (Product Team glossary, "Approved catalog").
- What follows when the validation tooling finds a fault in an update.
- Where the line falls between a change of meaning and an ordinary implementation fix in a given case.

## Governs

- [`../capabilities/catalog-change-control.md`](../capabilities/catalog-change-control.md)
- [`../capabilities/contract-definition.md`](../capabilities/contract-definition.md)
