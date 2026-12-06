---
id: pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
status: draft
steward: TBD
version: 0.1.0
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

Draft. Not agreed until the steward approves it.

What the team gathers into its RAG, and what practitioner research finds, is evidence. It becomes the product's approved knowledge only when it is approved into the knowledge catalog; nothing else turns it into a rule.

## Statement

1. **The RAG holds evidence.** A reference source accepted into the product's RAG, and a finding from practitioner research, is evidence, not policy.
2. **Only the catalog makes it knowledge.** Evidence becomes approved knowledge only when it is approved into the catalog in Catalog stewardship & change control.
3. **No one acts on evidence as a rule.** Until then, no member and no AI agent treats it as a rule of the product.

## Where it comes from

- Product Team context map, section 1: "Knowledge acquisition & practitioner research | Catalog stewardship & change control | evidence | Evidence becomes approved knowledge only through the catalog" (`ontologies/product-team/domain-models/context-map.md`).
- Product ontology guidelines, rule 2 (*Established*): "The catalog is authoritative; RAG is evidence. Research findings never become policy on their own." Guide 3, "Evidence is not policy" (*Established*): an agent cannot act on RAG as a rule.
- Operating model (a working draft, evidence and not policy): "The RAG corpus is reference evidence; the catalog is the accepted product interpretation"; "Research findings are evidence, not automatically policy."

## Standing of this entry

Draft. A policy, not an invariant: a choice about how the team's knowledge gains authority, which a recorded decision could change. The guidelines are themselves a draft approved by no Management Team decision recorded here. It states no law.

## What this entry does not say

- Who approves meaning into the catalog: the Catalog steward alone or the team by consensus (Product Team glossary, "Approved catalog"; gap in `pt:journey/meaning-approval`, stage 4).
- What happens to an approved entry whose evidence is later withdrawn (gap in the journey *Bringing a reference source into the RAG and keeping it current*, stage 6).

## Governs

- [`../capabilities/rag-source-curation.md`](../capabilities/rag-source-curation.md)
