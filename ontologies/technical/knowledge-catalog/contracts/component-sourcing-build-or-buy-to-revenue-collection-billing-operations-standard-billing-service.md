---
id: tech:catalog/contract/component-sourcing-build-or-buy-to-revenue-collection-billing-operations-standard-billing-service
status: accepted
steward: tech:role/sourcing-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/component-sourcing-build-or-buy
  to: mgmt:subdomain/revenue-collection-billing-operations
  carries: "billing requirements ⇄ standard billing service"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [tech:subdomain/component-sourcing-build-or-buy, mgmt:subdomain/revenue-collection-billing-operations]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, tech:catalog/capability/billing-service-sourcing, tech:catalog/specification/billing-service-sourcing, tech:catalog/contract/billing-service-sourcing, tech:catalog/policy/one-standard-billing-service-for-every-product, tech:catalog/contract/shared-vendor-selection]
---

# Component sourcing (build or buy) to Revenue collection & billing operations, standard billing service: cross-domain contract

Promises the Management Team that the one standard billing service made known to Revenue collection & billing operations was sourced in the Technical Team's Component sourcing against the billing requirements Revenue collection & billing operations stated; and leaves the service's configuration, its data, billing and the collection of revenue to the Management Team.

## Context-map link realized

- Technical Team context map, section 4, Management Team: "Component sourcing (build or buy) | billing requirements ⇄ standard billing service | Two-way" (`ontologies/technical/domain-models/context-map.md`).
- Management Team context map, Other Durion teams: "Technical Team | Revenue collection & billing operations | Billing requirements out; the standard billing service back | Two-way" (`ontologies/management/domain-models/context-map.md`).

The two maps word what crosses differently and mean the same two flows; the front matter copies the Technical map's wording (open question 1). The Management map names the Technical Team and no subdomain; the Technical subdomain is taken from the Technical map.

## Owner

The link is two-way and each side owns the meaning of what it exposes. Component sourcing (build or buy) (Technical Team, Architecture & Standards) owns the meaning of "the standard billing service, as sourced", and this contract is written from that side. Revenue collection & billing operations (Management Team, Finance & Investor Relations) owns the meaning of the billing requirements; they appear here only under Required. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `tech:capability/billing-service-sourcing`. On the Management side the journey maps name Billing operations and Central revenue collection for setting the requirements (`tech:journey/billing-service-sourcing-and-integration`, stage 1) and Billing service configuration and Billing provider management for what follows (`mgmt:journey/shared-vendor-contracting`, stage 6). Receiving capability: `mgmt:capability/billing-service-configuration` (open register 2, Confirmation 23).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The standard billing service, made known as sourced | Which service is the one standard billing service for every product. *Proposed:* Open: what else is handed back (open question 2) | no | Once the Sourcing analyst has decided the billing sourcing result *Proposed:* and the provider has been selected in Shared vendor selection (sourcing contract, preconditions 3 and 4). *Proposed:* Open: whether it waits for the signed contract (open question 2) |
| *Proposed.* That no billing service is sourced yet | That no sourcing result stands | no | On asking |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The billing requirements | What the standard billing service must do for the Management Team's revenue collection. *Proposed:* Open: what they hold (open question 2) | no | Before any billing service is sourced (sourcing contract, precondition 1) |
| *Proposed.* A change to the billing requirements | That the requirements have changed. Open: whether a change reopens the sourcing or a reselection (open question 4) | no | Open |

## Permitted interactions

Kind of interface: **agreed messages**, one each way, between the Technical Team and the Management Team. Neither is an approval gate: no source has Revenue collection & billing operations approve the sourcing result, or Component sourcing approve the requirements.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Revenue collection & billing operations (Management Team) | State and change the billing requirements; *Proposed:* ask which service is the standard billing service; configure the service, hold its data, run billing and collect revenue | Source a second billing service for one product (`tech:catalog/policy/one-standard-billing-service-for-every-product`, point 1). *Proposed:* Open: whether it may decline a sourced service (open question 5) |
| Component sourcing (build or buy) | Source the one standard billing service against the stated requirements; make it known once sourced | Source without stated requirements; configure the service, hold its data, run billing, collect revenue or hold the contract (sourcing contract, guarantees 4 and 5) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Standard billing service | Management Team | In the Management glossary (draft); the Product Team glossary also defines it, in its own words. *Proposed:* Whether one glossary should hold it is open |
| *Proposed.* Billing requirements | Management Team | Owned by Revenue collection & billing operations. Proposed in this run's notes for the Management glossary; what the requirements hold is open |
| *Proposed.* Billing sourcing result | Technical Team | Proposed term; in this run's notes |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A billing service is to be sourced and the billing requirements are not stated | `tech.not-ready.billing-requirements-not-stated` | Revenue collection & billing operations states the requirements |
| *Proposed.* The standard billing service is asked about and none is sourced | `tech.not-found.no-billing-service-sourced` | Waits for, or asks for, the sourcing |
| The Technical Team is asked through this link to configure the service, run billing, collect revenue or hold the contract | `tech.declined.sourcing-holds-no-contract-and-runs-no-billing` | Revenue collection & billing operations configures and collects; Procurement holds the contract |
| A second billing service is asked for one product | `tech.declined.one-standard-billing-service-only` | The product uses the one standard billing service |
| *Proposed.* It is needed what is handed back, or when | `tech.undecided.standard-billing-service-hand-back-not-defined` | Either side stops and raises the open question |

## Links

- Capability contracts on each side: [`billing-service-sourcing.md`](billing-service-sourcing.md); [`shared-vendor-selection.md`](shared-vendor-selection.md). Management Team: [`billing-service-configuration`](../../../management/knowledge-catalog/contracts/billing-service-configuration.md) (its "need for a change" input leaves the Technical Team's billing requirements open).
- Specifications: [`../specifications/billing-service-sourcing.feature`](../specifications/billing-service-sourcing.feature)
- Rules: [`../policies/one-standard-billing-service-for-every-product.md`](../policies/one-standard-billing-service-for-every-product.md)
- Decisions: Technical domain map, scope decision "Billing"; Decisions from review, "Billing component". Management domain map, Decisions from review, "Is the standard billing service part of the finance system?"

## Open questions

1. The two maps word the link differently: "billing requirements ⇄ standard billing service" (Technical) and "Billing requirements out; the standard billing service back" (Management). They are read here as the same two flows; neither wording is preferred.
2. What the billing requirements hold; what is handed back besides which service it is (a contracted service, a service ready to configure, the integration); and whether the hand-back waits for the signed contract held in Procurement.
3. Which Management capability states the billing requirements is open; the service is received in Billing service configuration (Confirmation 23).
4. Whether a change to the billing requirements reopens the sourcing, or leads to a reselection of the provider.
5. Whether Revenue collection & billing operations may decline a sourced service that does not meet its requirements, and what follows.
6. Reviewed by `mgmt-finance-investor-relations` in round 6: it named the receiving capability (open question 3) and agrees with the rest as written.
