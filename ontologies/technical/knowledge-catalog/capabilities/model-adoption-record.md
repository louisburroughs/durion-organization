---
id: tech:catalog/capability/model-adoption-record
status: accepted
steward: tech:role/semantic-registry-curator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/model-adoption-record]
sources:
  - ontologies/technical/domain-models/domain-map.md (Knowledge Engineering, Shared semantic model registry; Decisions from review "Who governs shared semantic models?" and "How many registers does the Technical Team keep of what it has recommended and who adopted it?")
  - ontologies/technical/domain-models/context-map.md (Product Teams, "Shared semantic model registry | shared model registry; originating team governs | Two-way"; section 2, "Knowledge Engineering → Product Teams | Open host service")
  - ontologies/product-team/domain-models/context-map.md (Technical Team, "Domain modeling & context mapping | shared model registry; originating team governs | Two-way")
  - ontologies/technical/domain-models/journey-map.md (Reusing a shared semantic model, stage 5; Handling a faulty or withdrawn shared model, stage 2; Releasing a new version of a shared model, stages 3 and 5; Re-homing a shared model whose governing team changes, stage 2)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, mode, relations and role)
  - tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - pt:catalog/contract/shared-model-registration
  - tech:catalog/contract/shared-model-fault-notification
  - tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 6)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-022)
---

# Model adoption recording

Keeping the record of which teams have adopted each registered model and in which version, as a record of the registry that stays separate from the Technical Team's one register of recommended components and packaged innovations.

## Where it sits

Subdomain **Shared semantic model registry**, in the Technical Team's **Knowledge Engineering** domain: "The team that built a model governs it; the Technical Team keeps the registry and helps others adopt it" (Technical domain map). The subdomain says where the responsibility sits; it does not act. In the same subdomain, entering a model in the registry sits in Semantic model registration, help to find and adopt a model in Shared model adoption support, judging compatibility in Model reuse compatibility assessment, and warning recorded adopters of a fault in Shared model notification (all candidates).

It is kept apart from the recommendation and adoption register by a recorded decision: "Shared semantic models stay a separate record in the **Shared semantic model registry**, because the team that built a model governs it" (Technical domain map, Decisions from review, "How many registers ...?"; [policy](../policies/one-register-of-recommendations-and-adoptions.md), point 2).

The graph relates the capability to the Product Team's Domain modeling & context mapping ("reports of the models adopted by the Product Team"), to Packaging & dissemination ("packaging of the shared models whose adoption is recorded") and to Reusable frameworks & components ("the one register ..., separate from the shared-model record"). What crosses to the Product Teams is carried by the two-way row "shared model registry; originating team governs" in both teams' context maps; that row's cross-domain contract does not yet say how an adoption reaches this record (Open questions 2).

## Roles

- **Accountable:** Semantic registry curator (`tech:role/semantic-registry-curator`): "keeping the shared semantic model registry usable and ... helping teams adopt compatible models, without governing the models themselves". The journey names this role at stage 5, "Recording of the adoption in the registry".
- **Contributing:** none in the graph.
- On the adopting side, the adoption is approved by the adopting team's Domain modeler (`pt:role/domain-modeler`) in Shared model registration (`pt:catalog/contract/shared-model-registration`, guarantee 5).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **deterministic**, provider **in-house**. Reason given there: "Recording which team adopted which model version is plain record keeping that rules or code can do without judgement." No approval is part of recording: the adoption was already approved by the adopting team.

## Starts when

- An adopting team has adopted a registered model, approved by its Domain modeler in Shared model registration, and the adoption is passed on "to Shared semantic model registry for its record of adoptions" (`pt:catalog/contract/shared-model-registration`, output "An adopted model"; `tech:journey/shared-model-reuse`, stage 5, after the dependency is recorded in the product at stage 4).
- Also, in other journeys (not written for here): adopters are read to warn them of a faulty or withdrawn model (`tech:journey/shared-model-fault-or-withdrawal`, stage 2); adopters are read, and each adopter's version is recorded, when a new version is released (`tech:journey/shared-model-version-update`, stages 3 and 5); affected models and adopters are identified when a governing team changes (`tech:journey/shared-model-governance-handover`, stage 2); and in `pt:journey/shared-model-contribution`, stage 5.

## Ends when

The registry records, for the registered model, the adopting team and the version adopted (outcome of `tech:journey/shared-model-reuse`: "the registry records the adoption and version"), and the recorded adopters of a model can be read by the registry's own capabilities. *Proposed* boundary: the record names teams, never a person.

## Exceptions

Settled by a domain map, a context map or a catalog rule:

- **Only an approved adoption is recorded.** An adoption is recorded only once the adopting team's Domain modeler has approved it in Shared model registration; nothing is recorded on a proposal (`pt:catalog/contract/shared-model-registration`, guarantees 1 and 5).
- **A separate record.** Adoptions of shared models are recorded here and never in the recommendation and adoption register; adoptions of components and packaged innovations are recorded in that register and never here ([policy](../policies/one-register-of-recommendations-and-adoptions.md), points 1 and 2).
- **The record governs nothing.** Recording an adoption never changes the model or who governs it ([policy](../policies/shared-semantic-models-are-governed-by-the-team-that-built-them.md), point 1), and never changes, approves, requires or stops anything in the adopting team's ontology ([policy](../policies/product-teams-stay-accountable-for-their-ontologies.md), points 1 and 2; context-map design rules, "never routine approval gates").
- **It is not the product's dependency record.** The adopting team records its dependency on the model in its own product (Shared asset dependency tracking, `tech:journey/shared-model-reuse`, stage 4); this record does not replace it.
- **A decision not to adopt, only if the team shares it.** A Product Team's decision not to adopt a registered model is recorded only when the team chooses to share it, with its reason (decided 7 December 2026, Technical survey decisions, Knowledge Engineering 6). Nothing is asked of a team that does not. A shared decision arrives from `pt:operation/shared-model-registration/record-adoption-decline` and is recorded by `tech:operation/model-adoption-record/record-shared-non-adoption`, never as an adoption (tech2-022).

Not settled; each is an open question:

- How the version is named while no versioning convention exists (Open questions 3).
- How a team that stops using a model, or whose product is handed over or retired, leaves the record (Open questions 4).
- How long the record is kept (Open questions 5).

## Rules it depends on

- [One register of recommendations and adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft), points 1 and 2.
- [Shared semantic models are governed by the team that built them](../policies/shared-semantic-models-are-governed-by-the-team-that-built-them.md) (Technical Team, draft), point 1.
- [Product Teams stay accountable for their own ontologies](../policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft), points 1 and 2.
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support, draft): the record is kept and disposed of under that schedule; no period is set.
- "Product Teams are customers ... never routine approval gates" (context-map design rules). Recorded; no catalog entry.
- No law is stated here.

## Used by

- `tech:journey/shared-model-reuse`, "Reusing a shared semantic model", stage 5, Recording of the adoption in the registry. The specification and contract are written for this journey.
- Also, in the graphs: `tech:journey/shared-model-fault-or-withdrawal` (2), `tech:journey/shared-model-version-update` (3 and 5), `tech:journey/shared-model-governance-handover` (2), `pt:journey/shared-model-contribution` (5).

## Specification

[`../specifications/model-adoption-record.feature`](../specifications/model-adoption-record.feature)

## Contract

[`../contracts/model-adoption-record.md`](../contracts/model-adoption-record.md) (draft). The cross-domain contract for the row "shared model registry; originating team governs": [`../contracts/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry.md`](../contracts/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry.md) (draft).

## Personal data

None intended. The record names the model, the version and the adopting team, never a member.

## Open questions

2. **How an adoption reaches the record.** The Product Team contract passes the adopted model on to this record, but the cross-domain contract for the two-way row lists no adoption report (its open question 2), and whether the adopting team reports it or the registry reads it is not recorded.
3. **Version.** "Versioning convention for registered models is not defined" (gap, `tech:journey/shared-model-version-update`, stage 2). The line between a minor version and a patch is set (P-33, The Board, draft); the full convention waits on Standards. Until it is, the version is recorded only as the registry entry names it, and nothing is recorded on an assumed version.
4. **Leaving the record.** How a team that stops using a model, moves to another version without a record, or whose product is handed over, retired or sold, leaves or changes the record is not recorded (`tech:journey/shared-model-governance-handover`, stage 1 gap: "No step tells the registry when a governing team changes").
5. **Retention.** The retention schedule sets no period for this record.
6. **Readers.** Who outside the registry (the governing team, other adopters, Packaging & dissemination) may read which teams adopted a model is not recorded.
7. **Mode and callers.** The mode is deterministic, yet the journey names the Semantic registry curator at stage 5; whether a role records each adoption or the record follows the adoption by rule alone is not recorded.
8. **Role question, parked:** who holds the Semantic registry curator role belongs in the Management domain map's open questions.
