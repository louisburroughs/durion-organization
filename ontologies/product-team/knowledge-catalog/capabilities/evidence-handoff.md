---
id: pt:catalog/capability/evidence-handoff
status: accepted
steward: pt:role/practitioner-researcher
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/evidence-handoff]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - pt:catalog/capability/rag-source-curation
  - pt:catalog/capability/research-privacy-safeguards
  - guidelines/product-ontology/04-practitioner-research.md
  - guidelines/product-ontology/06-quality.md
  - guidelines/product-ontology/README.md
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 4)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 19)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-006)
---

# Evidence handoff

The team can prepare gathered evidence, with its provenance, and hand it over as evidence. The handoff approves nothing: meaning is approved only in Meaning approval, after the team's agreement (conflict 19, B; the graph description is reworded by the knowledge steward).

## Where it sits

Knowledge acquisition & practitioner research subdomain, Product Ontology domain, Product Team (Product Team domain map). (A subdomain says where the responsibility lives; it does not act.) The evidence goes to Catalog stewardship & change control (graph relation "destination of evidence for approval"; context-map row "Knowledge acquisition & practitioner research | Catalog stewardship & change control | evidence | Evidence becomes approved knowledge only through the catalog"). Both subdomains are in the Product Ontology domain, which shares one model (shared kernel).

## Roles

- Accountable: Practitioner researcher (`pt:role/practitioner-researcher`).
- Contributing: Catalog steward (`pt:role/catalog-steward`), "intake of evidence and its provenance for the team's approval".
- In `pt:journey/existing-product-ontology-build`, stage 14, the Domain modeler is also named.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-autonomous. Provider: in-house. Reason given in the graph: "Packaging evidence with its provenance is routine preparation within set rules; the catalog's approval step is the human check on it." The Catalog steward reviews each handoff after it is made; the review is of the package and its provenance, not of the meaning, which only the catalog's approval decides.

## Starts when

- `pt:journey/existing-product-ontology-build`, stage 14 ("Gathering of evidence for unsupported rules"): evidence has been gathered, through RAG source curation or practitioner interviews and observation, for a rule found without support.
- `pt:journey/practitioner-research-round`, stage 6 ("Preparation of evidence with provenance"), after interviews and observation (stage 5).
- `pt:journey/meaning-approval`, stage 1 ("Receipt of the proposal"), where practitioner evidence proposes a new term or rule (journey trigger).

## Ends when

The gathered evidence, each piece with its provenance, is handed to Catalog stewardship & change control for the catalog to consider, and stays evidence until the catalog approves the meaning it supports (journey outcome of `pt:journey/practitioner-research-round`: "Evidence with provenance is handed to the catalog").

## Exceptions

Settled by a catalog rule, the graph or the guidelines:

- Handing evidence over approves no meaning and makes no rule: evidence becomes approved knowledge only through the catalog ([policy](../policies/evidence-becomes-knowledge-only-through-the-catalog.md); guidelines rule 2, *Established*).
- Evidence without its provenance is not handed over (graph description: "with its provenance"; guide 6, Provenance, "where the knowledge came from (RAG source, interview, decision)").
- What is handed over is the evidence drawn from the research, not the research records themselves (Product Team glossary, "Research records": "distinct from the evidence with provenance drawn from them").

Decided 7 December 2026 (steward survey):

- Evidence is handed over before the team's agreement of the model, as evidence (Product Ontology 2).
- "Attributed" means attributed to a pseudonymous research record in the RAG; the practitioner's name stays in the restricted research store and is never in the handed-over provenance (Product Ontology 4; needs agreement from `tech-knowledge-engineering`).

Decided 9 December 2026 (open register pt-006):

- Withdrawing a source never changes evidence already handed over. The withdrawal is recorded in Catalog version history as a note on the evidence's provenance ("source withdrawn on <date>") and the Catalog steward is told. Any accepted catalog entry that cites that evidence goes to Rule correctness review and changes only through the normal approval and version route, by team consensus where meaning changes. Technical's Knowledge Engineering takes part only if the source sits in the shared model registry.

Not settled (open questions):

- What the Catalog steward's review decides beyond intake (open question 3).

## Rules it depends on

- [Evidence becomes approved knowledge only through the catalog](../policies/evidence-becomes-knowledge-only-through-the-catalog.md) (Product Team, draft).
- Guidelines rule 5 (*Established*): domain agents propose; human stewards decide meaning. Rule 11 (*Proposed*): recorded provenance. Rule 13 (*Proposed*): practitioner research safeguards.
- [Research privacy safeguards](research-privacy-safeguards.md) (capability, draft) for the research records the evidence is drawn from.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/existing-product-ontology-build` | 14, Gathering of evidence for unsupported rules (with RAG source curation, Practitioner interviews and observation, Research privacy safeguards) |
| `pt:journey/initial-ontology-establishment` | 14, Approval of first meaning (with Meaning approval, Catalog version history); read for its general behaviour only |
| `pt:journey/practitioner-research-round` | 6, Preparation of evidence with provenance (with RAG source curation); read for its general behaviour only |
| `pt:journey/meaning-approval` | 1, Receipt of the proposal (with Rule proposal for stewards, Technical Team); read for its general behaviour only |
| `tech:journey/practitioner-research-method-release` | 6; not examined |

## Specification

[`../specifications/evidence-handoff.feature`](../specifications/evidence-handoff.feature)

## Contract

[`../contracts/evidence-handoff.md`](../contracts/evidence-handoff.md) (draft)

## Open questions

1. *Decided 7 December 2026 (Product Ontology 4):* provenance names a pseudonymous research record, never the practitioner. Still open: which US state privacy law applies to the restricted research store depends on where practitioners are; no law is in the RAG.
2. *Decided 9 December 2026 (open register pt-006):* the evidence stays as handed over; the withdrawal is noted in Catalog version history; entries resting on it go to Rule correctness review (see Exceptions). Still open: nothing in this entry.
3. What the Catalog steward's review after the handoff decides beyond intake, and what follows when it finds a package incomplete: no source says.
4. *Decided (Product Ontology 1):* the meaning is approved under the team's decision rights (first model by consensus); this capability only hands the evidence over.
5. *Decided (Product Ontology 2; conflict 19, B):* the handoff comes before the team's agreement of the model, as evidence only. The stages of `pt:journey/initial-ontology-establishment` stay as they are; its stage note records that the handoff hands over evidence and approves nothing, and `meaning-approval` stays after the team's agreement.
