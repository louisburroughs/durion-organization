---
id: tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them
status: accepted
steward: tech:role/semantic-registry-curator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [tech:subdomain/shared-semantic-model-registry, tech:capability/shared-model-adoption-support, tech:capability/semantic-model-registration, tech:capability/model-adoption-record, tech:capability/shared-model-fault-notification]
rule_kind: application-policy
sources:
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - mgmt:rag/organizational-operating-model
---

# Shared semantic models are governed by the team that built them; the Technical Team keeps the registry

A semantic model shared through the registry stays governed by the team that built it. The Technical Team keeps the registry and helps other teams find and adopt models in it; it does not govern the models.

## Statement

1. **The building team governs.** A model in the Shared semantic model registry is governed by the team that built it. Changing, correcting or withdrawing the model is that team's.
2. **The Technical Team keeps the registry.** The registry sits in the Technical Team's Shared semantic model registry subdomain (Knowledge Engineering), with the methods for reusing models, and help for other teams to adopt them.
3. **A separate record.** Shared semantic models are not entered in the Technical Team's one register of recommendations and adoptions ([policy](one-register-of-recommendations-and-adoptions.md), point 2).

## Where it comes from

- Technical Team domain map, Decisions from review, "Who governs shared semantic models?": "**The team that built the model.** The Technical Team keeps the registry." (`ontologies/technical/domain-models/domain-map.md`).
- Technical Team domain map, Knowledge Engineering, Shared semantic model registry: "A registry of semantic models and domain knowledge that can be reused where products' domains and meanings are compatible, with the methods for reusing them. **The team that built a model governs it**; the Technical Team keeps the registry and helps others adopt it."
- Technical Team domain map, Decisions from review, "How many registers ...?": "Shared semantic models stay a separate record in the **Shared semantic model registry**, because the team that built a model governs it."
- Both context maps, Technical Team and Product Teams: "Shared semantic model registry | shared model registry; originating team governs | Two-way" (Technical) and "Domain modeling & context mapping | shared model registry; originating team governs | Two-way" (Product Team).
- Operating model (working draft), Technical Team: "It investigates reusable domain knowledge, common semantic models and methods" (`mgmt:rag/organizational-operating-model`). Evidence, not policy.

## Standing of this entry

A policy, not an invariant: a recorded choice about where a responsibility sits, which a later decision could change. The domain maps it cites are themselves `status: draft`. It states no law.

## Not settled by this rule

- What happens to a model's governance when its governing team changes or ends (`tech:journey/shared-model-governance-handover`, *Re-homing a shared model whose governing team changes*; not settled here).
- The statuses a registry entry may have (faulty, superseded, withdrawn): "Registry statuses for faulty, superseded or withdrawn models are not defined" (gap, Technical journey map, *Handling a faulty or withdrawn shared model*, stage 5).
- The versioning convention for registered models (gap, *Releasing a new version of a shared model*, stage 2).
- Whether a team other than a Product Team may build, register or adopt a model: only the Product Team row carries the registry; Business Support's row with the registry carries "data catalog, stewardship".
- Rights to reuse a model across products: guidelines rule 15 (Established) says to reuse generic knowledge only where authorized; who authorizes reuse of one product's model in another is not recorded.

## Governs

- [`../capabilities/shared-model-adoption-support.md`](../capabilities/shared-model-adoption-support.md)
- [`../capabilities/semantic-model-registration.md`](../capabilities/semantic-model-registration.md)
- [`../capabilities/model-adoption-record.md`](../capabilities/model-adoption-record.md)
- [`../capabilities/shared-model-fault-notification.md`](../capabilities/shared-model-fault-notification.md)
