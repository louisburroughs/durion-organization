---
id: tech:catalog/contract/technology-portability-migration-methods-to-component-sourcing-build-or-buy-replacement-vendor-request
status: accepted
steward: tech:role/portability-method-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/technology-portability-migration-methods
  to: tech:subdomain/component-sourcing-build-or-buy
  carries: "a request for a replacement vendor or component that a mandatory change needs; the build-or-buy result back"
  maps: [ontologies/technical/domain-models/context-map.md]
graph_nodes: [tech:subdomain/technology-portability-migration-methods, tech:subdomain/component-sourcing-build-or-buy]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, tech:catalog/capability/cross-team-migration-method, tech:catalog/contract/cross-team-migration-method, tech:catalog/specification/cross-team-migration-method, tech:catalog/contract/build-or-buy-evaluation, tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement, ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md, ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md, ontologies/management/domain-models/reviews/open-register-5/ROUND-2-OUTCOME.md, ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md]
---

# Technology portability & migration methods to Component sourcing (build or buy), replacement vendor request: cross-domain contract

Promises Component sourcing (build or buy) that a request for a replacement vendor or component comes only for a mandatory change that Shared services management has declared, and says what the change needs replaced and by which fixed date; and promises Technology portability & migration methods that the build-or-buy result comes back on the same row. Component sourcing compares and decides; it buys nothing and holds no contract. Vendor checks and the purchase contract stay with the Management Team's Procurement.

## Context-map link realized

- Technical Team context map, links between subdomains: "Technology portability & migration methods | Component sourcing (build or buy) (both ways) | a request for a replacement vendor or component that a mandatory change needs; the build-or-buy result back | Fourth open register, tech4-073 link 2 (vendor checks and the contract stay with Procurement)" (`ontologies/technical/domain-models/context-map.md`).

Both subdomains are in the Technical Team, in different domains (Experimentation & Innovation; Architecture & Standards), so only this agreed message crosses. The contract was agreed in the fifth open register (tech5-032, option A, settled by consent).

## Owner

Technology portability & migration methods (Experimentation & Innovation) owns the meaning of the request. Component sourcing (build or buy) (Architecture & Standards) owns the result. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `tech:capability/cross-team-migration-method` (operation `propose-migration-method`, output "A request for a replacement vendor or component"). Receiving capability: `tech:capability/build-or-buy-evaluation` (operation `check-build-or-buy-options`, input "A request for a replacement vendor or component that a mandatory change needs"); the vendor itself is selected in `tech:capability/shared-vendor-selection` and its contract held in Procurement ([policy](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md)).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| A request for a replacement vendor or component | Which declared mandatory change it serves, what is to be replaced and what the replacement must do, and the change's fixed date | no | When the Portability method steward finds, while proposing the method, that the change needs a replacement vendor or component |

No event id is named for the request; the tool designs carry it as an input and output fact. No source names one.

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The build-or-buy result | Whether the replacement is to be sourced or built, with the options compared, as the Sourcing analyst recorded it; for a vendor every product depends on, the vendor is selected afterwards in Shared vendor selection | no | For the parts of the method, and of the tooling, that depend on the vendor |

## Timing

This contract sets no timing (condition of `tech-architecture-standards`, tech5-032). The timing rule is The Board's P-22 (tech5-068, fifth open register, 11 December 2026), stated in [`cross-team-migration-method.md`](cross-team-migration-method.md), guarantee 11: the method does not wait for the result, the request is one of the method's steps, and the parts that depend on the vendor follow the result.

## Permitted interactions

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Technology portability & migration methods | Ask for a replacement vendor or component for a declared mandatory change; read the result | Select the vendor, compare the options, check the vendor or hold its contract; set or move the fixed date |
| Component sourcing (build or buy) | Compare the options and record the build-or-buy result; send it back | Decide the method; run vendor checks or hold the purchase contract (Procurement); set or move the fixed date (Shared services management) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Mandatory change | Management Team | Declared in Shared services management |
| *Proposed.* Build-or-buy result | none checked | The Sourcing analyst's recorded decision |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The method is asked to select the replacement vendor, to set or move the fixed date, or to supply the tooling | `tech.declined.outside-cross-team-migration-method` (existing) | Component sourcing selects; Shared services management dates; CI/CD practices & pipeline tooling supplies the tooling |
| A request concerns a change that Shared services management has not declared mandatory, or whose fixed date is not stated | `tech.not-ready.mandatory-change-not-declared` (existing; its meaning names work planning, a widening listed in the apply notes) | Nothing is asked of Component sourcing for the method until the declaration arrives |

## Links

- Capability contracts on each side: [`cross-team-migration-method.md`](cross-team-migration-method.md); [`build-or-buy-evaluation.md`](build-or-buy-evaluation.md).
- Specification: [`../specifications/cross-team-migration-method.feature`](../specifications/cross-team-migration-method.feature).
- Decisions: fourth open register tech4-073 link 2 (the row); fifth open register tech5-032 (this contract), P-22 (the timing).

## Open questions

1. No event id is named for the request or for the result back.
2. Needs agreement from `tech-architecture-standards`: the Component sourcing side is stated as its tool design and the fourth open register state it.
