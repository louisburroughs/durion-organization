---
id: pt:catalog/policy/reference-material-rights-not-assumed
status: accepted
steward: pt:role/practitioner-researcher
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [pt:subdomain/knowledge-acquisition-practitioner-research, pt:capability/rag-source-curation]
rule_kind: application-policy
sources:
  - guidelines/product-ontology/README.md
  - guidelines/product-ontology/03-knowledge-authority.md
  - guidelines/product-ontology/01-structure.md
  - mgmt:rag/organizational-operating-model
---

# Rights to third-party reference material are not assumed; each source's licence is recorded

The team does not assume it has the right to hold or use third-party reference material in its RAG. Each source is recorded with its licence and provenance.

## Statement

1. **No assumed rights.** The team does not assume rights to third-party reference material.
2. **The licence is recorded.** Every source held in the product's RAG is recorded in its manifest with its provenance and its licence.
3. **Generic knowledge is reused only where authorized.**
4. **Licence advice on request.** Licence advice is an optional service of Intellectual property support, sought only on the team's request; the licence binds whether or not advice was asked (Finance other 17; Q-057, Q-129).

## Where it comes from

- Product ontology guidelines, rule 15 (*Established*): "Reuse generic knowledge only where authorized, and don't assume rights to third-party reference material." Guide 3, "Intellectual capital" (*Established*): "Don't assume rights to third-party reference material. Record its licence in `rag/manifest.yaml`."
- Guide 1, layout: `manifest.yaml`, "every source, with provenance and licence".
- Operating model (a working draft, evidence and not policy), "Change control and intellectual capital": "Reuse or share generic knowledge where authorized; do not assume rights to third-party reference material."

## Standing of this entry

A policy, not an external constraint: it records Durion's own practice. It states no copyright or licensing law of the US, Canada or anywhere else; none is in the RAG.

## What this entry does not say

- What a source's licence must permit (holding a copy, quoting, use by AI agents) for it to be held.
- What the team does when a licence ends or is found not to cover the use.

## Governs

- [`../capabilities/rag-source-curation.md`](../capabilities/rag-source-curation.md)
