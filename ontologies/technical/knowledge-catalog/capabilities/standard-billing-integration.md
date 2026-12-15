---
id: tech:catalog/capability/standard-billing-integration
status: accepted
steward: tech:role/component-maintainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/standard-billing-integration]
sources:
  - ontologies/technical/domain-models/domain-map.md (Architecture & Standards; Reusable frameworks & components; purpose rule "Practices and tooling, not execution"; scope decisions "Billing" and "Production operations")
  - ontologies/technical/domain-models/context-map.md (Product Teams, "frameworks, standard billing integration"; subdomain link Component sourcing to Reusable frameworks & components)
  - ontologies/technical/domain-models/journey-map.md (Sourcing and integrating the standard billing service; Reselecting the vendor for a shared component)
  - ontologies/product-team/domain-models/domain-map.md (DevOps; Pricing & subscriptions)
  - ontologies/product-team/domain-models/context-map.md (Technical Team, Product engineering, "frameworks, standard billing integration")
  - ontologies/management/domain-models/journey-map.md (Contracting a vendor every product depends on)
  - ontologies/business-support/domain-models/domain-map.md (Decisions from review, "Who provides the billing automation?")
  - ontologies/technical/knowledge-graph/graph.yaml (capability, roles and journeys)
  - tech:catalog/policy/one-standard-billing-service-for-every-product
  - tech:catalog/contract/shared-vendor-selection
  - pt:catalog/contract/billing-integration-operation
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 10)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 15)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-048)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-029)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-19, bss4-073)
---

# Standard billing integration

Provides the integration each product embeds to use the one standard billing service. It provides the integration and its releases; it embeds, deploys and runs nothing in any product, configures nothing in the billing service and collects no revenue.

## Where it sits

Subdomain **Reusable frameworks & components**, in the Technical Team's **Architecture & Standards** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- the Product Team's **Product engineering** ("embedding of the integration in the product"). The context maps carry it: Technical context map, Product Teams, "Reusable frameworks & components | frameworks, standard billing integration | Out to the team"; Product Team context map, "Product engineering | frameworks, standard billing integration | Into the Product Team".
- **Component sourcing (build or buy)**, in the same domain ("sourcing of the billing service being integrated"); context-map row "Component sourcing (build or buy) | Reusable frameworks & components | sourced or built components".
- the Management Team's **Revenue collection & billing operations** ("setting of billing requirements; collection of the revenue"). No context-map row runs between Reusable frameworks & components and Revenue collection & billing operations; the billing requirements arrive in Component sourcing (Open questions 5).

## Roles

- **Accountable:** Component maintainer (`tech:role/component-maintainer`), who approves each change through the one release approval given in Component maintenance and release, and may decline a drafted change here; this capability gives no approval of its own (graph mode reason; tech-048; open register 2, tech2-029).
- **Contributing:** Sourcing analyst (`tech:role/sourcing-analyst`): "Integration design for the selected billing service".
- **On the embedding side:** Product engineer (`pt:role/product-engineer`) and Delivery engineer (`pt:role/delivery-engineer`), named in `tech:journey/billing-service-sourcing-and-integration`, stage 7; in the Product Team's catalog the Delivery engineer approves each change to the embedded integration ([Billing integration operation](../../../product-team/knowledge-catalog/capabilities/billing-integration-operation.md), Product Team, draft).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "Agents can build and update the integration; a role approves each change because it touches revenue collection in every product."

## Starts when

- A billing provider has been selected and contracted and the operational set-up begins (`mgmt:journey/shared-vendor-contracting`, stage 6; `tech:journey/billing-service-sourcing-and-integration`, stage 5).
- A replacement provider has been selected and the integration must reach the new service (`tech:journey/shared-vendor-reselection`, stage 5).
- A product is being set up for billing or for production, or its integration is to change (`mgmt:journey/product-billing-setup`, stage 4; `pt:journey/production-environment-establishment`, stage 5; `pt:journey/billing-integration-change`, stage 2).

## Ends when

A change to the integration has been approved by the Component maintainer and a release containing it, made through Component maintenance and release, is available to every Product Team for embedding; or the change has been declined and no release contains it. Embedding and running the release in a product is the Product Team's work.

## Exceptions

Settled by a recorded decision or a catalog rule:

- **Provided, not run.** The Technical Team runs nothing in production: "each product runs its own billing, and the Management Team collects revenue centrally" ([policy](../policies/one-standard-billing-service-for-every-product.md), point 4; Technical domain map, scope decision "Production operations": "None").
- **One integration, to the one standard billing service.** No integration to a second billing service is provided for one product (same policy, point 1).
- **A release changes no product by itself.** A product changes only when its team embeds the release, on its own accountable role's approval (`pt:catalog/contract/billing-integration-operation`, guarantee 4).
- **A drafted change is not a release.** Each change is approved by a role (graph mode reason; candidate).
- **Released through Component maintenance and release, with one approval.** The integration is built here and released through [Component maintenance and release](component-maintenance-and-release.md); the Component maintainer approves it once, not once here and again at release (steward survey, Architecture & Standards 10). Each released version is entered in the [one register](recommendation-and-adoption-register.md), marked "required by policy" (Architecture & Standards 9 and 10). The one approval is the release approval in Component maintenance and release; this capability builds and changes the integration and has no approval of its own (tech-048, 9 December 2026).

Not settled; each is an open question:

- What is checked before a change is approved (Open questions 1).
- Whether and by when a Product Team must take a release (Open questions 2).
- Whether work on the integration may start before the provider's contract is signed (Open questions 3).
- What billing and payment data the integration handles (Open questions 4).

## Rules it depends on

- [There is one standard billing service for every product; the Technical Team sources it and provides the integration](../policies/one-standard-billing-service-for-every-product.md) (Technical Team, draft).
- [The tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft), point 1: the Technical Team runs nothing in production; its sandboxes are the only environments it runs.
- Business Support's security and privacy policies are a constraint the Technical Team accepts as it is (repository context-map rule; Technical context map, Business Support, "Technical standards | security policies; ... | Two-way"). Which of them the integration must meet is not recorded (Open questions 4).
- [Engineering principles: architecture](../policies/engineering-principles-architecture.md) (accepted), EP-ARC-09, -10 and -11.
- No law is stated here. Card-data and sales-tax rules are the recorded reason the service is most likely a third party's; the RAG holds no source for what they require of an integration (see the notes' evidence needed).

## Used by

- `mgmt:journey/shared-vendor-contracting`, "Contracting a vendor every product depends on", stage 6, Operational set-up. The specification and contract are written for this journey.
- Also, in the graphs: `tech:journey/billing-service-sourcing-and-integration` (stage 5), `tech:journey/shared-vendor-reselection` (stage 5), `mgmt:journey/product-billing-setup` (stage 4), `pt:journey/billing-integration-change` (stage 2) and `pt:journey/production-environment-establishment` (stage 5).

## Specification

[`../specifications/standard-billing-integration.feature`](../specifications/standard-billing-integration.feature)

## Contract

[`../contracts/standard-billing-integration.md`](../contracts/standard-billing-integration.md) (draft). Cross-domain: [`../contracts/reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration.md`](../contracts/reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration.md) (draft, written with this entry).

## Personal data

None is held here. The integration is a component; the Technical Team runs it nowhere, so no customer's billing or payment data passes through anything the Technical Team operates. What data the integration handles once a product embeds and runs it is open (Open questions 4); it is then held in the product, in Revenue collection & billing operations and with the provider, never in this repository.

## Open questions

1. **What is checked before a change is approved.** Conformance to the billing requirements, to Business Support's security and privacy policies and to approved standards, and testing in a sandbox, are not recorded as conditions of approval.
2. **Uptake of a release.** Whether a Product Team must take a new release, by when, and how teams are told. A change every team must make by a fixed date is tracked by the Management Team (Technical domain map, Decisions from review); whether a billing release is ever such a change is not recorded. The Product Team's contract asks the mirror question: "Which changes need the role's approval, in particular a new release of the standard billing integration taken in unchanged".
3. **Before the contract is signed.** The journey orders contract ownership (stage 5) before operational set-up (stage 6); whether the integration may be drafted or tested against the provider's service before the contract is signed is not recorded. For a replacement provider it was decided that the new contract is signed before any product switches over, and the old one ends only when every product has switched or has an agreed fallback (steward survey, Architecture & Standards 15); that gates the switch-over in each product, not work on the integration.
4. **Billing and payment data.** Which facts the integration handles, whether any is held in the product, and which security and privacy policy applies. No source is in the RAG; the Product Team's contract records the same gap. Payment card data is now settled by The Board's answer P-19 (option A, fourth open register, bss4-073, 11 December 2026): Durion holds no card data, and only the provider's token, the last four digits and the card type may pass on, where a report needs it (contract guarantee 9). P-19 is Business Support's rule text and draft; other billing data stays open.
5. **Links the graph has and the context maps do not:** Reusable frameworks & components to Revenue collection & billing operations. The context-map row to Product Teams ends in Product engineering; the Product Team's capability that runs the integration sits in DevOps.
6. **A faulty release.** [Component advisory and withdrawal](component-advisory-and-withdrawal.md) (same subdomain; its open question 5 asks the same) warns adopting teams and corrects or withdraws a component; how it applies to the billing integration, which every product embeds, is not written.
7. **Configuration.** "Billing service configuration exists in both Management and Product Team graphs; the split is not stated" (gap, `tech:journey/billing-service-sourcing-and-integration`, stage 6). What of the configuration the integration fixes for every product is not recorded.
8. **Role question, parked:** who holds the Component maintainer role is a role question for the Management domain map's open questions.
9. **Where the one approval is given.** Decided (steward survey, Architecture & Standards 10; tech-048, 9 December 2026): the integration is released through Component maintenance and release with one approval, and it is the release approval there. This capability's approve operation is removed. Decided (Q-122, open register 2 confirmation apply, confirmed by The Board on 10 December 2026): the publish operation and its event are folded into Component maintenance and release, which emits `tech:event/component-maintenance-and-release/billing-integration-released` for a release of the integration, so a Product Team gets one event for one release.
