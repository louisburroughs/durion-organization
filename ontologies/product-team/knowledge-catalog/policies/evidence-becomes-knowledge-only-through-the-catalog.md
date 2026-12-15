---
id: pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
status: accepted
steward: pt:role/practitioner-researcher
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [pt:subdomain/knowledge-acquisition-practitioner-research, pt:subdomain/catalog-stewardship-change-control, pt:capability/rag-source-curation]
rule_kind: application-policy
sources:
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - guidelines/product-ontology/README.md
  - guidelines/product-ontology/03-knowledge-authority.md
  - mgmt:rag/organizational-operating-model
---

# Evidence becomes approved knowledge only through the catalog

What the team gathers into its RAG, and what practitioner research finds, is evidence. It becomes the product's approved knowledge only when it is approved into the knowledge catalog; nothing else turns it into a rule.

## Statement

1. **The RAG holds evidence.** A reference source accepted into the product's RAG, and a finding from practitioner research, is evidence, not policy.
2. **Only the catalog makes it knowledge.** Evidence becomes approved knowledge only when it is approved into the catalog in Catalog stewardship & change control.
3. **No one acts on evidence as a rule.** Until then, no member and no AI agent treats it as a rule of the product.

## Where it comes from

- Product Team context map, section 1: "Knowledge acquisition & practitioner research | Catalog stewardship & change control | evidence | Evidence becomes approved knowledge only through the catalog" (`ontologies/product-team/domain-models/context-map.md`).
- Product ontology guidelines, rule 2 (*Established*): "The catalog is authoritative; RAG is evidence. Research findings never become policy on their own." Guide 3, "Evidence is not policy" (*Established*): an agent cannot act on RAG as a rule.
- Operating model (a working draft, evidence and not policy): "The RAG corpus is reference evidence; the catalog is the accepted product interpretation"; "Research findings are evidence, not automatically policy."
- FINAL-SET pt-006: a withdrawn source never changes evidence already handed over; the withdrawal is noted in Catalog version history and entries citing it go to rule correctness review.

## Standing of this entry

A policy, not an invariant: a choice about how the team's knowledge gains authority, which a recorded decision could change. The guidelines are themselves a draft approved by no Management Team decision recorded here. It states no law.

## Governs

- [`../capabilities/rag-source-curation.md`](../capabilities/rag-source-curation.md)
