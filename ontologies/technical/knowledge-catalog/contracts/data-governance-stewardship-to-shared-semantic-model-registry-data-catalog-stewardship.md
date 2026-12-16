---
id: tech:catalog/contract/data-governance-stewardship-to-shared-semantic-model-registry-data-catalog-stewardship
status: accepted
steward: tech:role/semantic-registry-curator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/data-governance-stewardship
  to: tech:subdomain/shared-semantic-model-registry
  carries: "data catalog, stewardship"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/business-support/domain-models/context-map.md]
graph_nodes: [bss:subdomain/data-governance-stewardship, tech:subdomain/shared-semantic-model-registry]
sources:
  - ontologies/technical/domain-models/context-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/technical/domain-models/domain-map.md
  - tech:catalog/capability/registry-and-data-catalog-alignment
  - tech:catalog/contract/registry-and-data-catalog-alignment
  - tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them
  - bss:catalog/contract/data-catalog-maintenance
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-056)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-052)
  - ontologies/management/domain-models/reviews/open-register-2/register-technical.md (tech2-051)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 17)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-078)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 5)
  - bss:catalog/specification/data-catalog-maintenance
---

# Data governance & stewardship to Shared semantic model registry, data catalog and stewardship: cross-domain contract

Draft, written for `FINAL-SET.md` tech-056. Promises Business Support's Data governance & stewardship and the Technical Team's Shared semantic model registry that a retired data asset is reported to the registry once, as "Data asset retired", that each side keeps its own owning record, and that neither side changes the other's records automatically.

## Context-map link realized

- Technical Team context map, Business Support Team: "Shared semantic model registry | data catalog, stewardship | Two-way".
- Business Support context map, Technical Team: "Data governance & stewardship | data catalog, stewardship | Two-way".

The two maps word the row identically. The `from`/`to` in the front matter follow the message this contract adds (Business Support to the registry); the link is two-way.

## Owner

Ownership is split by what crosses (decided 7 December 2026, Data Management & Security 17; `tech:catalog/contract/registry-and-data-catalog-alignment`, guarantee 8):

- **The data catalog** and each business data asset in it is owned by Data governance & stewardship (Business Support).
- **The registry** and each registered model in it is owned by Shared semantic model registry (Technical Team); each model is governed by the team that built it.

This contract is written and kept by the Technical Team (decided 9 December 2026, `FINAL-SET.md` tech-056); Business Support's side needs agreement from `bss-data-management-security`.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The registry entry for a model | A registered model with its governing team and scope of meaning, exposed as identifier, label, meaning, owning side, data asset reference and status (open-register-2 tech2-052; no storage format is set) | no | Once the model is registered |
| The comparison and any listed difference | Where the registry entry and the data catalog entry agree and every difference, on the fields both share (identifier, label, meaning, owner, status). Event `tech:event/registry-and-data-catalog-alignment/alignment-difference-listed`, emitted by `tech:operation/registry-and-data-catalog-alignment/check-registry-and-catalog-entries` | no | After each comparison (`registry-and-data-catalog-alignment`) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The data catalog entry | What a business data asset means and where it lives, exposed as asset id, label, meaning, location, owning subdomain, classification, personal-data marking and status; the comparison uses only the fields both sides share (identifier, label, meaning, owner, status). Classification and the personal-data marking stay in the data catalog entry itself (open-register-2 tech2-052; no storage format is set) | no (a marking of personal data names a kind of data, not a person) | For each comparison |
| Data asset retired | That an asset the data catalog recorded has been retired. Event `bss:event/data-catalog-maintenance/data-asset-retired`, consumed by `tech:operation/registry-and-data-catalog-alignment/check-registry-and-catalog-entries`; emitted by `bss:operation/data-catalog-maintenance/record-catalog-entry` (open-register-2 tech2-051) | no | When an asset is retired; it triggers a comparison for the models registered for it (Knowledge Engineering 5) |
| The Data steward's approval of a catalog-side change | That a change on the catalog side that settles a disagreement between two records, or changes an asset's owner, classification or meaning, is approved; that is the whole of the Data steward's scope here | no | For a catalog-side change (`bss-078`, decided 9 December 2026; open-register-2 tech2-052) |

## Permitted interactions

Kind of interface: customer-supplier between domains; neither side is an approval gate for the other (context-map design rules).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Shared semantic model registry | Compare registry entries with the data catalog; align the registry side after the Semantic registry curator approves; list differences; tell the model's governing team | Make or change a data catalog entry; change a registered model's meaning; change either side automatically; set an asset's owner, steward or classification |
| Data governance & stewardship | Report "Data asset retired"; keep and change the catalog under the Data steward's approval where required | Change a registry entry; change a registered model |

The governing team's notice and the retirement notice land in Domain modeling & context mapping on the Product Team side over the existing two-way "shared model registry" row. A change to a team's catalog goes through Catalog stewardship & change control as usual.

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Data asset retired | none | Proposed for the Technical glossary: a business data asset the data catalog no longer holds as current |
| Governing team | Technical | Technical glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The model is not in the registry | `tech.not-found.registered-model-not-found` | Registers the model first, or leaves the asset without a registry entry |
| The asset has no data catalog entry | `bss.not-found.data-asset-not-in-catalog` | Waits for Data catalog maintenance to record it |
| The registry is asked through this link to change a catalog entry or a model, or to change either side automatically | `tech.declined.outside-registry-and-data-catalog-alignment` | Takes it to the owning record's side |

## Links

- Capability contracts on each side: [`registry-and-data-catalog-alignment.md`](registry-and-data-catalog-alignment.md); Business Support `bss:catalog/contract/data-catalog-maintenance`.
- Rules: [`shared-semantic-models-are-governed-by-the-team-that-built-them`](../policies/shared-semantic-models-are-governed-by-the-team-that-built-them.md)
- Decisions: `FINAL-SET.md` tech-056; Technical domain map, Decisions from review "Who governs shared semantic models?"

## Open questions

1. Needs agreement from `bss-data-management-security` on the Business Support side of the row.
2. Decided 10 December 2026 (open-register-2 `FINAL-SET.md` tech2-052): the contracts set no storage format; each side exposes the fields listed under Exposed and Required, and the comparison uses the fields both share. The Data steward's scope is that of `bss-078` (Required, third row). Event ids are named on this side (open-register-2 tech2-051); Business Support's side emits it from `record-catalog-entry` and receives a listed difference in `approve-catalog-change`.
3. How licence and decision records are held is not recorded (needs agreement from `bss-legal` and `tech-architecture-standards`).
