---
id: tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry
status: accepted
steward: tech:role/semantic-registry-curator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/shared-semantic-model-registry
  to: pt:subdomain/domain-modeling-context-mapping
  carries: "shared model registry; originating team governs"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [tech:subdomain/shared-semantic-model-registry, pt:subdomain/domain-modeling-context-mapping]
sources:
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/journey-map.md
  - tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/capability/shared-model-adoption-support
  - tech:catalog/contract/shared-model-adoption-support
  - tech:catalog/contract/shared-model-fault-notification
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-063)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-33)
  - tech:catalog/contract/registry-and-data-catalog-alignment
  - pt:catalog/contract/shared-model-registration
  - "ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 16)"
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-056)
---

# Shared semantic model registry to Domain modeling & context mapping, shared model registry: cross-domain contract

Promises every Product Team a registry in which it can find models other teams have built, each with the team that governs it, and help to adopt them; and promises that the team that built a model keeps governing it, that nothing on this link approves or requires a team's adoption, and that nothing on it changes a team's ontology.

## Context-map link realized

- Technical Team context map, section 4, Product Teams: "Shared semantic model registry | shared model registry; originating team governs; notice to the governing team of a difference between the registry and the data catalog | Two-way" (`ontologies/technical/domain-models/context-map.md`).
- Product Team context map, Technical Team: "Domain modeling & context mapping | shared model registry; originating team governs; registry and data catalog difference notice to the governing team | Two-way" (`ontologies/product-team/domain-models/context-map.md`).

The two maps agree that it runs both ways. Open: whether they word what crosses alike. The Technical map names no Product Team subdomain; the receiving subdomain is taken from the Product Team map. The `from`/`to` in the front matter follow the template's form; the link is two-way.

## Owner

Two-way, with ownership split by what crosses (Technical domain map, Decisions from review, "Who governs shared semantic models?"):

- **The registry** (its entries, the search of it and help to adopt from it) is owned by Shared semantic model registry (Technical Team, Knowledge Engineering), which governs this contract.
- **Each model** is governed by the team that built it. A model a Product Team built and registered stays governed in that team's Domain modeling & context mapping.

(A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The registry entries | Each registered model with its governing team and scope of meaning (outcome of `tech:journey/shared-model-registration`); *Proposed:* its version | no | Once a model is registered (Semantic model registration; registration criteria are not defined, gap in that journey, stage 3) |
| *Proposed.* The candidate models for a search | Which registered models may fit a part of a team's domain, or that none does | no | When a team searches (`tech:catalog/contract/shared-model-adoption-support`, guarantee 1) |
| Adoption help | Help to adopt a model the team has decided to adopt, after its compatibility is judged | no | `tech:catalog/contract/shared-model-adoption-support`, preconditions 3 and 4 |
| The notice of a proposed version (event `tech:event/shared-model-fault-notification/proposed-version-notice`) | That the governing team of a model the team adopted proposes a new version, before publishing it; comments back are advice and nothing waits on them | no | Before the governing team publishes a new version (`tech:catalog/contract/shared-model-fault-notification`, guarantee 8; pt3-043.9; tech4-063, fourth open register) |
| The shared model fault warning (event `tech:event/shared-model-fault-notification/shared-model-fault-warning`) | That a model the team adopted is found faulty or withdrawn by its governing team; no duty or deadline to act | no | When the governing team raises it (`shared-model-fault-notification`, guarantees 1 and 7; Product Ontology 16) |
| The notice of a new version | That a model the team adopted has a new version | no | When the governing team releases it (`shared-model-fault-notification`, guarantee 6; Product Ontology 16) |
| A listed difference with the data catalog, or a data asset's retirement | That the registry and the data catalog disagree on a model the team governs, or an asset it is registered for was retired | no | After a comparison (`registry-and-data-catalog-alignment`, guarantees 6 and 7; tech-056) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| A model the team offers for reuse | A model the team built, offered for the registry, with the team as its governor | no | When the team offers one (`tech:journey/shared-model-registration`, stage 1; Shared model registration, Product Team) |
| The team's search | That the team looks for a model for a named part of its domain | no | To search |
| The team's decision to adopt | That the team has decided to adopt a model | no | For adoption help |
| The governing team's notice of a proposed version | That the team, as governing team, proposes a new version of a model it registered | no | Before it publishes the version (`pt:catalog/contract/shared-model-registration`, the guarantee of pt3-043.9) |

How a team's adoption reaches Model adoption record is not stated by either map (open question 2).

## Permitted interactions

Kind of interface: an **open host service** ("Knowledge Engineering → Product Teams | Open host service | Methods, templates and coaching. Each team stays accountable for its own ontology", Technical context map, section 2). It is never an approval gate (context-map design rules).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Shared semantic model registry | Keep the registry; search it for a team; help a team adopt a model it has decided to adopt | Govern, change, correct or withdraw a model it did not build; approve, require or stop a team's adoption; change a team's ontology; enter a shared model in the recommendation and adoption register |
| Domain modeling & context mapping (a Product Team) | Offer a model it built and keep governing it; search the registry; adopt a model or not | Change a model another team governs; nothing on this link binds the team to adopt |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Shared semantic model (registered model) | Technical | Existing entry |
| Governing team | Technical | Existing entry |
| Adopting team | Technical | In the glossary (draft) with the meaning of the recommendation and adoption register; for a shared model the record is Model adoption record. Whether one term serves both is open (open question 3) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A team asks about a model the registry does not hold | `tech.not-found.registered-model-not-found` | Checks which model is meant, or searches |
| Adoption help is asked before the model's compatibility is judged | `tech.not-ready.model-compatibility-not-judged` | Has the compatibility judged, then asks again |
| The registry is asked through this link to approve, require or stop an adoption, change a model it does not govern, or change a team's ontology | `tech.declined.outside-shared-model-adoption-support` | Decides in its own team; asks the governing team for a change to the model |
| *Proposed.* A model is to be offered whose governing team has found it faulty, superseded or withdrawn it | `tech.undecided.registered-model-status-not-defined` | Either side stops and raises the open question |

## Links

- Capability contracts on each side: [`shared-model-adoption-support.md`](shared-model-adoption-support.md); [`semantic-model-registration.md`](semantic-model-registration.md); [`model-reuse-compatibility-assessment.md`](model-reuse-compatibility-assessment.md); [`model-adoption-record.md`](model-adoption-record.md); [`shared-model-fault-notification.md`](shared-model-fault-notification.md); [`registry-and-data-catalog-alignment.md`](registry-and-data-catalog-alignment.md). Product Team: [`shared-model-registration.md`](../../../product-team/knowledge-catalog/contracts/shared-model-registration.md) (draft).
- Specifications: [`../specifications/shared-model-adoption-support.feature`](../specifications/shared-model-adoption-support.feature)
- Rules: [`shared-semantic-models-are-governed-by-the-team-that-built-them`](../policies/shared-semantic-models-are-governed-by-the-team-that-built-them.md); [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md)
- Decisions: Technical domain map, Decisions from review "Who governs shared semantic models?"

## Open questions

1. The Product Team side (Shared model registration) is stated only as the Product Team context map and graph state it. Needs agreement from `pt-product-ontology`.
2. How a team's adoption of a model is reported to Model adoption record is not carried by either row.
3. "Adopting team" is defined in the Technical glossary for the recommendation and adoption register only; whether the same term covers a team that adopted a shared model is open.
4. Settled: the contracts of the other capabilities on this row are written and linked.
5. Registry statuses and the versioning convention are not defined (gaps in `tech:journey/shared-model-fault-or-withdrawal`, stage 5, and `tech:journey/shared-model-version-update`, stage 2). The line between a minor version and a patch is set (P-33, The Board, fourth open register, 11 December 2026, draft): a minor version adds meaning existing adopters can ignore; a patch changes no meaning. The convention as a whole and the statuses still wait on Standards (pt3-043.10 and .11; tech4-027).
6. Settled: the warning and notices are listed in Exposed (Product Ontology 16; tech-056).
