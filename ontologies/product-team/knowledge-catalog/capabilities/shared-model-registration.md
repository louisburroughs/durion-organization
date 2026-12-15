---
id: pt:catalog/capability/shared-model-registration
status: accepted
steward: pt:role/domain-modeler
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/shared-model-registration]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - guidelines/product-ontology/02-lifecycle.md
  - guidelines/product-ontology/README.md
  - mgmt:rag/organizational-operating-model
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 15)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 6)
---

# Shared model registration

Registering and governing the models this team originates in the shared semantic model registry, and reusing models registered by others.

## Where it sits

Subdomain **Domain modeling & context mapping**, in the Product Team's **Product Ontology** domain (`pt:subdomain/domain-modeling-context-mapping`). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to the **Shared semantic model registry** (Technical Team): "the registry; governance of its models by the originating team". Both context maps carry the link: "Domain modeling & context mapping | shared model registry; originating team governs | Two-way" (Product Team) and "Shared semantic model registry | shared model registry; originating team governs | Two-way" (Technical Team). No cross-domain contract for it exists yet (Open questions, 6).

## Roles

- **Accountable:** Domain modeler (`pt:role/domain-modeler`).
- **Contributing:** Catalog steward (`pt:role/catalog-steward`; "Consistency of registered models with the approved catalog").
- **In the journeys, from other teams:** Semantic registry curator (`tech:role/semantic-registry-curator`), at the reuse stage of the build journey and in the Technical Team's registration and reuse journeys.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led, human-approved**; provider **in-house**. Reason given there: "AI can prepare registry entries and find reusable models; a role holder approves what the team publishes or adopts as shared."

## Starts when

One of, each from a journey:

- **Reuse.** The team looks for a registered model for part of its domain while building its ontology (`pt:journey/existing-product-ontology-build`, stage 9, "Reuse of shared semantic models"; `pt:journey/initial-ontology-establishment`, stage 8), when its scope changes (`pt:journey/scope-change-remodeling`, stage 3, "Check against shared models"), or in the Technical Team's `tech:journey/shared-model-reuse` (stage 3, "Adoption into the product ontology").
- **Contribution.** The team sees that a model it originated could serve other products, or the Technical Team asks for it (`pt:journey/shared-model-contribution`, trigger and stages 1 and 4; `tech:journey/shared-model-registration`, stage 1, "Offer of the model by the building team").
- **Governance.** A model the team governs is to change or has a new version (`pt:journey/shared-model-contribution`, stage 5; `tech:journey/shared-model-version-update`, stage 1, "Release of the new version by the governing team").

The graph also places it in `pt:journey/authorized-venture-handover` (stage 3) and `bss:journey/business-data-asset-onboarding` (stage 1); those uses were not examined.

## Ends when

- Reuse: the team has adopted a registered model it judged compatible, or decided not to (`tech:journey/shared-model-reuse`, outcome), and the adoption is passed on for the product's dependency record.
- Contribution: the model is offered to the registry with this team named as its governing team (`pt:journey/shared-model-contribution`, outcome: "registered, versioned and governed by the team"; registering it is the Technical Team's `tech:capability/semantic-model-registration`).
- Governance: the team's decision on a change to a model it governs is recorded.

## Exceptions

Settled by a recorded decision or by the sources:

- **The team offers a model it did not build.** It does not: the team that built a model governs it, and the Technical Team keeps the registry (Technical Team domain map, Decisions from review, "Who governs shared semantic models?"; [one register](../../../technical/knowledge-catalog/policies/one-register-of-recommendations-and-adoptions.md), point 2).
- **Registration is read as passing governance or accountability to the Technical Team.** It passes neither: the Technical Team keeps the registry; the building team governs the model; each Product Team stays accountable for its ontology ([product teams stay accountable](../../../technical/knowledge-catalog/policies/product-teams-stay-accountable-for-their-ontologies.md)).
- **A registered model's domain or meanings are not compatible with the product.** It is not adopted: reuse is "where the underlying domain and its meaning are compatible" (guide 2, "Reuse across products", Established; operating model). The method for judging is the Technical Team's (`tech:capability/model-reuse-compatibility-assessment`).
- **AI has prepared an offer or an adoption that the Domain modeler has not approved.** Nothing is offered or adopted (graph mode reason).
- **A model is to be offered that is not consistent with the team's approved catalog.** It is not offered (the Catalog steward's contribution in the graph: "Consistency of registered models with the approved catalog").
- **A model is to be offered before its meaning is approved.** It is not offered: contributions to the shared model registry wait for approved meaning (steward survey, Product Ontology 2, decided 7 December 2026). Reuse of others' models may come earlier.
- **Another product is to reuse a model this team governs.** The governing team authorizes reuse inside Durion, with Business Support's Intellectual property support advising; reuse inside Durion is not an assignment of IP (Product Ontology 15; needs agreement from `bss-legal`).
- **The team decides not to adopt a registered model.** The decision is recorded in the Shared semantic model registry only when the team chooses to share it, with its reason (steward survey, Knowledge Engineering 6, Technical Team, decided 7 December 2026).

Not settled; each is an open question:

- How the governing team consults the teams that reuse its model before a change (2). *Decided* 10 December 2026 (third open register, pt3-043.9): it notifies every recorded adopter through the registry before publishing a new version; comments are advice and nothing waits for approval.
- What makes a model registrable (3).
- Whether the Technical Team's generalization of a model's terms changes the model (4).

## Rules it depends on

- [The Technical Team keeps one register of what it has recommended and who adopted it](../../../technical/knowledge-catalog/policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft, application policy), point 2: shared semantic models stay a separate record in the Shared semantic model registry "because the team that built a model governs it".
- [Product Teams stay accountable for their own ontologies](../../../technical/knowledge-catalog/policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft, application policy).

It also rests on these recorded statements, which it does not turn into rules:

- Technical Team domain map, Decisions from review: "Who governs shared semantic models? **The team that built the model.** The Technical Team keeps the registry." No catalog entry yet states this decision as a policy of its own; it would sit with the Technical Team, which owns the registry's domain (reported in the run's notes).
- Product ontology guidelines, guide 2, "Reuse across products" (*Established*): "The team that built a shared semantic model governs it, and the Technical Team keeps a registry of shared models."
- Product ontology guidelines, rule 15 (*Established*): the curated catalog is proprietary intellectual capital by default; reuse or share generic knowledge only where authorized.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/existing-product-ontology-build`, Building the ontology of an existing product | 9, Reuse of shared semantic models |
| `pt:journey/initial-ontology-establishment` | 8, Reuse of shared semantic models |
| `pt:journey/scope-change-remodeling` | 3, Check against shared models |
| `pt:journey/shared-model-contribution`, Contributing a model to the shared semantic registry | 1, Identification of a reusable model; 4, Registration; 5, Governance of later changes |
| `pt:journey/authorized-venture-handover` | 3 |
| `tech:journey/shared-model-registration`, Registering a shared semantic model | 1, Offer of the model by the building team |
| `tech:journey/shared-model-reuse`, Reusing a shared semantic model | 3, Adoption into the product ontology |
| `tech:journey/shared-model-version-update`, Releasing a new version of a shared model | 1, Release of the new version by the governing team |
| `bss:journey/business-data-asset-onboarding` | 1 |

Only the first journey has been taken through phases 5 to 8 for this capability.

## Specification

[`../specifications/shared-model-registration.feature`](../specifications/shared-model-registration.feature)

## Contract

[`../contracts/shared-model-registration.md`](../contracts/shared-model-registration.md) (draft)

## Open questions

1. *Decided 7 December 2026 (Product Ontology 15):* the governing team authorizes reuse inside Durion, with Intellectual property support advising; the bundle is recorded as Durion IP by notice after the inventory. How the authorization is recorded is not stated.
2. **Consulting reusers.** *Decided* (third open register, pt3-043.9, 10 December 2026): before publishing a new version, the governing team notifies every team that recorded the model as adopted, through the registry's notification (Product Ontology 16); comments are advice and nothing waits for approval (contract guarantee 9). `pt.undecided.reusers-consultation-before-change` retires; the gap on stage 5 of the same journey can be removed.
3. **Registrability.** Registration criteria are not defined (gap on stage 3 of `tech:journey/shared-model-registration`); they are the Technical Team's to set.
4. **Generalization.** Whether the Technical Team's generalization of a model's terms changes the model, given that the building team governs it, is not decided (gap on stage 2 of the same journey).
5. *Decided 7 December 2026 (Product Ontology 2):* a team may reuse at stage 9 but offers a model only after its meaning is approved (stage 16).
6. **The cross-domain contract.** The two-way row "shared model registry; originating team governs" has no cross-domain contract. Which side owns it (the Technical Team's registry, or the originating team's model) is not recorded; none is written here.
7. **Versioning.** The versioning convention for registered models is not defined (gap on stage 2 of `tech:journey/shared-model-version-update`).
8. **The roles are candidates.** Who holds "Domain modeler" is a role question, parked in the Management domain map's open questions.
9. **Law.** No legal point is stated. Whether US federal or Delaware law, or Canadian law, bears on reusing a model between teams of one corporation has no source in the RAG.
