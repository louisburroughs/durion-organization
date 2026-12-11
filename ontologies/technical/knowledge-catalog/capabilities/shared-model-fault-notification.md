---
id: tech:catalog/capability/shared-model-fault-notification
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/shared-model-fault-notification]
sources:
  - ontologies/technical/domain-models/domain-map.md (Knowledge Engineering, Shared semantic model registry; Decisions from review "Who governs shared semantic models?")
  - ontologies/technical/domain-models/context-map.md (Product Teams, "Shared semantic model registry | shared model registry; originating team governs | Two-way"; section 2, "Knowledge Engineering → Product Teams | Open host service")
  - ontologies/product-team/domain-models/context-map.md (Technical Team, "Domain modeling & context mapping | shared model registry; originating team governs | Two-way")
  - ontologies/product-team/domain-models/journey-map.md (Responding to a change in a shared model, generator or validation tool, stage 1)
  - ontologies/technical/domain-models/journey-map.md (Handling a faulty or withdrawn shared model, stages 1 to 5; Re-homing a shared model whose governing team changes, stage 4)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, mode, provider, role and relations; none agreed)
  - tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 16)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-043.9)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-063)
---

# Shared model notification

Passes a notice from the team that governs a registered model to every team recorded as having adopted it: when the model is found faulty or is withdrawn, and before a new version is published. Labelled "Shared model notification" since 11 December 2026; the id `tech:capability/shared-model-fault-notification` stays (fifth open register, tech5-060 B, draft).

## Where it sits

Subdomain **Shared semantic model registry**, in the Technical Team's **Knowledge Engineering** domain: "The team that built a model governs it; the Technical Team keeps the registry and helps others adopt it" (Technical domain map). The subdomain says where the responsibility sits; it does not act. In the same subdomain, entering a model in the registry sits in Semantic model registration, recording which team adopted which version in Model adoption record, and help to adopt in Shared model adoption support (all candidates).

The graph relates the capability to two Product Team subdomains: Domain modeling & context mapping ("governance of the model by the team that built it and raising of the fault; receipt of the warning by adopting teams") and Catalog stewardship & change control ("changes to the product's own catalog in response to the warning"). What crosses is carried by the row recorded in both context maps:

- Technical context map, Product Teams: "Shared semantic model registry | shared model registry; originating team governs | Two-way".
- Product Team context map, Technical Team: "Domain modeling & context mapping | shared model registry; originating team governs | Two-way".

The coupling is an **open host service** (Technical context map, section 2). The cross-domain contract for that row ([draft](../contracts/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry.md)) does not yet list the raising of a fault or the warning among what crosses (Open questions 5).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Semantic registry curator (`tech:role/semantic-registry-curator`).
- **Contributing:** none in the graph.
- In the journeys: the governing team's Domain modeler (`pt:role/domain-modeler`) and Catalog steward (`pt:role/catalog-steward`) raise the fault (`tech:journey/shared-model-fault-or-withdrawal`, stage 1); the Semantic registry curator identifies and warns the adopting teams (stages 2 and 3); the adopting team's Domain modeler receives the notice (`pt:journey/shared-asset-change-response`, stage 1).

## How it is done

Candidate, from the graph: mode **deterministic**, provider **in-house**. Reason given there: "Once the governing team raises a warning, sending it to every recorded adopter is a rule-driven fan-out from the adoption record." Nothing in it is a judgement: it does not judge whether the model is faulty, and it does not decide what an adopting team does.

## Starts when

- The governing team finds a registered model faulty or withdraws it, and raises it (`tech:journey/shared-model-fault-or-withdrawal`, trigger and stage 1). The adopting teams are then identified from the adoption record (stage 2).
- Also, in the graphs: a model whose governing team changes is marked withdrawn and its adopters are to be warned (`tech:journey/shared-model-governance-handover`, outcome and stage 4); not examined here (Open questions 7).

## Ends when

*Proposed* boundary, drawn from the candidate journeys and not from a decision: every team recorded as having adopted the model has been sent the warning, naming the model, its governing team and whether it is faulty or withdrawn, and the warnings sent are recorded in the registry ("Every recorded adopter has been warned", outcome of `tech:journey/shared-model-fault-or-withdrawal`). In `pt:journey/shared-asset-change-response` this is stage 1, Receipt of the notice; matching the notice to the product's dependency record is the adopting team's own (Shared asset dependency tracking, stage 2). Updating the registry entry's status is a later stage (stage 5 of the Technical journey) and not part of this capability.

## Exceptions

Settled by a domain map, a context map or a catalog rule:

- **Only the governing team raises it.** A model is governed by the team that built it; correcting or withdrawing it is that team's ([policy](../policies/shared-semantic-models-are-governed-by-the-team-that-built-them.md), point 1). A fault raised by any other team, or by the registry itself, is not passed on as a warning.
- **The warning is not a gate.** Product Teams are customers; interfaces to them are never routine approval gates (context-map design rules). The warning asks no approval and gives none.
- **Each adopting team stays accountable for its ontology.** The warning changes nothing in an adopting team's ontology; what the team does in response is its own ([policy](../policies/product-teams-stay-accountable-for-their-ontologies.md), points 1 and 2; `pt:journey/shared-asset-change-response`, stages 2 to 6).
- **The registry does not change the model.** The warning changes neither the model nor, in this capability, its registry entry.
- **Every new version, fault or withdrawal is notified; the team decides.** Every new version, fault or withdrawal of an adopted shared model is notified to the teams that adopted it; a faulty or withdrawn model stays findable in the registry with a warning; the adopting team decides when to act and records the risk (decided 7 December 2026, Product Team survey decisions, Product Ontology 16). This entry reads the notice of a new version as carried here with faults and withdrawals, since this is the only notice capability at stage 1 of `pt:journey/shared-asset-change-response`; the graph description still names only faults and withdrawals.
- **Adopters hear of a proposed version before it is published, and nothing waits on them.** Before it publishes a new version, the governing team gives notice of the proposed version through the registry to every team recorded as having adopted the model; comments are advice, nothing waits for them and nothing is approved (third open register, pt3-043.9). The notice is carried by this capability, as the operation `issue-proposed-version-notice` and the event `tech:event/shared-model-fault-notification/proposed-version-notice` on the row "shared model registry; originating team governs" (fourth open register, tech4-063, 11 December 2026, agreed by `pt-product-ontology` and `tech-knowledge-engineering`). The duty to give notice stays the governing team's (`pt:catalog/contract/shared-model-registration`); the registry only carries it.

Not settled; each is an open question:

- What the registry statuses are called, and whether "superseded" is one (Open questions 2).
- A recorded adopting team that can no longer be reached, for example because its product was handed over or retired (Open questions 4).

## Rules it depends on

- [Shared semantic models are governed by the team that built them](../policies/shared-semantic-models-are-governed-by-the-team-that-built-them.md) (Technical Team, draft), point 1.
- [Product Teams stay accountable for their own ontologies](../policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft), points 1 and 2.
- "Product Teams are customers ... never routine approval gates" (context-map design rules). Recorded; no catalog entry.
- No law is stated here.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/shared-asset-change-response`, Responding to a change in a shared model, generator or validation tool | 1, Receipt of the notice. The specification and contract are written for this journey. |
| `tech:journey/shared-model-fault-or-withdrawal`, Handling a faulty or withdrawn shared model (home journey, not examined beyond its stages) | 3, Warning of adopting teams |
| `tech:journey/shared-model-governance-handover`, Re-homing a shared model whose governing team changes (not examined) | 4, Update of the registry or withdrawal |

## Specification

[`../specifications/shared-model-fault-notification.feature`](../specifications/shared-model-fault-notification.feature)

## Contract

[`../contracts/shared-model-fault-notification.md`](../contracts/shared-model-fault-notification.md) (draft). The cross-domain contract for the row "shared model registry; originating team governs": [`../contracts/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry.md`](../contracts/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry.md) (draft).

## Personal data

None intended. The warning names the model, its governing team and the adopting teams, never a member.

## Open questions

1. **What an adopting team must do.** Decided 7 December 2026 (Product Ontology 16): the team decides when to act and records the risk (Exceptions). The warning states no duty to act or deadline.
2. **Registry statuses.** "Registry statuses for faulty, superseded or withdrawn models are not defined" (gap, `tech:journey/shared-model-fault-or-withdrawal`, stage 5). Decided (Product Ontology 16): faulty and withdrawn models stay findable with a warning. Still open: what the statuses are called, and whether a model the governing team calls *superseded* is warned about here.
3. **Notices other than faults and withdrawals.** Decided 7 December 2026 (Product Ontology 16): every new version is notified too. This entry carries that notice (Exceptions); the graph description, which names only faults and withdrawals, is for the steward to widen (a label change, id unchanged). Changes that are neither a new version, a fault nor a withdrawal are not covered. Since the fourth open register (tech4-063) a proposed version is also notified before publication (Exceptions); the graph description, which does not name it, is for the steward to widen with the rest. The label is "Shared model notification" and the description is widened to all three notices (fifth open register, tech5-060 B, 11 December 2026, draft; the id stays); the graph's label and description are for the steward to change.
4. **Adopting teams that cannot be reached.** Who receives a warning for an adopting team whose product was handed over, retired or sold, or whose team was rebuilt, is not recorded.
5. **The cross-domain contract.** Its Exposed and Required tables do not list the raising of a fault (from the governing team) or the warning (to each adopting team). Whether the row "shared model registry; originating team governs" carries them is taken here from the graph's relations; the contract should say so.
6. **The adoption record.** The warning reaches only the teams Model adoption record shows. How a team's adoption reaches that record is open (cross-domain contract, open question 2); a team that uses a model without a recorded adoption is not warned.
7. **The other journeys.** The uses in `tech:journey/shared-model-governance-handover` (a model withdrawn because its governing team ends) and the home journey's other stages were not examined.
8. **What the warning carries.** Whether it carries the governing team's description of the fault or guidance on correcting it is not recorded; the method to correct sits in Ontology rule correction method (`tech:journey/shared-model-fault-or-withdrawal`, stage 4).
9. **Role question, parked:** who holds the Semantic registry curator role belongs in the Management domain map's open questions.
