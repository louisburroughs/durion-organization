---
id: tech:catalog/capability/model-reuse-compatibility-assessment
status: accepted
steward: tech:role/semantic-registry-curator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/model-reuse-compatibility-assessment]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (capability, its mode, mode reason, accountable and contributing roles, and its relation to pt:subdomain/domain-modeling-context-mapping)
  - ontologies/technical/domain-models/domain-map.md (Shared semantic model registry, "reused where products' domains and meanings are compatible, with the methods for reusing them"; Decisions from review "Who governs shared semantic models?")
  - ontologies/technical/domain-models/context-map.md (section 2, open host service; section 4, "Shared semantic model registry | shared model registry; originating team governs | Two-way")
  - ontologies/product-team/domain-models/context-map.md (Technical Team, "Domain modeling & context mapping | shared model registry; originating team governs | Two-way")
  - ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stage 9)
  - ontologies/technical/domain-models/journey-map.md (Reusing a shared semantic model, stages 1 to 3; Releasing a new version of a shared model, stage 4; Equipping a new product ontology, stage 4)
  - guidelines/product-ontology/README.md (rules 5 and 15)
  - guidelines/product-ontology/03-knowledge-authority.md (Intellectual capital)
  - tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/contract/shared-model-adoption-support
  - tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry
---

# Model reuse compatibility assessment

Provides the method for judging whether a registered model's domain and meanings are compatible with another product before it is reused (graph description).

## Where it sits

Subdomain **Shared semantic model registry**, in the Technical Team's **Knowledge Engineering** domain: "A registry of semantic models and domain knowledge that can be reused where products' domains and meanings are compatible, with the methods for reusing them. **The team that built a model governs it**; the Technical Team keeps the registry and helps others adopt it" (Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to the Product Team's **Domain modeling & context mapping** ("assessment of fit for the Product Team's product"). The row that carries it is "Shared semantic model registry | shared model registry; originating team governs | Two-way" (Technical context map, section 4; Product Team context map, received in Domain modeling & context mapping). Its cross-domain contract is [`../contracts/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry.md`](../contracts/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry.md), written by the run for Shared model adoption support. The coupling is an **open host service** (section 2).

## Roles

- **Accountable:** Semantic registry curator (`tech:role/semantic-registry-curator`).
- **Contributing:** Ontology methodologist (`tech:role/ontology-methodologist`): "Domain-modeling criteria for judging compatibility of meaning".
- Named with it at stage 9 of `pt:journey/existing-product-ontology-build`: the Domain modeler (`pt:role/domain-modeler`), Product Team, for the product that would reuse the model.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Judging whether meanings are compatible between products needs a person's domain judgement; AI can compare definitions and flag differences." So an AI agent compares the registered model's definitions with the product's own terms and flags **meaning differences** (*Proposed* name); a person makes the **compatibility judgement** (the term the adoption support contract uses).

## Starts when

- In `pt:journey/existing-product-ontology-build` (stage 9, "Reuse of shared semantic models"): the team has drawn its domain map and context map (stages 7 and 8) and a registered model may fit part of its domain.
- In `tech:journey/shared-model-reuse` (stage 2), after candidate models are found (stage 1, Shared model adoption support); and when a governing team releases a new version and each adopter re-assesses (`tech:journey/shared-model-version-update`, stage 4).

## Ends when

*Proposed* boundary, drawn from the journeys: a compatibility judgement is recorded for the named registered model (or version) and the named product: compatible, not compatible, or compatible except for named meaning differences. Adopting the model into the product's ontology is not this capability: it sits in the Product Team (`tech:journey/shared-model-reuse`, stage 3: Shared model registration, Bounded context mapping, Meaning approval), with help from Shared model adoption support, which needs the judgement first (`tech:catalog/contract/shared-model-adoption-support`, precondition 3).

## Exceptions

Settled by a domain map, a context map, a recorded decision, the guidelines or a catalog rule:

- **The adopting team judges fit for its own product.** The assessment is "of fit for the Product Team's product" (graph), and each Product Team "remains accountable for its own ontology" ([policy](../policies/product-teams-stay-accountable-for-their-ontologies.md), point 1). The method and the Semantic registry curator help; they do not decide for the team.
- **The model is not changed to fit.** "The team that built a model governs it" ([policy](../policies/shared-semantic-models-are-governed-by-the-team-that-built-them.md), point 1). A meaning difference is recorded as a difference; changing the model is for its governing team.
- **A flag is not a judgement.** A difference an AI agent flags goes to a person to judge (graph mode reason; guidelines rule 5, Established).
- **Compatible is not authorized.** "Reuse or share generic knowledge only where authorized" (guidelines rule 15 and guide 3, Established). A judgement of compatible meaning gives no right to reuse; who authorizes reuse of one product's model in another is not recorded (open question 2).

Not settled; each is an open question:

- What makes meanings compatible: the criteria (open question 1).
- Who authorizes reuse (open question 2).

## Rules it depends on

- [Shared semantic models are governed by the team that built them](../policies/shared-semantic-models-are-governed-by-the-team-that-built-them.md) (Technical Team, draft), point 1.
- [Product Teams stay accountable for their own ontologies](../policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft), points 1 and 2.
- Guidelines rules 5 and 15 (Established). No catalog entry.
- No law is stated here. Rights in a model (intellectual property) are a legal matter for Business Support's advice; no source in the RAG covers them for this capability (see the run notes, evidence needed).

## Used by

- `pt:journey/existing-product-ontology-build`, "Building the ontology of an existing product", stage 9, Reuse of shared semantic models. The specification and contract are written for this journey.
- Also, in the graphs: `tech:journey/shared-model-reuse` (stage 2), `tech:journey/shared-model-version-update` (4), `tech:journey/new-product-ontology-start` (4), `tech:journey/innovation-generalization-and-validation` (1); `pt:journey/initial-ontology-establishment` (8), `pt:journey/scope-change-remodeling` (3), `pt:journey/shared-model-contribution` (2).

## Specification

[`../specifications/model-reuse-compatibility-assessment.feature`](../specifications/model-reuse-compatibility-assessment.feature)

## Contract

[`../contracts/model-reuse-compatibility-assessment.md`](../contracts/model-reuse-compatibility-assessment.md) (draft).

## Personal data

None. A registered model and a product's terms are knowledge, not people's data.

## Open questions

1. **Compatibility criteria.** The graph names "Domain-modeling criteria for judging compatibility of meaning" from the Ontology methodologist; none are written (`tech.undecided.compatibility-criteria-not-defined`).
2. **Reuse authorization.** Rule 15 requires authorization; who gives it for one product's model in another, and whether Business Support's IP recording takes part, is not recorded (`tech.undecided.model-reuse-authorization-not-defined`). The registry policy lists the same gap.
3. **Where the judgement is kept.** The adoption support contract takes the judgement from this capability; the judgement is the adopting team's. Whether the registry keeps it, the team keeps it, or both, is not recorded.
4. **Versions.** Re-assessment on a new version depends on a versioning convention not yet approved by Standards (P-33, draft, sets only the line between a minor version and a patch) (gap, `tech:journey/shared-model-version-update`, stage 2).
5. **Role question, parked:** who holds the Semantic registry curator role belongs in the Management domain map's open questions.
