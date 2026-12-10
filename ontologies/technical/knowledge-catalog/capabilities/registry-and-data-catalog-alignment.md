---
id: tech:catalog/capability/registry-and-data-catalog-alignment
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/registry-and-data-catalog-alignment]
sources:
  - ontologies/technical/domain-models/domain-map.md (Knowledge Engineering, Shared semantic model registry; Decisions from review "Who governs shared semantic models?")
  - ontologies/technical/domain-models/context-map.md (Business Support Team, "Shared semantic model registry | data catalog, stewardship | Two-way"; external parties, "Specification bodies OpenAPI · MCP · OKF | Shared semantic model registry | knowledge formats | Into the Technical Team")
  - ontologies/business-support/domain-models/context-map.md (Technical Team, "Data governance & stewardship | data catalog, stewardship | Two-way")
  - ontologies/business-support/domain-models/journey-map.md (Bringing a business data asset under governance, stages 2 to 4)
  - ontologies/technical/domain-models/journey-map.md (Aligning the registry with the data catalog, stages 1 to 3; Registering a shared semantic model, stage 4)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, mode, mode reason and roles; none agreed)
  - bss:catalog/capability/data-catalog-maintenance
  - bss:catalog/contract/data-catalog-maintenance
  - bss:catalog/policy/data-catalog-leaves-product-ontologies-with-their-teams
  - tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them
  - tech:catalog/capability/semantic-model-registration
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 5)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 17)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-056)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-052)
---

# Registry and data catalog alignment

Keeping the shared semantic model registry's entries and knowledge formats in step with Business Support's data catalog and stewardship (graph description).

## Where it sits

Subdomain **Shared semantic model registry**, in the Technical Team's **Knowledge Engineering** domain. The subdomain says where the responsibility sits; it does not act. The data catalog itself is kept in Business Support's **Data governance & stewardship** (Data catalog maintenance, candidate), and the graph relates this capability to that subdomain: "exchange of data catalog and stewardship".

What crosses is recorded in both teams' context maps, worded the same:

- Technical context map, Business Support Team: "Shared semantic model registry | data catalog, stewardship | Two-way".
- Business Support context map, Technical Team: "Data governance & stewardship | data catalog, stewardship | Two-way".

The registry's knowledge formats also come from outside: "Specification bodies OpenAPI · MCP · OKF | Shared semantic model registry | knowledge formats | Into the Technical Team" (Technical context map, external parties; through an anti-corruption layer, by the context-map design rules).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Semantic registry curator (`tech:role/semantic-registry-curator`).
- **Contributing:** Ontology methodologist (`tech:role/ontology-methodologist`): "Knowledge formats of the graph and catalog method".
- On the data catalog side, the journeys name the Data steward (`bss:role/data-steward`) (`bss:journey/business-data-asset-onboarding`, stage 4; `tech:journey/registry-data-catalog-alignment`, stages 1 and 3).

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**, with **deterministic** as a secondary mode; provider **in-house**. Reason given there: "Format comparison is automatable and AI can propose alignments; changes touch another team's catalog, so a role holder approves each one." Here the comparison is a query anyone in the stage may run; every proposed alignment stands only once the Semantic registry curator approves it, before it has any effect.

## Starts when

- In this journey: a business data asset has an owner, a steward and a classification (stages 2 and 3) and reaches stage 4, "Catalog entry and alignment with the semantic model registry", where the data catalog records it and, where a model was offered for it, the registry records that model (`bss:journey/business-data-asset-onboarding`).
- In its home journey: "A review point is reached, or either the registry or the data catalog changes" (`tech:journey/registry-data-catalog-alignment`, trigger). The review points are not recorded.
- A data asset is retired in the data catalog: the retirement triggers a comparison (Knowledge Engineering 5; `bss:journey/business-data-asset-onboarding`, stage 7).

## Ends when

*Proposed* boundary, from the home journey's outcome and not from a decision: "Registry entries and data catalog entries agree, and differences are resolved or listed" (`tech:journey/registry-data-catalog-alignment`). For this journey: the registry entry for the asset's model and the asset's data catalog entry have been compared, each approved alignment of the registry side is recorded, and every other difference is listed for the Data steward and the Semantic registry curator.

## Exceptions

Settled by a domain map, a context map or a catalog rule:

- **The data catalog is Business Support's.** Alignment makes and changes no data catalog entry; the catalog is kept in Data governance & stewardship (Data catalog maintenance), and between domains only agreed messages cross (context-map design rules). A difference on the catalog side is listed, not fixed here.
- **The model is the governing team's.** Alignment changes the registry's record of a model, never the model's meaning; a difference that would need the model changed goes to its governing team ([policy](../policies/shared-semantic-models-are-governed-by-the-team-that-built-them.md), point 1).
- **No product ontology moves.** Neither the catalog nor the registry takes over a product ontology ([Business Support policy](../../../business-support/knowledge-catalog/policies/data-catalog-leaves-product-ontologies-with-their-teams.md)).
- **Approval before effect.** No proposed alignment changes anything until the Semantic registry curator approves it (graph mode, candidate).
- **Neither side changes the other automatically.** When the registry and the data catalog disagree, neither the Shared semantic model registry nor the data catalog changes the other automatically: a comparison lists the difference, and the model's governing team is told. A data asset's retirement in the data catalog triggers that comparison (decided 7 December 2026, Technical survey decisions, Knowledge Engineering 5).
- **One owning record per fact.** The data catalog in Data governance & stewardship owns business data assets; the Shared semantic model registry owns models and lists data assets only by reference to the data catalog. When the two disagree, the owner's side changes, and the Data steward role approves changes on the catalog side (decided 7 December 2026, Business Support survey decisions, Data Management & Security 17). Alignment therefore corrects a data asset reference in the registry to follow the catalog, and lists any difference about a business data asset for the catalog side rather than recording the asset in the registry.
- **The Data steward's scope.** The Data steward approves a catalog change that settles a disagreement between two records, or changes an asset's owner, classification or meaning (`bss-078`); routine catalog entries are recorded without prior approval and sampled afterwards (decided 10 December 2026, open-register-2 `FINAL-SET.md` tech2-052).
- **No storage format; shared fields.** The contracts set no storage format. The data catalog exposes asset id, label, meaning, location, owning subdomain, classification, personal-data marking and status; the registry exposes identifier, label, meaning, owning side, data asset reference and status; the comparison uses the fields both share (identifier, label, meaning, owner, status) (decided 10 December 2026, open-register-2 `FINAL-SET.md` tech2-052).

Not settled; each is an open question:

- What is aligned for an asset with no registered model (Open questions 4).

## Rules it depends on

- [Shared semantic models are governed by the team that built them](../policies/shared-semantic-models-are-governed-by-the-team-that-built-them.md) (Technical Team, draft).
- [The data catalog leaves product ontologies with their teams](../../../business-support/knowledge-catalog/policies/data-catalog-leaves-product-ontologies-with-their-teams.md) (Business Support, draft).
- Context-map design rules: between domains only agreed messages cross; external parties connect through an anti-corruption layer. Recorded; no catalog entry.
- No law is stated here.

## Used by

- `bss:journey/business-data-asset-onboarding`, "Bringing a business data asset under governance", stage 4, Catalog entry and alignment with the semantic model registry. The specification and contract are written for this journey.
- Its home journey is `tech:journey/registry-data-catalog-alignment` (stages 1 and 3). Also `tech:journey/shared-model-registration` (stage 4); that use is outside this entry.

## Specification

[`../specifications/registry-and-data-catalog-alignment.feature`](../specifications/registry-and-data-catalog-alignment.feature)

## Contract

[`../contracts/registry-and-data-catalog-alignment.md`](../contracts/registry-and-data-catalog-alignment.md) (draft). Cross-domain contract for the row "data catalog, stewardship": [`../contracts/data-governance-stewardship-to-shared-semantic-model-registry-data-catalog-stewardship.md`](../contracts/data-governance-stewardship-to-shared-semantic-model-registry-data-catalog-stewardship.md) (draft; Open questions 5).

## Personal data

None intended. Alignment compares entries that describe assets and models; where a catalog entry is marked as holding personal data, the marking names a kind of data, not a person (`bss:catalog/contract/data-catalog-maintenance`, Inputs). No value of any data asset is read.

## Open questions

1. **Which side changes on a disagreement.** Decided 7 December 2026 (Knowledge Engineering 5): neither side automatically; the difference is listed and the model's governing team is told (Exceptions). Decided 9 December 2026 (`FINAL-SET.md` tech-056): the governing team's notice and the retirement notice land in Domain modeling & context mapping on the Product Team side over the existing two-way "shared model registry" row, as an output of this capability, and a change to the catalog goes through Catalog stewardship & change control as usual.
2. **Knowledge formats.** Decided 10 December 2026 (open-register-2 `FINAL-SET.md` tech2-052): no storage format is set; the comparison uses the fields both sides share (Exceptions). `bss.undecided.data-catalog-format` is no longer cited here.
3. **The Data steward's part.** The graph mode reason says "a role holder approves each one"; the accountable role is the Semantic registry curator. Decided 7 December 2026 (Data Management & Security 17): the Data steward approves changes on the catalog side, and the registry's side follows the owning record. Decided 10 December 2026 (open-register-2 `FINAL-SET.md` tech2-052, by `bss-078`): that approval covers only a catalog change that settles a disagreement between two records, or changes an asset's owner, classification or meaning (Exceptions).
4. **Assets with no registered model.** Whether stage 4 aligns anything for a business data asset that has no model in the registry (Semantic model registration, open question 1).
5. **The cross-domain contract** for the two-way row "data catalog, stewardship" is written (draft; decided 9 December 2026, `FINAL-SET.md` tech-056: Business Support Data governance & stewardship to `tech:subdomain/shared-semantic-model-registry`, message "Data asset retired"): [`../contracts/data-governance-stewardship-to-shared-semantic-model-registry-data-catalog-stewardship.md`](../contracts/data-governance-stewardship-to-shared-semantic-model-registry-data-catalog-stewardship.md). Which side owns which part is decided (Data Management & Security 17: the catalog owns business data assets, the registry owns models and refers to data assets); what each side exposes is decided (open-register-2 tech2-052) and the event ids are named on the Technical side (open-register-2 tech2-051); how licence and decision records are held is not recorded (licence and decision records need agreement from `bss-legal`, `tech-architecture-standards` and this domain) (`bss:catalog/contract/data-catalog-maintenance`, open question 5). Needs agreement from `bss-data-management-security`.
6. **Review points** of the home journey's cycle are not recorded.
7. **Role question, parked:** who holds the Semantic registry curator role belongs in the Management domain map's open questions.
