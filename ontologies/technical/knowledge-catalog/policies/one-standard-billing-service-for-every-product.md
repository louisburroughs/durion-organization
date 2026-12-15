---
id: tech:catalog/policy/one-standard-billing-service-for-every-product
status: accepted
steward: tech:role/sourcing-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [tech:subdomain/component-sourcing-build-or-buy, tech:subdomain/reusable-frameworks-components, tech:capability/billing-service-sourcing, tech:capability/standard-billing-integration]
rule_kind: application-policy
sources:
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/management/domain-models/domain-map.md
  - mgmt:rag/organizational-operating-model
---

# There is one standard billing service for every product; the Technical Team sources it and provides the integration

Billing is standardized across products. The Technical Team sources the one service and provides the integration each product embeds; it runs no billing.

## Statement

1. **One service.** Billing stays standardized: there is one standard billing service for every product.
2. **Sourced in the Technical Team.** The service is sourced in Component sourcing (build or buy).
3. **Most likely a third party.** The service is most likely a third-party service, so that card data (PCI compliance) and sales-tax handling stay with the provider. "Most likely" is the recorded wording: it is an expectation, not a decided outcome.
4. **Integration provided, not run.** The Technical Team provides the integration each product embeds (Reusable frameworks & components). It runs nothing in production: each product runs its own billing, and the Management Team collects revenue centrally.
5. **Also card payments a product takes from its own customers.** The standard billing decision also covers them: they go through a bought, processor-neutral payment service, and card data stays with the provider (The Board, 15 December 2026).

## Where it comes from

- Technical Team domain map, Component sourcing (build or buy): "Billing stays **standardized** across products, most likely as a third-party service so that card data (PCI compliance) and sales-tax handling stay with the provider."
- Technical Team domain map, Scope decisions, "Billing": "One standard billing service for every product, most likely a third party to keep PCI compliance and sales-tax handling out of Durion. The Technical Team sources it and provides the integration each product embeds. The Management Team collects revenue centrally."
- Technical Team domain map, Decisions from review, "Billing component": "**Standardized**, most likely a third-party service, to avoid PCI compliance and sales-tax handling."
- Business Support domain map, Decisions from review, "Who provides the billing automation?": "The **Technical Team** sources one standard billing service, most likely a third party so card payments (PCI) and sales tax stay with the provider. Each product embeds it. The Technical Team runs nothing: each product runs its own billing, and the Management Team collects revenue centrally."
- Operating model (evidence, a working draft), "Billing and revenue collection".
- Technical Team context map: Management Team, "Component sourcing (build or buy) | billing requirements ⇄ standard billing service | Two-way"; Product Teams, "Reusable frameworks & components | frameworks, standard billing integration | Out to the team".

- The Board, 15 December 2026, Technical domain map, Decisions from review, "What do the engineering principles leave for The Board? (15 December 2026)", point (2): "the standard billing decision also covers card payments a product takes from its own customers: they go through a bought, processor-neutral payment service and card data stays with the provider."

## Standing of this entry

A policy, not an invariant: a choice Durion has recorded, which a later decision could change. The domain maps it cites are themselves `status: draft`. It states no requirement of any card-data standard or sales-tax law: the RAG holds no source for them, in any jurisdiction (US federal and state; Canada federal and provincial).

The contract with the provider and the relationship with it are not in this rule: see [A vendor every product depends on is selected in Component sourcing; its contract is held in Procurement](shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md).

## Not settled by this rule

- Whether the billing service, apart from card payments (bought: The Board, 15 December 2026), is decided as a third party or only expected, and so whether building it remains an option to weigh.
- What the billing requirements hold, and what "the standard billing service back" hands to Revenue collection & billing operations, and when.
- Which US states' (and later Canadian provinces') sales-tax handling the provider must support: it depends on where customers are, which is not listed.
- Whether a product may ever bill outside the standard service (an exception), and where such a request would be decided.
- Which configuration of the service is central billing's and which is a Product Team's.

## Governs

- [`../capabilities/billing-service-sourcing.md`](../capabilities/billing-service-sourcing.md)
- [`../capabilities/standard-billing-integration.md`](../capabilities/standard-billing-integration.md)
