---
id: pt:catalog/contract/rag-source-curation
status: accepted
steward: pt:role/practitioner-researcher
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/rag-source-curation
graph_nodes: [pt:capability/rag-source-curation]
sources:
  - pt:catalog/capability/rag-source-curation
  - pt:catalog/specification/rag-source-curation
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - pt:catalog/policy/reference-material-rights-not-assumed
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-006)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-057)
---

# RAG source curation: capability contract

Promises the team, and the domain agents and tooling it runs, that every source in the product's RAG is held under a confirmed licence with its provenance, accepted by a person, reviewed with the date recorded, removed when superseded or no longer licensed, and never treated as a rule. It sits in **Knowledge acquisition & practitioner research** (Product Team, Product Ontology). Written for `tech:journey/domain-agent-tooling-release`, stage 6; its general behaviour comes from the journey *Bringing a reference source into the RAG and keeping it current*. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A reference source | The material and where it comes from | External party: industry reference sources (standards, manuals, regulations), through an anti-corruption layer; or a member | no | always |
| Where evidence is short | The modeling areas the existing evidence cannot settle | Domain modeler (graph contributing role) | no | when curation starts from a modeling gap |
| The licence | What the source's licence allows, and that it has been confirmed | Practitioner researcher. *Proposed:* Open: whether Business Support's licence advice is needed for non-software material (open question 2) | no | before a source is accepted |
| The acceptance or decline | That the Practitioner researcher accepts the source as evidence, or declines it | Practitioner researcher | no | always, before a source is held |
| *Proposed.* The released agent tooling, in this journey | Tooling a team adopts, which runs domain agents that draw on the RAG | Packaging & dissemination (Technical Team). Open: no context-map row carries it to this subdomain (open question 1) | no | in `tech:journey/domain-agent-tooling-release` only; open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The RAG source, held as evidence | The source, with its provenance, licence, owner and *Proposed:* the date it was last reviewed, recorded in the RAG manifest | Knowledge acquisition & practitioner research; read by the team's members and domain agents | no |
| Evidence for the catalog | The source as evidence the catalog may consider | Catalog stewardship & change control (row "evidence"), through Evidence handoff (`pt:capability/evidence-handoff`) | no |
| A withdrawn source | That a source has been removed, and why (superseded or no longer licensed) | Knowledge acquisition & practitioner research; Catalog steward (journey stage 6) | no |

## Preconditions

1. A source is identified with where it comes from (scenario "A source is held as evidence only once a person confirms its licence and accepts it"; journey stage 1).
2. Before a source is held: its licence has been confirmed and the Practitioner researcher has accepted it (same scenario and "A source whose right to be held is not established is not held"; graph mode reason; `pt:catalog/policy/reference-material-rights-not-assumed`).
3. Before a withdrawal, or *Proposed:* a review: the source is held in the product's RAG (scenarios "Each review of a source's currency is recorded" and "A superseded or unlicensed source is withdrawn").

## Guarantees

1. Every source held is recorded in the RAG manifest with its provenance and its licence (scenario "A source is held as evidence only once a person confirms its licence and accepts it").
2. No source is held whose licence has not been confirmed (scenario "A source whose right to be held is not established is not held").
3. A source is evidence only: curation makes no rule and approves no meaning (scenario "A source in the RAG is evidence, not a rule"; `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`).
4. *Proposed.* The date of each review of a source's currency is recorded with it (scenario "Each review of a source's currency is recorded").
5. A source found superseded or no longer licensed is removed once its withdrawal is approved (scenario "A superseded or unlicensed source is withdrawn").
6. Nothing is added to or removed from the RAG, and *Proposed:* no review is recorded in it, before the Practitioner researcher approves it (graph mode and mode reason; candidate).
7. A withdrawal never changes evidence already handed over from the source; it is noted in Catalog version history as "source withdrawn on <date>" and the Catalog steward is told (scenario "A withdrawal leaves handed-over evidence as it was"; open register pt-006).

## Error behaviour

All codes are *new*, reported in the run's notes for the team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A source is looked for and is not held | `pt.not-found.rag-source-not-found` | Nothing is changed | Check which source is meant, or propose it |
| A source is to be held and its licence has not been confirmed | `pt.not-ready.rag-source-licence-not-confirmed` | It is not held (guarantee 2) | Confirm the licence, or do not use the source |
| A proposed source or withdrawal, or *Proposed:* a review, is to take effect and has not been approved | `pt.not-ready.rag-source-change-not-approved` | Nothing changes in the RAG (guarantee 6) | Take it to the Practitioner researcher |
| The Practitioner researcher declines a proposed source | `pt.declined.rag-source-not-accepted` | It is not held | Find another source, or change the proposal and propose it again |
| A source is to be used as a rule of the product | `pt.not-permitted.rag-source-is-not-a-rule` | Nothing is treated as a rule (guarantee 3) | Take the meaning to the catalog (Evidence handoff, then Meaning approval) |
| *Proposed.* A licence for non-software reference material is to be cleared and who clears it is not recorded | `pt.undecided.reference-material-licence-clearance` | The source is not held on an assumed clearance | Stop and raise the open question (open question 2) |
| *Proposed.* A review is due and no review period is set | `pt.undecided.rag-review-period` | Nothing is assumed about currency | Stop and raise the open question (open question 3) |
| A source is withdrawn and approved catalog entries rest on it | `pt.undecided.catalog-entries-on-withdrawn-source` (now points to the route of guarantee 7; id kept unchanged, decided 10 December 2026, open register 2, pt2-057) | The source is removed; evidence handed over and entries are unchanged here (guarantee 7) | Follow the route: the note in Catalog version history, then Rule correctness review of any accepted entry that cites the evidence |
| *Proposed.* Curation is asked for adopted agent tooling and what it must do is not recorded | `pt.undecided.rag-curation-for-adopted-agent-tooling` | Nothing is held or scoped on an assumption | Stop and raise the open question (open question 1) |

## Rules enforced

- `pt:catalog/policy/reference-material-rights-not-assumed`: precondition 2, guarantees 1 and 2.
- `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`: guarantee 3 and the error `pt.not-permitted.rag-source-is-not-a-rule`.

## Related capabilities

Edges within `tech:journey/domain-agent-tooling-release` only. Both are typed edges in the graphs.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/innovation-packaging` | precedes | `pt:capability/rag-source-curation` | Stage 5 before stage 6. Order only: no source says what curation receives from the package |
| `pt:capability/rag-source-curation` | parallel_with | `tech:capability/adoption-support` | Both at stage 6 with no order given |

## Links

- Capability entry: [`../capabilities/rag-source-curation.md`](../capabilities/rag-source-curation.md)
- Specification: [`../specifications/rag-source-curation.feature`](../specifications/rag-source-curation.feature)
- Rules: [`../policies/evidence-becomes-knowledge-only-through-the-catalog.md`](../policies/evidence-becomes-knowledge-only-through-the-catalog.md); [`../policies/reference-material-rights-not-assumed.md`](../policies/reference-material-rights-not-assumed.md)
- Decisions: open register pt-006 (9 December 2026) and open register 2, pt2-057 (10 December 2026).
- Cross-domain contracts it relies on: none. Evidence passes inside the Product Ontology domain (shared kernel). No row carries agent tooling, licence advice or a purchase request to or from this subdomain.

## Open questions

1. What curation does when a team adopts agent tooling, and how the tooling reaches this subdomain (entry, open question 1).
2. Who clears a licence for non-software reference material (entry, open question 2; journey gap).
3. How often a source is reviewed (entry, open question 3).
4. *Decided 9 December 2026 (open register pt-006):* guarantee 7.
5. What a licence must allow, including use by AI agents (entry, open question 5).
6. Whether a source holding personal data may be held (entry, open question 6). This contract assumes none does.
