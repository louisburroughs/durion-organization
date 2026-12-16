---
id: pt:catalog/contract/evidence-handoff
status: accepted
steward: pt:role/practitioner-researcher
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/evidence-handoff
graph_nodes: [pt:capability/evidence-handoff]
sources:
  - pt:catalog/capability/evidence-handoff
  - pt:catalog/specification/evidence-handoff
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - pt:catalog/contract/rag-source-curation
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/04-practitioner-research.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 4)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-006)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-057)
---

# Evidence handoff: capability contract

Promises Catalog stewardship & change control that the evidence it receives from Knowledge acquisition & practitioner research comes with the provenance of each piece, that what it receives is evidence and not the research records it was drawn from, that the handoff approves no meaning, and that each handoff is reviewed by the Catalog steward after it is made. It sits in **Knowledge acquisition & practitioner research** (Product Team, Product Ontology). Written for `pt:journey/existing-product-ontology-build`, stage 14. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A held RAG source | A source accepted as evidence, with its provenance and licence | RAG source curation (`pt:catalog/contract/rag-source-curation`, output "Evidence for the catalog") | no | when the evidence is a reference source |
| Research findings | Findings from practitioner interviews and observation, recorded as evidence (guide 4, *Established*: "attributed evidence") | Practitioner interviews and observation, in this subdomain | no name: attributed to a pseudonymous research record (Product Ontology 4) | when the evidence comes from practitioner research |
| What the evidence is for | The rule, term or gap the evidence bears on (journey stage 14: "unsupported rules") | Domain modeler (journey stage 14); or the proposal received in `pt:journey/meaning-approval` | no | always |
| Provenance | Where each piece of evidence came from (RAG source, interview, decision; guide 6); for practitioner evidence, a pseudonymous research record in the RAG | Practitioner researcher | no name (Product Ontology 4) | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The evidence package | The gathered evidence, each piece with its provenance, linked to what it is for | Catalog stewardship & change control (row "evidence"); Catalog steward | no name (Product Ontology 4) |
| *Proposed.* The review afterwards | That the Catalog steward has reviewed the handoff, and when | Knowledge acquisition & practitioner research; Practitioner researcher | no |

## Preconditions

1. The evidence is held: a RAG source accepted through RAG source curation, or research findings recorded from practitioner interviews and observation (scenario "Gathered evidence is handed to the catalog with its provenance"; journey stage 14).
2. Where each piece of evidence came from is known (scenario "Evidence whose provenance is not known is not handed over"; graph description).

## Guarantees

1. Every piece of evidence handed over carries its provenance (scenario "Gathered evidence is handed to the catalog with its provenance").
2. A piece of evidence whose provenance is not known is not handed over, and *Proposed:* the Practitioner researcher is told what is missing (scenario "Evidence whose provenance is not known is not handed over").
3. The handoff approves no meaning and makes no rule; what is handed over is evidence only (scenario "Handing evidence over approves no meaning"; `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`).
4. The research records the evidence was drawn from are not handed over; they stay in Knowledge acquisition & practitioner research (scenario "What is handed over is the evidence, not the research records"; glossary "Research records").
5. *Proposed.* Each handoff is reviewed by the Catalog steward after it is made, and the review is recorded with it; the review never approves meaning (scenario "Each handoff is reviewed by the Catalog steward after it is made"; graph mode reason).
6. Evidence may be handed over before the team has agreed the model or approved first meaning, and is handed over as evidence (scenario "Evidence is handed over before the team has agreed the model"; Product Ontology 2).
7. The provenance of practitioner evidence names a pseudonymous research record in the RAG, never the practitioner; the name stays in the restricted research store (scenario "Practitioner evidence is attributed to a pseudonymous research record"; Product Ontology 4).
8. Withdrawing a source never changes evidence already handed over; the withdrawal is noted in Catalog version history and the Catalog steward is told; accepted entries citing the evidence go to Rule correctness review (scenario "Evidence handed over stays as it was when its source is withdrawn"; open register pt-006).

## Error behaviour

All codes are *new* except `pt.not-found.rag-source-not-found` and `pt.undecided.catalog-entries-on-withdrawn-source`, which are in the team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The RAG source named as evidence is not held | `pt.not-found.rag-source-not-found` | Nothing is handed over for it | Check which source is meant, or have it curated first |
| A piece of evidence has no known provenance | `pt.not-ready.evidence-provenance-missing` | It is not handed over (guarantee 2) | Find where it came from, then prepare it again |
| *Proposed.* An evidence package is looked for and none was handed over | `pt.not-found.evidence-package-not-found` | Nothing is changed | Check which package or which rule is meant |
| The handoff is asked to approve the meaning the evidence supports | `pt.not-permitted.evidence-handoff-approves-no-meaning` | Nothing is approved (guarantee 3) | Take the meaning to Meaning approval |
| The provenance of practitioner evidence would name a practitioner | `pt.not-permitted.practitioner-named-in-provenance` | The practitioner is not named in what is handed over (guarantee 7) | Replace the name with the pseudonymous research record |
| Evidence already handed over rests on a source later withdrawn | `pt.undecided.catalog-entries-on-withdrawn-source` (now points to the route of guarantee 8; id kept unchanged, decided 10 December 2026, open register 2, pt2-057) | The package is unchanged (guarantee 8) | Follow the route: the note in Catalog version history, then Rule correctness review of any accepted entry that cites the evidence |

## Rules enforced

- `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`: guarantee 3 and the error `pt.not-permitted.evidence-handoff-approves-no-meaning`.

## Related capabilities

Edges within `pt:journey/existing-product-ontology-build` only. All four are typed edges in the Product Team graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/rag-source-curation` | precedes | `pt:capability/evidence-handoff` | A source is held before it is handed over (precondition 1); RAG source curation's contract names Evidence handoff as the way its evidence reaches the catalog. Order only: the handoff also takes research findings, so neither source alone makes precondition 1 true |
| `pt:capability/practitioner-interviews-and-observation` | precedes | `pt:capability/evidence-handoff` | Interviews and observation (stage 5) before preparation of evidence (stage 6) in `pt:journey/practitioner-research-round`; both at stage 14 here |
| `pt:capability/evidence-handoff` | parallel_with | `pt:capability/research-privacy-safeguards` | Both at stage 14 with no order given |
| `pt:capability/evidence-handoff` | precedes | `pt:capability/meaning-approval` | Stage 14 before stage 16; stage 1 before stage 4 in `pt:journey/meaning-approval` |

## Links

- Capability entry: [`../capabilities/evidence-handoff.md`](../capabilities/evidence-handoff.md)
- Specification: [`../specifications/evidence-handoff.feature`](../specifications/evidence-handoff.feature)
- Rules: [`../policies/evidence-becomes-knowledge-only-through-the-catalog.md`](../policies/evidence-becomes-knowledge-only-through-the-catalog.md)
- Decisions: steward survey, Product Ontology 2 and 4 (`ontologies/product-team/domain-models/decisions-steward-survey.md`).
- Cross-domain contracts it relies on: none. The row "evidence" runs between two subdomains of the Product Ontology domain (shared kernel), so no cross-domain contract is written.

## Open questions

1. *Decided* (Product Ontology 4): guarantee 7. Whether a pseudonymous reference is personal data under the applicable US state law is not in the RAG.
2. *Decided 9 December 2026 (open register pt-006):* guarantee 8.
3. What the Catalog steward's review afterwards decides, and what follows an incomplete package (entry, open question 3).
4. *Decided* (Product Ontology 1); outside this contract.
5. *Decided* (Product Ontology 2): guarantee 6.
