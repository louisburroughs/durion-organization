---
id: tech:catalog/capability/shared-model-adoption-support
status: accepted
steward: tech:role/semantic-registry-curator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/shared-model-adoption-support]
sources:
  - ontologies/technical/domain-models/domain-map.md (Knowledge Engineering, Shared semantic model registry; Decisions from review "Who governs shared semantic models?" and "How many registers does the Technical Team keep of what it has recommended and who adopted it?")
  - ontologies/technical/domain-models/context-map.md (Product Teams, "Shared semantic model registry | shared model registry; originating team governs | Two-way"; section 1, "Shared semantic model registry | Packaging & dissemination | shared models for reuse"; section 2, "Knowledge Engineering → Product Teams | Open host service")
  - ontologies/product-team/domain-models/context-map.md (Technical Team, "Domain modeling & context mapping | shared model registry; originating team governs | Two-way")
  - ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stage 9)
  - ontologies/technical/domain-models/journey-map.md (Reusing a shared semantic model, stage 1; Registering a shared semantic model, outcome; Equipping a new product ontology, stage 4)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, mode and role)
  - tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
---

# Shared model adoption support

Helping other teams find, adopt and reuse models registered in the shared semantic model registry.

## Where it sits

Subdomain **Shared semantic model registry**, in the Technical Team's **Knowledge Engineering** domain: "The team that built a model governs it; the Technical Team keeps the registry and helps others adopt it" (Technical domain map). The subdomain says where the responsibility sits; it does not act. In the same subdomain, entering a model in the registry sits in Semantic model registration, judging whether a model's meanings fit another product in Model reuse compatibility assessment, and recording which team adopted which version in Model adoption record (all candidates).

What crosses to the Product Teams is recorded in both teams' context maps:

- Technical context map, Product Teams: "Shared semantic model registry | shared model registry; originating team governs | Two-way".
- Product Team context map, Technical Team: "Domain modeling & context mapping | shared model registry; originating team governs | Two-way".

The coupling is an **open host service**: "Knowledge Engineering → Product Teams | Open host service | Methods, templates and coaching. Each team stays accountable for its own ontology" (Technical context map, section 2). The graph also relates the capability to Packaging & dissemination ("packaging of shared models for reuse") and to the Product Team's Product Ontology domain ("adoption of registered models").

## Roles

- **Accountable:** Semantic registry curator (`tech:role/semantic-registry-curator`): "keeping the shared semantic model registry usable and ... helping teams adopt compatible models, without governing the models themselves".
- **Contributing:** none in the graph.
- On the adopting side, the journey maps name the Domain modeler (`pt:role/domain-modeler`) (`pt:journey/existing-product-ontology-build`, stage 9; `tech:journey/shared-model-reuse`, stage 1).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-autonomous**, with **AI-assisted** as a secondary mode; provider **in-house**. Reason given there: "An agent can help teams find and adopt registered models within the registry's limits; a person steps in for difficult adoptions." The registry's limits and what makes an adoption difficult are not recorded (Open questions 1 and 2). Under the AI-autonomous mode, what the agent records is reviewed afterwards by the Semantic registry curator.

## Starts when

- A Product Team looks for an existing model for part of its domain (`tech:journey/shared-model-reuse`, trigger and stage 1, "Discovery of candidate models").
- In this journey: a Product Team building the ontology of a product it already runs reaches the reuse of shared semantic models, after drawing its domain and context maps (`pt:journey/existing-product-ontology-build`, stage 9, after stages 7 and 8).
- A newly authorized product searches the registry for reusable models (`tech:journey/new-product-ontology-start`, stage 4).

## Ends when

*Proposed* boundary, drawn from the candidate journeys and not from a decision: the team knows which registered models may fit the part of its domain, each with its governing team (or that none is registered for it), and, where it chose to adopt one, has had the help it asked for, recorded with the model and the team. Judging compatibility sits in Model reuse compatibility assessment (`tech:journey/shared-model-reuse`, stage 2); adopting the model into the product ontology is the team's own, in Shared model registration (stage 3); recording the adoption sits in Model adoption record (stage 5).

## Exceptions

Settled by a domain map, a context map or a catalog rule:

- **The registry does not govern the models.** A registered model is governed by the team that built it; help never changes a model, and a change, correction or withdrawal goes to the governing team ([policy](../policies/shared-semantic-models-are-governed-by-the-team-that-built-them.md), point 1; role description).
- **Never an approval gate.** Product Teams are customers; interfaces to them are services or published constraints, never routine approval gates (context-map design rules). Help asks the team for no approval and gives none, and the team may decide not to adopt.
- **The team stays accountable for its ontology.** Help changes nothing in the team's ontology; adopting a model into it is the team's own work and decision ([policy](../policies/product-teams-stay-accountable-for-their-ontologies.md), points 1 and 2).
- **Help is not an adoption record.** Help records nothing as an adoption: the record of which team adopted which version sits in Model adoption record, and shared models are never entered in the recommendation and adoption register ([policy](../policies/one-register-of-recommendations-and-adoptions.md), point 2).

Not settled; each is an open question:

- When a person must step in (Open questions 1) and what the registry's limits are (Open questions 2).
- How help treats a superseded model, and the names of the registry statuses (a faulty or withdrawn model stays findable with a warning, Product Ontology 16) (Open questions 3).
- Help for a team that is not a Product Team (Open questions 4).
- In an existing product, a model the team already has that overlaps a registered one (Open questions 5).

## Rules it depends on

- [Shared semantic models are governed by the team that built them](../policies/shared-semantic-models-are-governed-by-the-team-that-built-them.md) (Technical Team, draft; written with this entry).
- [Product Teams stay accountable for their own ontologies](../policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft).
- [One register of recommendations and adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft), point 2.
- "Product Teams are customers ... never routine approval gates" (context-map design rules). Recorded; no catalog entry.
- No law is stated here. Rights to reuse one product's model in another are not recorded (guidelines rule 15, Established, says to reuse generic knowledge only where authorized; Open questions 6).

## Used by

- `pt:journey/existing-product-ontology-build`, "Building the ontology of an existing product", stage 9, Reuse of shared semantic models. The specification and contract are written for this journey.
- Its home journey is `tech:journey/shared-model-reuse` (stage 1). Also, in the graphs: `tech:journey/new-product-ontology-start` (4), `pt:journey/initial-ontology-establishment` (8) and `pt:journey/shared-asset-change-response` (3).

## Specification

[`../specifications/shared-model-adoption-support.feature`](../specifications/shared-model-adoption-support.feature)

## Contract

[`../contracts/shared-model-adoption-support.md`](../contracts/shared-model-adoption-support.md) (draft). The cross-domain contract for the row "shared model registry; originating team governs": [`../contracts/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry.md`](../contracts/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry.md) (draft).

## Personal data

None intended. What is recorded names the model, its governing team and the team helped, never a member.

## Open questions

1. **When a person steps in.** The secondary mode says "a person steps in for difficult adoptions"; what makes an adoption difficult is not recorded, so nothing is handed to a person on an assumed rule.
2. **The registry's limits.** The mode reason says the agent helps "within the registry's limits"; the limits are not recorded.
3. **Faulty, superseded or withdrawn models.** "Registry statuses for faulty, superseded or withdrawn models are not defined" (gap, `tech:journey/shared-model-fault-or-withdrawal`, stage 5); nor is a versioning convention (gap, `tech:journey/shared-model-version-update`, stage 2). A faulty or withdrawn model stays findable in the registry with a warning (Product Ontology 16), and P-33 (draft) sets the line between a minor version and a patch. Still open: the names of the statuses, and how help treats a superseded model.
4. **Teams other than Product Teams.** The graph description says "other teams"; the only row that carries the registry runs to the Product Teams.
5. **Existing products.** A product that already runs may already hold its own model of a part of its domain that a registered model also covers. Whether and how help covers replacing or aligning it is not recorded; the decision would be the team's.
6. **Rights to reuse.** Who authorizes reuse of one product's model in another, given guidelines rule 15 (Established), is not recorded.
7. **Role question, parked:** who holds the Semantic registry curator role belongs in the Management domain map's open questions.
