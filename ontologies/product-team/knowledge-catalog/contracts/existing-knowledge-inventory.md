---
id: pt:catalog/contract/existing-knowledge-inventory
status: accepted
steward: pt:role/practitioner-researcher
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/existing-knowledge-inventory
graph_nodes: [pt:capability/existing-knowledge-inventory]
sources:
  - pt:catalog/capability/existing-knowledge-inventory
  - pt:catalog/specification/existing-knowledge-inventory
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/08-how-to-build.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 4)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 15)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 17)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-080)
---

# Existing knowledge inventory: capability contract

Promises the team that every artifact its product already holds is listed with its kind, its target in the ontology, its authority, its currency and whether it is generated; that authority and currency stand only once a person confirms them; that what is not current is passed to Catalog stewardship & change control to be marked, not brought in as current; and that the inventory approves no meaning. It sits in **Knowledge acquisition & practitioner research** (Product Team, Product Ontology). Written for `pt:journey/existing-product-ontology-build`, stages 5 and 6. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The decision to build | That the team has decided by consensus to build the ontology of the product it runs | Consensus decisions & escalation (journey trigger, stage 1) | no | always |
| The existing artifacts | The product's documents, code, decision records, stories, contracts, tool artifacts and agent configuration, by where they are held | *Proposed:* Product engineering. Open: no context-map row carries them here (open question 1) | some may; such an artifact is listed by kind only (Product Ontology 4) | always |
| Technical Team drafts | Drafts produced from the product's code and stories, labelled as proposals | Technical Team (Ontology engineering methods; `tech:capability/reverse-engineer-existing-product`), at the team's request (Product Ontology 17), on the row "Labelled draft proposals from a running product's code and stories, at the team's request". *Proposed:* Each draft states that personal data was masked (guarantee 10; fifth open register, pt5-060) | no | when the team asks for them |
| The proposed ontology, for a new venture | The proposed ontology and the proposing team's findings | *Proposed:* New product & ontology proposals. Open: the row "proposed ontology" lands in Domain modeling & context mapping (open question 2) | no | in `pt:journey/initial-ontology-establishment` only |
| The target of each artifact | The concept kind and folder an artifact becomes, or "asset", or "leave where it is and link" | Domain modeler (graph contributing role) | no | always |
| Generated artifacts | Which artifacts are generated, from what source, by which generator | Product engineer (graph contributing role) | no | when an artifact is generated |
| Authority and currency | For each artifact, whether it is evidence, a proposal or accepted meaning (and who says so), and whether it is current, stale or historical, as confirmed | Catalog steward (graph contributing role; mode reason) | no | always, before the inventory is complete |
| The approval or decline | That the Practitioner researcher approves the inventory, or *Proposed:* declines it | Practitioner researcher | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The inventory | Each artifact with its kind, target, confirmed authority, confirmed currency and whether it is generated (source and generator) | Knowledge acquisition & practitioner research; read by the Domain modeler and the Catalog steward | no |
| Currency judgements | The artifacts confirmed stale or historical, to be marked as superseded or historical | Catalog stewardship & change control (graph relation; journey stage 6) | no |
| Personal-data material, by kind | The artifacts that hold personal data, listed by kind only | Research privacy safeguards (same subdomain; Product Ontology 4) | no (kind only) |
| Gaps for the steward | Conflicts between stories and code | Catalog steward, Catalog stewardship & change control (Product Ontology 17) | no |
| The approved inventory, for IP recording | That the inventory is complete, so the bundle can be recorded as Durion IP by notice | Intellectual property support, Business Support (`bss:capability/ip-recording`; Product Ontology 15), on the row "The approved inventory, for recording the bundle as Durion IP by notice" (context map, Business Support Team, from Catalog stewardship & change control) | no |

## Preconditions

1. The team has decided to build the ontology of its product, or a new venture's proposed ontology has been received (journey triggers; scenario "Every existing artifact is listed with its target, authority, currency and whether it is generated").
2. Before an artifact's authority or currency stands: the Catalog steward has confirmed it (scenario "An artifact's authority and currency stand only once a person confirms them"; graph mode reason).
3. Before the inventory is used or handed on: the Practitioner researcher has approved it (graph mode; scenario "What is not current is passed on to be marked, not brought in as current").

## Guarantees

1. Every artifact listed carries its kind, its target in the ontology, its authority, its currency and whether it is generated (scenario "Every existing artifact is listed with its target, authority, currency and whether it is generated"; graph description).
2. No artifact's authority or currency is recorded as confirmed on AI classification alone (scenario "An artifact's authority and currency stand only once a person confirms them").
3. A generated artifact is recorded with its source and generator, and the source is named as what the ontology curates (scenario "A generated artifact is recorded with its source and generator"; guide 8, step 3).
4. An artifact confirmed stale or historical is passed to Catalog stewardship & change control to be marked, and is never brought in as current (scenario "What is not current is passed on to be marked, not brought in as current").
5. The inventory approves no meaning and makes no rule: nothing in an artifact becomes approved knowledge through it (scenario "Listing an artifact as accepted meaning does not approve it into the catalog"; `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`).
6. *Proposed.* Nothing in the inventory stands before the Practitioner researcher approves it (graph mode; candidate).
7. An artifact holding personal data is listed by kind only, its content is not copied into the inventory, and it is passed to Research privacy safeguards (scenario "An artifact holding personal data is listed by kind and passed to the safeguards"; Product Ontology 4).
8. A Technical Team draft is taken in only as a labelled proposal the team has reviewed; screen and endpoint stories are recorded as evidence, and each conflict between a story and the code is listed as a gap for the Catalog steward (scenarios "Drafts from the Technical Team are labelled proposals the team reviews" and "Screen and endpoint stories become evidence and conflicts with code are gaps"; Product Ontology 17).
9. Once approved, the inventory is handed on so the bundle can be recorded as Durion IP by notice, updated whenever its origin changes (scenario "The bundle's IP notice follows the inventory"; Product Ontology 15). The recording itself is Business Support's.
10. *Proposed.* A Technical Team draft is taken in only if it states that personal data was masked before the material went to the sandbox or was reverse engineered, in the words "Drawn from artifacts recorded as masked (masking record `<id>`); no value copied; items that still looked like personal data are listed as found, not copied." A draft without the statement is not accepted (scenario "A Technical Team draft that does not state masking is not taken in"; The Board's answer C-05, fourth open register; fifth open register, pt5-060, Proposal).

## Error behaviour

All codes are *new*, reported in the run's notes for the team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* An inventory is asked for and none exists for the product | `pt.not-found.inventory-not-found` | Nothing is changed | Start the inventory, or check which product is meant |
| *Proposed.* An existing artifact cannot be read where it is held | `pt.provider-unavailable.existing-artifact-not-readable` | The artifact is listed as not yet read; nothing is assumed about it | Try again, or ask the Product engineer where it is held |
| The inventory is to be completed or handed on and an artifact's authority or currency is not confirmed | `pt.not-ready.artifact-judgement-not-confirmed` | The artifact stays unconfirmed (guarantee 2) | Take it to the Catalog steward |
| The inventory is to be used or handed on and has not been approved | `pt.not-ready.inventory-not-approved` | Nothing is handed on (guarantee 6) | Take it to the Practitioner researcher |
| *Proposed.* The Practitioner researcher declines the inventory | `pt.declined.inventory-not-accepted` | Nothing is handed on | Complete or correct it and propose it again |
| The inventory is asked to approve an artifact's meaning into the catalog | `pt.not-permitted.inventory-approves-no-meaning` | Nothing is approved (guarantee 5) | Take the meaning to the catalog (Evidence handoff, then Meaning approval) |
| A Technical Team draft is to be taken in before the team has reviewed it | `pt.not-ready.technical-draft-not-reviewed` | It stays a proposal (guarantee 8) | Review it in the team |
| *Proposed.* A Technical Team draft does not state that personal data was masked, with its masking record id | `pt.not-ready.draft-proposal-masking-not-stated` (*new*, Proposal; fifth open register, pt5-060) | The draft is not taken in (guarantee 10) | Ask the Technical Team for the masking statement |
| *Proposed.* The existing artifacts are to be received from Product engineering and no context-map row carries them | `pt.undecided.existing-artifacts-source-link` | Nothing is assumed about what is handed over | Stop and raise the open question (open question 1) |

## Rules enforced

- `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`: guarantee 5 and the error `pt.not-permitted.inventory-approves-no-meaning`.
- The Board's answer C-05 (fourth open register, 11 December 2026: personal data is masked before product material goes to a Technical sandbox or is used for reverse engineering) and the fifth open register's pt5-060: guarantee 10.

## Related capabilities

Edges within `pt:journey/existing-product-ontology-build` only. All seven are typed edges in the Product Team graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/ontology-bundle-setup` | precedes | `pt:capability/existing-knowledge-inventory` | Stage 4 before stage 5; guide 8, step 2 before step 3. Order only |
| `pt:capability/existing-knowledge-inventory` | parallel_with | `pt:capability/rag-source-curation` | Both at stage 5 with no order given |
| `pt:capability/existing-knowledge-inventory` | parallel_with | `tech:capability/reverse-engineer-existing-product` | Both at stage 5 with no order given; the drafts come only at the team's request (Product Ontology 17) |
| `pt:capability/existing-knowledge-inventory` | precedes | `bss:capability/ip-recording` | The IP notice follows the inventory (Product Ontology 15): IP recording is used at stage 6 of `pt:journey/existing-product-ontology-build`, after the inventory at stage 5 (open register pt-080) |
| `pt:capability/existing-knowledge-inventory` | triggers | `pt:capability/research-privacy-safeguards` | Personal-data material is passed to the safeguards (Product Ontology 4) |
| `pt:capability/existing-knowledge-inventory` | parallel_with | `pt:capability/catalog-version-history` | Both at stage 6; the graph sends currency judgements to Catalog stewardship, but no source says the history waits on them |
| `pt:capability/existing-knowledge-inventory` | precedes | `pt:capability/strategic-domain-modeling` | Stage 6 before stage 7; guide 8, step 3: "List every existing artifact before writing anything" |

## Links

- Capability entry: [`../capabilities/existing-knowledge-inventory.md`](../capabilities/existing-knowledge-inventory.md)
- Specification: [`../specifications/existing-knowledge-inventory.feature`](../specifications/existing-knowledge-inventory.feature)
- Rules: [`../policies/evidence-becomes-knowledge-only-through-the-catalog.md`](../policies/evidence-becomes-knowledge-only-through-the-catalog.md)
- Decisions: steward survey, Product Ontology 4, 15 and 17 (`ontologies/product-team/domain-models/decisions-steward-survey.md`).
- Cross-domain contracts it relies on: none. Currency judgements pass inside the Product Ontology domain (shared kernel). No row carries the existing artifacts from Product engineering, the proposed ontology to this subdomain, or the Technical Team's ontology methods to this subdomain.

## Open questions

1. No context-map row carries the existing artifacts from Product engineering (entry, open question 1).
2. The row "proposed ontology" lands in Domain modeling & context mapping, not here (entry, open question 2).
3. *Decided* (Product Ontology 4): guarantee 7.
4. Where the inventory is kept, for how long, and whether it is redone during the build (entry, open question 4).
5. Whether the Domain modeler's target judgement needs confirming like authority and currency (entry, open question 5).
