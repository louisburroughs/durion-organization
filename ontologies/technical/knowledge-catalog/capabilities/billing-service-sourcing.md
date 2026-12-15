---
id: tech:catalog/capability/billing-service-sourcing
status: accepted
steward: tech:role/sourcing-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/billing-service-sourcing]
sources:
  - ontologies/technical/domain-models/domain-map.md (Architecture & Standards; Component sourcing (build or buy); scope decision "Billing"; Decisions from review, "Billing component")
  - ontologies/technical/domain-models/context-map.md (Management Team, "billing requirements ⇄ standard billing service"; External parties, "Billing service providers")
  - ontologies/technical/domain-models/journey-map.md (Sourcing and integrating the standard billing service)
  - ontologies/management/domain-models/domain-map.md (Decisions from review, "Is the standard billing service part of the finance system?"; "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?")
  - ontologies/management/domain-models/context-map.md (Technical Team, Revenue collection & billing operations, "Billing requirements out; the standard billing service back")
  - ontologies/management/domain-models/journey-map.md (Contracting a vendor every product depends on)
  - ontologies/business-support/domain-models/domain-map.md (Decisions from review, "Who provides the billing automation?")
  - ontologies/technical/knowledge-graph/graph.yaml (capability, roles and journeys)
  - tech:catalog/policy/one-standard-billing-service-for-every-product
  - tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
  - tech:catalog/contract/shared-vendor-selection
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 15)
---

# Billing service sourcing

Sources the one standard billing service for every product. The billing service is a bought product (Business Support steward-survey decisions, Coaching & Advice 15), so card data and sales-tax handling stay with the provider. It sources; it holds no contract with the provider, configures nothing in the service, runs no billing and collects no revenue.

## Where it sits

Subdomain **Component sourcing (build or buy)**, in the Technical Team's **Architecture & Standards** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- the Management Team's **Revenue collection & billing operations** ("setting of the billing requirements; destination of the service"). The context maps carry it: Technical context map, Management Team, "Component sourcing (build or buy) | billing requirements ⇄ standard billing service | Two-way"; Management context map, "Technical Team | Revenue collection & billing operations | Billing requirements out; the standard billing service back | Two-way".
- the Management Team's **Procurement** ("the contract and the relationship with the billing provider"). The row that reaches Procurement is "Recommendation of vendors every product depends on" (open point 4, 9 December 2026), which [Shared vendor selection](shared-vendor-selection.md) carries, not this capability.
- the Product Team's **Pricing & subscriptions** ("use of the provider for subscriptions and invoices"). Subscriptions are put in place in Pricing & subscriptions, and a non-payment stop is carried out in the billing service by Revenue collection & billing operations (Coaching & Advice 15); neither is this capability's work. No context-map row runs between Component sourcing and Pricing & subscriptions (Open questions 6).
- **Billing service providers**, an external party (Technical context map, External parties: "Billing service providers | Component sourcing (build or buy) | standard billing service | Two-way"), always through an anti-corruption layer: a provider's own product model is translated into Durion's terms at the edge.

## Roles

- **Accountable:** Sourcing analyst (`tech:role/sourcing-analyst`). A person leads; AI helps compare (graph mode reason).
- **Contributing:** Component maintainer (`tech:role/component-maintainer`): "Integration feasibility of candidate billing services".
- **On the requirements side:** Billing operations specialist (`mgmt:role/billing-operations-specialist`) and Financial controller (`mgmt:role/financial-controller`), named in `tech:journey/billing-service-sourcing-and-integration`, stage 1, "Setting of the billing requirements".
- **Named in a journey stage, not on the capability:** Reference architect (`tech:role/reference-architect`), in `mgmt:journey/shared-vendor-contracting`, stage 1; Vendor security liaison (`bss:role/vendor-security-liaison`), in `tech:journey/billing-service-sourcing-and-integration`, stage 2.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "A rare, high-stakes choice involving provider dealings and several teams' agreement; AI helps compare, a person leads."

## Starts when

- Products need a billing service, or the current one must be replaced (`tech:journey/billing-service-sourcing-and-integration`, trigger), and the Management Team's billing requirements have been set (same journey, stage 1; context-map row "billing requirements ⇄ standard billing service").
- In `mgmt:journey/shared-vendor-contracting`, stage 1, "Selection of the vendor", where the vendor is the billing provider.

## Ends when

*Proposed* (shape only; the split with Shared vendor selection is Open questions 1): the Sourcing analyst has decided the **billing sourcing result**, which says which candidate billing services meet the billing requirements and how they compare; the provider has been selected in Shared vendor selection; and the standard billing service has been made known to Revenue collection & billing operations (context-map row, "the standard billing service back"). Contracting, configuration, the integration and the running of billing are other capabilities' work.

## Exceptions

Settled by a recorded decision or a catalog rule:

- **One service for every product.** A second billing service for one product is not sourced ([policy](../policies/one-standard-billing-service-for-every-product.md), point 1).
- **Sourcing holds no contract.** The contract with the provider is held and the relationship owned in Procurement ([policy](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md), point 2).
- **Sourcing runs and configures nothing.** The service's configuration and data sit in Revenue collection & billing operations, staff access to the provider's console in Workplace technology & support (Management domain map, Decisions from review, "Is the standard billing service part of the finance system?"); each product runs its own billing and revenue is collected centrally ([policy](../policies/one-standard-billing-service-for-every-product.md), point 4).
- **A comparison prepared with AI is not a result.** A person leads (graph mode reason; candidate).
- **The billing service is bought.** Building it is not weighed; candidates are bought products (Coaching & Advice 15; Open questions 2, settled).
- **Subscriptions and non-payment stops are not sourcing's.** Pricing & subscriptions puts subscriptions in place; Revenue collection & billing operations carries out a non-payment stop in the billing service (Coaching & Advice 15).

Not settled; each is an open question:

- Which part of choosing the provider is this capability's and which is Shared vendor selection's (Open questions 1).
- What the billing requirements hold, and what is handed back and when (Open questions 3).
- Whose agreement the choice needs (Open questions 4).

## Rules it depends on

- [There is one standard billing service for every product; the Technical Team sources it and provides the integration](../policies/one-standard-billing-service-for-every-product.md) (Technical Team, draft; written with this entry).
- [A vendor every product depends on is selected in Component sourcing; its contract is held in Procurement](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md) (Technical Team, draft).
- [Engineering principles: architecture](../policies/engineering-principles-architecture.md) (accepted), EP-ARC-10.
- Business Support's security and privacy policies are a constraint the Technical Team accepts as it is (repository context-map rule). Vendor security requirements have a Business Support entry (`bss:capability/vendor-security-requirements`); no context-map row brings them to Component sourcing (Open questions 6).
- No law is stated here. The decision names card data (PCI compliance) and sales tax as the reason for a third party; the RAG holds no source for what either requires (see the notes' evidence needed).

## Used by

- `mgmt:journey/shared-vendor-contracting`, "Contracting a vendor every product depends on", stage 1, Selection of the vendor. The specification and contract are written for this journey.
- Also, in the graphs: `tech:journey/billing-service-sourcing-and-integration`, stage 2 (Assessment of billing providers) and stage 3 (Selection of the provider).

## Specification

[`../specifications/billing-service-sourcing.feature`](../specifications/billing-service-sourcing.feature)

## Contract

[`../contracts/billing-service-sourcing.md`](../contracts/billing-service-sourcing.md) (draft). Cross-domain: [`../contracts/component-sourcing-build-or-buy-to-revenue-collection-billing-operations-standard-billing-service.md`](../contracts/component-sourcing-build-or-buy-to-revenue-collection-billing-operations-standard-billing-service.md) (draft, written with this entry).

## Personal data

None is needed. Billing requirements and candidate services are facts about organizations and services. Where a contact person at a provider is named, that is personal data held where the work sits, in Component sourcing; never in this repository. Customers' billing and payment data are not an input: they are held in Revenue collection & billing operations and with the provider.

## Open questions

1. **The split with Shared vendor selection.** Both are used in stage 1 here and in stage 3 of `tech:journey/billing-service-sourcing-and-integration`. This entry proposes that the provider is decided and handed over for contracting in Shared vendor selection and that this capability takes in the requirements, compares the candidate services and hands the service back; no source states the split. If the choice of provider is made here instead, the outcomes of both specifications change.
2. **Third party: decided or expected.** Settled: the billing service is a bought product (Business Support steward-survey decisions, Coaching & Advice 15). Building it is not weighed in Build-or-buy evaluation.
3. **What the billing requirements hold and what comes back.** The row says only "billing requirements ⇄ standard billing service". What "the standard billing service back" hands to Revenue collection & billing operations (a selection, a contracted service, a service ready to configure) and when is not recorded.
4. **Whose agreement the choice needs.** The graph mode reason speaks of "several teams' agreement"; which teams, on what, and how it is recorded is not stated.
5. **Which US states' (and later Canadian provinces') sales-tax handling the provider must support** depends on where customers are, which is not listed (gap, `tech:journey/billing-service-sourcing-and-integration`, stage 2).
6. **Links the graph or a journey has and the context maps do not:** Component sourcing to Pricing & subscriptions (Product Team); vendor security requirements into Component sourcing; the Component maintainer's integration feasibility is inside the domain and needs none.
7. **Order against the checks in stage 2.** In `tech:journey/billing-service-sourcing-and-integration` vendor security requirements are used while providers are assessed, before selection; in `mgmt:journey/shared-vendor-contracting` screening, security and supplier risk come after selection. Which holds is not recorded.
8. **Role question, parked:** who holds the Sourcing analyst role is a role question for the Management domain map's open questions.
