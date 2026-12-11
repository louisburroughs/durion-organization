---
id: tech:catalog/capability/semantic-model-registration
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/semantic-model-registration]
sources:
  - ontologies/technical/domain-models/domain-map.md (Knowledge Engineering, Shared semantic model registry; Decisions from review "Who governs shared semantic models?" and "How many registers does the Technical Team keep of what it has recommended and who adopted it?")
  - ontologies/technical/domain-models/context-map.md (Product Teams, "Shared semantic model registry | shared model registry; originating team governs | Two-way"; Business Support Team, "Shared semantic model registry | data catalog, stewardship | Two-way"; section 1, "Ontology engineering methods | Shared semantic model registry | modeling method")
  - ontologies/product-team/domain-models/context-map.md (Technical Team, "Domain modeling & context mapping | shared model registry; originating team governs | Two-way")
  - ontologies/business-support/domain-models/journey-map.md (Bringing a business data asset under governance, stages 1 and 4)
  - ontologies/technical/domain-models/journey-map.md (Registering a shared semantic model, stage 3 and outcome; Handling a faulty or withdrawn shared model, stage 5; Releasing a new version of a shared model, stage 2; Re-homing a shared model whose governing team changes, stage 4)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, mode, mode reason and roles; none agreed)
  - pt:catalog/contract/shared-model-registration
  - tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 17)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 16)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-076)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-043.9, pt3-043.10, pt3-043.11, pt3-045 ontology-bundle-setup open question 6; R2-4.9)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-33)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-063, pt4-064)
---

# Semantic model registration

Recording reusable semantic models and domain knowledge in the shared semantic model registry, each with the team that built and governs it (graph description).

## Where it sits

Subdomain **Shared semantic model registry**, in the Technical Team's **Knowledge Engineering** domain: "The team that built a model governs it; the Technical Team keeps the registry and helps others adopt it" (Technical domain map). The subdomain says where the responsibility sits; it does not act. In the same subdomain, keeping the registry in step with Business Support's data catalog sits in Registry and data catalog alignment, and helping teams adopt a registered model in Shared model adoption support (candidates).

The graph relates the capability to the Product Team's Product Ontology domain ("contribution and governance of the Product Team's own models") and to Ontology engineering methods ("source of the modeling method"; context-map row "Ontology engineering methods | Shared semantic model registry | modeling method | Shared models are built and registered with the same method").

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Semantic registry curator (`tech:role/semantic-registry-curator`): "keeping the shared semantic model registry usable and ... helping teams adopt compatible models, without governing the models themselves".
- **Contributing:** Ontology methodologist (`tech:role/ontology-methodologist`): "Modeling method behind registered models".
- On the offering side, the journeys name the Domain modeler (`pt:role/domain-modeler`) of the building team (`bss:journey/business-data-asset-onboarding`, stage 1; `tech:journey/shared-model-registration`, stage 1).

## How it is done

Candidate, from the graph: mode **deterministic**, with **AI-led and human-approved** as a secondary mode; provider **in-house**. Reason given there: "Recording a model with its governing team is rule-driven record keeping; a role checks an entry only where its description is unclear." What makes a description unclear is not recorded (Open questions 3), so no entry is handed to a person on an assumed rule.

## Starts when

- A team offers a model it built for reuse, naming itself as the governing team (`pt:catalog/contract/shared-model-registration`, output "A model offered for registration"; `tech:journey/shared-model-registration`, stage 1).
- In this journey: a business data asset declared at stage 1, where the declaration includes a model offered through Shared model registration (Product Team), reaches stage 4, "Catalog entry and alignment with the semantic model registry" (`bss:journey/business-data-asset-onboarding`). Whether a business data asset with no model offered is registered at all is open (Open questions 1).

## Ends when

*Proposed* boundary, drawn from the candidate journey outcome and not from a decision: the model is in the registry with its governing team, version and scope of meaning ("The model is in the registry with its governing team, version, scope of meaning and adoption documentation", outcome of `tech:journey/shared-model-registration`; adoption documentation sits in Packaging & dissemination at stage 5 of that journey, not here), and the registry entry is available to other teams through the row "shared model registry; originating team governs".

## Exceptions

Settled by a domain map, a context map or a catalog rule:

- **The building team governs.** A model is recorded with the team that built it as its governing team; registration moves no governance to the Technical Team, and the registry never changes, corrects or withdraws a model it did not build ([policy](../policies/shared-semantic-models-are-governed-by-the-team-that-built-them.md), points 1 and 2; Technical domain map, Decisions from review).
- **Registration takes over no ontology.** The offering team stays accountable for its own ontology; registration changes nothing in it ([policy](../policies/product-teams-stay-accountable-for-their-ontologies.md)).
- **A separate record.** A shared semantic model is never entered in the recommendation and adoption register ([policy](../policies/one-register-of-recommendations-and-adoptions.md), point 2).
- **Not the data catalog.** Recording a model in the registry is not a catalog entry for the business data asset; the data catalog is kept in Business Support's Data governance & stewardship (Data catalog maintenance), and between domains only agreed messages cross (context-map design rules).
- **Models owned here, data assets by reference.** The registry owns models and lists data assets only by reference; the data catalog owns business data assets, and on a difference the owner's side changes (decided 7 December 2026, Business Support survey decisions, Data Management & Security 17). Registration records no business data asset of its own.
- **A retiring product's harvested ontology is an offer, not an obligation.** In `pt:journey/product-retirement`, at its harvest stage, the typed edge `pt:capability/innovation-sharing` `triggers` this capability is read as an offer to register: the team that built the model decides whether to offer it, and registration starts only when it does (decided 9 December 2026, `FINAL-SET.md` pt-076; no new stage).
- **Faulty and withdrawn models stay findable.** A faulty or withdrawn model stays in the registry, findable, with a warning (decided 7 December 2026, Product Team survey decisions, Product Ontology 16). Registration never removes such an entry.
- **Adopters hear of a new version through the registry, and nothing waits on them.** Before it publishes a new version of a model, the governing team posts the proposed change through the registry's notification to every team that recorded the model as adopted; adopters' comments are advice, and nothing waits for their approval (third open register, pt3-043.9, 10 December 2026, agreed by `pt-product-ontology` and `tech-knowledge-engineering`; the guarantee is written in `pt:catalog/contract/shared-model-registration`). The registry carries the notice; it decides nothing. The notice is sent by Shared model notification (`issue-proposed-version-notice`, fourth open register, tech4-063), not by registration.
- **Product prefixes are listed here, and the registry approves none.** A product's graph-id prefix must be unique across Durion's products. Before a Product Team's ontology setup records a prefix, the team checks it itself against the prefixes listed in the registry and records the new one there; the registry approves nothing (third open register, pt3-045, `ontology-bundle-setup` open question 6, 10 December 2026). The crossing has a two-way context-map row, Catalog stewardship & change control (Product Team) and Shared semantic model registry: "The product's proposed prefix, checked against the registry by the team, and the new prefix entry the team records there; the registry approves nothing" (fourth open register, pt4-064, label A). No Technical operation receives and lists a prefix entry yet; registration records models only (Open questions 8).

Not settled; each is an open question:

- Whether the domain knowledge a business data asset carries is registered when no team offers a model (Open questions 1).
- What makes a model registrable (Open questions 2).
- When a person checks an entry (Open questions 3).
- The versioning convention and the full set of statuses an entry may have (Open questions 4).
- Registration of a model built by a team that is not a Product Team (Open questions 5).

## Rules it depends on

- [Shared semantic models are governed by the team that built them](../policies/shared-semantic-models-are-governed-by-the-team-that-built-them.md) (Technical Team, draft).
- [Product Teams stay accountable for their own ontologies](../policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft).
- [One register of recommendations and adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft), point 2.
- No law is stated here. Rights to reuse one product's model in another are not recorded (guidelines rule 15, Established; Open questions 6).

## Used by

- `bss:journey/business-data-asset-onboarding`, "Bringing a business data asset under governance", stage 4, Catalog entry and alignment with the semantic model registry. The specification and contract are written for this journey.
- Its home journey is `tech:journey/shared-model-registration` (stage 3). Also, in the graphs: `pt:journey/product-retirement` (harvest stage, by the offer edge from `pt:capability/innovation-sharing`, `FINAL-SET.md` pt-076), `pt:journey/shared-model-contribution` (4), `tech:journey/shared-model-fault-or-withdrawal` (5), `tech:journey/shared-model-version-update` (2) and `tech:journey/shared-model-governance-handover` (4); those uses are outside this entry.

## Specification

[`../specifications/semantic-model-registration.feature`](../specifications/semantic-model-registration.feature)

## Contract

[`../contracts/semantic-model-registration.md`](../contracts/semantic-model-registration.md) (draft). The cross-domain contract for the row "shared model registry; originating team governs": [`../contracts/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry.md`](../contracts/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry.md) (draft).

## Personal data

None intended. An entry names the model, its governing team, its version and its scope of meaning, never a member. Whether a model of a business data asset could itself describe personal data is a question for the data catalog and the personal data inventory (Business Support), not for this entry.

## Open questions

1. **What stage 4 registers.** The journey puts Semantic model registration at stage 4 of bringing a business data asset under governance, but the registry holds "semantic models and domain knowledge" offered by the team that built them. Decided 7 December 2026 (Data Management & Security 17): the registry lists a business data asset only by reference to the data catalog, which owns it, so the asset itself is not registered here. Whether the domain knowledge it carries is registered when no model was offered at stage 1 is not recorded.
2. **Registration criteria.** "Registration criteria (what makes a model registrable) are not defined" (gap, `tech:journey/shared-model-registration`, stage 3).
3. **When a person checks.** The secondary mode says "a role checks an entry only where its description is unclear"; what is unclear is not recorded.
4. **Versions and statuses.** "Versioning convention for registered models is not defined" (gap, `tech:journey/shared-model-version-update`, stage 2); "Registry statuses for faulty, superseded or withdrawn models are not defined" (gap, `tech:journey/shared-model-fault-or-withdrawal`, stage 5). Decided 7 December 2026 (Product Ontology 16): faulty and withdrawn models stay findable with a warning (Exceptions). The names of the statuses, and whether "superseded" is one, are still not defined. **Set on 11 December 2026 (The Board, P-33, fourth open register, tech4-082; draft):** a minor version adds meaning that existing adopters can ignore (a new concept, relationship or optional property); a patch changes no meaning at all (wording, a typo, an example, a source, formatting). *Proposed* (Technical Team, third open register, pt3-043.10 and .11 and R2-4.9; not a decision): statuses `current`, `superseded`, `faulty` and `withdrawn`, the last two findable with a warning; and three-part versions (major.minor.patch), a major step being a change of meaning (the line between a minor step and a patch is now P-33). Both go to Standards, with P-33, in the tech4-027 submission through `tech-architecture-standards` (`tech:capability/standards-proposal-drafting`); until Standards approves them, `pt.undecided.shared-asset-status-not-defined` and `pt.undecided.shared-model-versioning-convention` stay.
5. **Teams other than Product Teams.** Only the Product Team row carries the registry; Business Support's row carries "data catalog, stewardship" ([policy](../policies/shared-semantic-models-are-governed-by-the-team-that-built-them.md), Not settled). Whether Business Support, or the Technical Team spotting a model (trigger of `tech:journey/shared-model-registration`), may put a model forward is open.
6. **Rights to reuse.** Who authorizes reuse of one product's model in another (guidelines rule 15, Established) is not recorded.
7. **Role question, parked:** who holds the Semantic registry curator role belongs in the Management domain map's open questions.
8. **Where a prefix entry is received.** *Closed* 11 December 2026 (fifth open register, tech5-059 A, draft): a new deterministic operation of this capability, `tech:operation/semantic-model-registration/record-prefix-entry`, lists the entry and approves nothing (contract guarantee 9); Shared semantic model registry owns the row's cross-domain contract ([draft](../contracts/shared-semantic-model-registry-to-catalog-stewardship-change-control-prefix-entry.md)), and the Product Team keeps the prefix's meaning.
