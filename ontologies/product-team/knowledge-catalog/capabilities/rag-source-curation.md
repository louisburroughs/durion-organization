---
id: pt:catalog/capability/rag-source-curation
status: accepted
steward: pt:role/practitioner-researcher
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/rag-source-curation]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - pt:catalog/policy/reference-material-rights-not-assumed
  - guidelines/product-ontology/02-lifecycle.md
  - guidelines/product-ontology/06-quality.md
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-006)
---

# RAG source curation

The team can find, license, record and maintain the reference material held as evidence in the product's RAG (graph description, meaning unchanged).

## Where it sits

Knowledge acquisition & practitioner research subdomain, Product Ontology domain, Product Team ("RAG sources ...", Product Team domain map). (A subdomain says where the responsibility lives; it does not act.) Reference material comes from an external party, "Industry reference sources (standards, manuals, regulations)", through an anti-corruption layer (Product Team context map, External parties). Evidence passes to Catalog stewardship & change control, where alone it can become approved knowledge.

## Roles

- Accountable: Practitioner researcher (`pt:role/practitioner-researcher`).
- Contributing: Domain modeler (`pt:role/domain-modeler`), "identification of modeling areas short of evidence".
- In `tech:journey/domain-agent-tooling-release`, stage 6, the roles named are the Innovation disseminator (Technical Team) and the Domain modeler.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: "AI can find, summarise and record sources; a person must confirm the licence and accept each source as evidence."

## Starts when

- A member finds a reference source the product's ontology should draw on (trigger of the journey *Bringing a reference source into the RAG and keeping it current*), or a modeling area is short of evidence (Domain modeler's contribution).
- In `tech:journey/domain-agent-tooling-release`, stage 6 ("Adoption by a Product Team"): the team adopts released agent tooling. Guide 2, phase 6, says domain agents are given "scoped knowledge, RAG and specifications"; what curation does at adoption beyond that is not recorded (open question 1).
- A source held in the RAG comes up for review of its currency, or is found superseded or no longer licensed.

## Ends when

The source is held under a confirmed licence with its provenance, recorded in the RAG manifest, kept current, and removed when superseded or no longer licensed (outcome of the journey *Bringing a reference source into the RAG and keeping it current*). It stays evidence: it becomes approved knowledge only through the catalog.

## Exceptions

Settled by a catalog rule:

- A source whose right to be held is not established is not held ([rights to reference material are not assumed](../policies/reference-material-rights-not-assumed.md)).
- A source is never acted on as a rule of the product ([evidence becomes approved knowledge only through the catalog](../policies/evidence-becomes-knowledge-only-through-the-catalog.md)).
- The Practitioner researcher declines a proposed source: it is not recorded (graph mode reason: a person accepts each source).

Decided 9 December 2026 (open register pt-006): when a source is withdrawn, evidence already handed over from it is never changed. The withdrawal is recorded in Catalog version history as a note on the evidence's provenance ("source withdrawn on <date>") and the Catalog steward is told. Any accepted catalog entry that cites that evidence goes to Rule correctness review and changes only through the normal approval and version route. Technical's Knowledge Engineering takes part only if the source sits in the shared model registry.

Not settled (open questions):

- Who clears a licence for non-software reference material (journey gap, stage 2).
- How often a source is reviewed for currency.
- A paid source: its purchase leads to Purchasing & outside services (journey "Leads to"); no context-map row carries the request.

## Rules it depends on

- [Evidence becomes approved knowledge only through the catalog](../policies/evidence-becomes-knowledge-only-through-the-catalog.md) (Product Team, draft).
- [Rights to third-party reference material are not assumed; each source's licence is recorded](../policies/reference-material-rights-not-assumed.md) (Product Team, draft).
- Guide 6, Freshness: "when was each RAG source last reviewed?" (a quality measure, not a rule).

## Used by

- `tech:journey/domain-agent-tooling-release`, stage 6, "Adoption by a Product Team" (with Adoption support, Technical Team).
- Also, per the journey maps: the journey *Bringing a reference source into the RAG and keeping it current* (`pt:journey/rag-source-lifecycle`, stages 1, 3, 5 and 6), `pt:journey/practitioner-research-round` (stage 6), `pt:journey/research-participant-data-request` (stage 2), `pt:journey/ontology-handover-readiness` (stage 3), `pt:journey/existing-product-ontology-build` (stages 5 and 14) and `tech:journey/domain-agent-method-release` (stage 7). Written for the first; the others were read for its general behaviour only.

## Specification

[`../specifications/rag-source-curation.feature`](../specifications/rag-source-curation.feature)

## Contract

[`../contracts/rag-source-curation.md`](../contracts/rag-source-curation.md) (draft)

## Open questions

1. What RAG source curation does when a team adopts agent tooling (`tech:journey/domain-agent-tooling-release`, stage 6): whether the adopted tooling needs sources scoped for it, and who decides that scope. The journey names the capability but not what passes; no context-map row carries the packaged tooling to Knowledge acquisition & practitioner research (the row "domain agent methods" comes from Domain agent methods, not from Packaging & dissemination).
2. Who clears a licence for non-software reference material: whether Business Support's open-source licence advice and licence clearance recording cover it (journey gap, stage 2). No context-map row carries licence advice to Knowledge acquisition & practitioner research.
3. How often each source is reviewed, and whether the Technical Team's freshness measurement sets the period.
4. *Decided 9 December 2026 (open register pt-006):* see Exceptions; the route is the note in Catalog version history, then Rule correctness review.
5. What a licence must allow for a source to be held, including use by AI agents.
6. Whether a source that holds personal data (for example attributed practitioner research recorded as evidence) may be held in the RAG, and under which safeguards; see [Research privacy safeguards](research-privacy-safeguards.md).
