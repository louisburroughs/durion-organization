---
id: tech:catalog/contract/standard-billing-integration
status: accepted
steward: tech:role/component-maintainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/standard-billing-integration
graph_nodes: [tech:capability/standard-billing-integration]
sources:
  - tech:catalog/capability/standard-billing-integration
  - tech:catalog/specification/standard-billing-integration
  - tech:catalog/policy/one-standard-billing-service-for-every-product
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/contract/shared-vendor-selection
  - pt:catalog/contract/billing-integration-operation
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-048)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-029)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-19, bss4-073)
  - tech:catalog/policy/engineering-principles-architecture
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 9)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 15)
---

# Standard billing integration: capability contract

Promises every Product Team, and Revenue collection & billing operations which collects through it, that a released standard billing integration contains only changes the Component maintainer approved and reaches the one standard billing service selected in Component sourcing; and promises that the Technical Team embeds, deploys and runs it in no product, configures nothing in the billing service and collects no revenue. Written for `mgmt:journey/shared-vendor-contracting`, stage 6. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The selected vendor's service, for integration | Which billing service the integration is to reach | Component sourcing (build or buy), same domain (context-map row "sourced or built components"; `tech:catalog/contract/shared-vendor-selection`, guarantee 7) | no | always |
| Integration design for the selected billing service | How the integration is to reach the service | Sourcing analyst (`tech:role/sourcing-analyst`; graph, contributing role) | no | *Proposed:* Open: when it is given is not recorded |
| *Proposed.* The billing requirements | What the integration must make possible for revenue collection | Open: they arrive in Component sourcing from Revenue collection & billing operations; no row brings them to Reusable frameworks & components (entry, open question 5) | no | Open |
| A drafted change to the integration | What is to change in the integration, drafted with AI | Reusable frameworks & components, same subdomain | no | always |
| The release approval | The Component maintainer's release approval, given in Component maintenance and release; the one approval of the integration (guarantee 1; tech-048) | Component maintainer (`tech:role/component-maintainer`), in Component maintenance and release | no | always, before a change is in a release |
| The decline of the change | The Component maintainer's decline of a drafted change, here; a decline only, since this capability gives no approval of its own (guarantee 3; open register 2, tech2-029) | Component maintainer (`tech:role/component-maintainer`) | no | when a drafted change is not accepted |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted change, awaiting approval | The draft | Component maintainer | no |
| A release of the standard billing integration | The integration each product embeds, containing the approved changes; published, and its one event `billing-integration-released` emitted, by Component maintenance and release (`publish-component-release`; Q-122), and read here (`read-integration-release`) | Product engineering, Product Teams (context-map row "frameworks, standard billing integration", out to the team) | no |
| That a change is in no release | That the draft was declined or is not approved | Whoever drafted or asked for the change | no |

Customers' billing and payment data are neither an input nor an output: the Technical Team runs the integration nowhere.

## Preconditions

1. A billing provider has been selected for every product in Component sourcing (specification, first scenario, Given; `tech:catalog/contract/shared-vendor-selection`, guarantee 7). Open: whether the contract with the provider must be signed first (entry, open question 3).
2. A change to the integration has been drafted (first scenario, Given).
3. For a change to be in a release: the Component maintainer has given the release approval in Component maintenance and release (first scenario; tech-048).

## Guarantees

1. A change is in a release of the integration only once the Component maintainer has given the release approval in Component maintenance and release, which is the one approval; this capability gives none of its own ("A change to the integration is released only once the Component maintainer has approved it"; tech-048).
2. A drafted change that is not approved is in no release, and every product keeps the release it embeds ("A drafted change that is not approved is in no release").
3. A declined change does not stand and the released integration is unchanged ("A declined change does not stand").
4. A release is available to every Product Team for embedding (first scenario; context-map row "frameworks, standard billing integration").
5. The integration is provided, not run: the Technical Team embeds, deploys and runs nothing in a product, configures nothing in the billing service and collects no revenue ("The integration is provided to Product Teams and run by them"; `tech:catalog/policy/one-standard-billing-service-for-every-product`, point 4).
6. A release changes no product by itself: a product changes only by its own team's embedding of the release (same scenario; `pt:catalog/contract/billing-integration-operation`, guarantee 4).
7. No integration is provided to a billing service other than the one standard billing service ("No integration is provided to a billing service other than the one standard billing service"; same policy, point 1).
8. A release of the integration is made through Component maintenance and release, and the Component maintainer approves it once, not a second time at release; the released version is entered in the one register marked "required by policy" ("The integration is released through Component maintenance and release with one approval"; steward survey, Architecture & Standards 10). The one approval is the release approval in `tech:capability/component-maintenance-and-release`; this capability builds and changes the integration and has no approval of its own, and its approve operation is removed (tech-048, 9 December 2026). This capability publishes no release and emits no release event: the publish operation and its event are folded into Component maintenance and release, which emits `tech:event/component-maintenance-and-release/billing-integration-released` for a release of the integration, so a Product Team gets one event for one release (Q-122, confirmed 10 December 2026; that contract's guarantee 14).
9. The integration is built so that payment card data stays with the billing provider: card numbers, security codes and other card authentication data are not passed into any Durion store, report, log or AI-agent context. Only the provider's reference token, the last four digits and the card type may pass on, and only where a report needs it. This follows The Board's answer P-19 (option A, fourth open register, bss4-073, 11 December 2026). That answer is rule text for Business Support's privacy requirements and security policy, which own it; it is cited here, not set, and is draft. No scenario states it yet.

It promises nothing about what was checked before approval, about when a Product Team takes a release, or about what billing data other than card data the integration handles once a product runs it (open questions 1, 2 and 4).

## Error behaviour

The first two codes exist in the team's `errors.md` or are proposed by Billing service sourcing in this run; the rest are new and are proposed in this run's notes. No scenario covers the `undecided` and `not-found` rows. Since the fold (Q-122), a release that is not approved is refused in Component maintenance and release with `tech.not-ready.component-release-not-approved`, and the rows for the provided-not-run decline, the checks before release and release uptake are raised there, at `publish-component-release`; they stay listed here because they state this capability's promises. `tech.not-ready.billing-integration-release-not-approved` is no longer raised (retirement proposed in the second confirmation cycle).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A change is to be drafted or released and no billing provider has been selected | `tech.not-found.no-shared-vendor-selected` | Nothing is released (precondition 1) | Has the provider selected in Shared vendor selection |
| An integration to a billing service other than the standard one is asked for | `tech.declined.one-standard-billing-service-only` | No such integration is provided (guarantee 7) | The product embeds the standard billing integration |
| The Component maintainer declines a drafted change | `tech.declined.billing-integration-release-change-not-accepted` | The change is in no release; the released integration is unchanged (guarantee 3) | Changes the draft and proposes it again |
| A drafted change is asked about, approved or declined and none exists | `tech.not-found.billing-integration-draft-not-found` | Nothing is changed | Has the change drafted |
| *Proposed.* A release is asked for and none has been published | `tech.not-found.no-billing-integration-released` | Nothing is returned as a release; a draft is not returned in its place | Waits for, or asks for, a release |
| The capability is asked to embed, deploy or run the integration in a product, to configure the billing service, to give access to the provider's console, or to collect revenue | `tech.declined.integration-is-provided-not-run` | None of it is done here (guarantee 5) | The Product Team's DevOps embeds and runs; Revenue collection & billing operations configures and collects; Workplace technology & support for console access |
| *Proposed.* A change is to be released and it is needed what must be checked first (billing requirements, security and privacy policy, approved standards, testing) | `tech.undecided.billing-integration-checks-before-release` | Nothing is treated as checked by assumption | Stops and raises the open question (entry, open question 1) |
| *Proposed.* It is needed whether, or by when, a Product Team must take a release, or how teams are told | `tech.undecided.billing-integration-release-uptake` | The release stays available; no product is changed (guarantee 6) | Stops and raises the open question (entry, open question 2) |
| *Proposed.* It is needed whether work on the integration may start before the provider's contract is signed | `tech.undecided.integration-before-contract-signed` | Nothing is released on an assumption | Stops and raises the open question (entry, open question 3) |
| *Proposed.* It is needed what billing and payment data the integration handles, other than payment card data (settled by P-19, guarantee 9), or which security and privacy policy it must meet | `tech.undecided.billing-integration-data-handling` | Nothing is assumed about the data | Stops and raises the open question (entry, open question 4) |

## Rules enforced

- `tech:catalog/policy/one-standard-billing-service-for-every-product`: guarantees 5 and 7, and the first two declined errors.
- [tech:catalog/policy/tools-development-sandboxes-are-non-production](../policies/tools-development-sandboxes-are-non-production.md) (point 1): guarantee 5.
- Open register tech-048 and open register 2 tech2-029: precondition 3, guarantees 1 to 3.
- [`tech:catalog/policy/engineering-principles-architecture`](../policies/engineering-principles-architecture.md) (EP-ARC-09, -10, -11), named by the accepted specification. Which term each enforces is open.

## Related capabilities

Edges to other capabilities of `mgmt:journey/shared-vendor-contracting`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Standard billing integration | requires | Shared vendor selection (`tech:capability/shared-vendor-selection`) | Precondition 1 holds only because of that contract's guarantee 7 ("The selected vendor's service is made known for integration in Reusable frameworks & components") |
| Billing integration operation (`pt:capability/billing-integration-operation`) | requires | Standard billing integration | Its contract's first input ("The standard billing integration") and precondition 1 hold only because a release exists (guarantee 4 here) |
| Shared vendor contract ownership (`mgmt:capability/shared-vendor-contract-ownership`) | precedes | Standard billing integration | Order only: stage 5 before stage 6. Whether a signed contract is a precondition is open (entry, open question 3) |
| Standard billing integration | parallel_with | Billing service configuration (`mgmt:capability/billing-service-configuration`) | Same stage; no source makes one wait for the other |
| Standard billing integration | precedes | Component maintenance and release (`tech:capability/component-maintenance-and-release`) | The integration is released through that capability (steward survey, Architecture & Standards 10); replaces the parallel_with edge reported in that contract |

No edge to Billing provider management or Company software administration (same stage) is reported: no source shows either giving this capability anything or taking anything from it. The order-only edge from Billing service sourcing is reported in that contract.

## Links

- Capability entry: [`../capabilities/standard-billing-integration.md`](../capabilities/standard-billing-integration.md)
- Specification: [`../specifications/standard-billing-integration.feature`](../specifications/standard-billing-integration.feature)
- Rules: [`../policies/one-standard-billing-service-for-every-product.md`](../policies/one-standard-billing-service-for-every-product.md); [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md)
- Decisions: Technical domain map, scope decisions "Billing" and "Production operations"; Business Support domain map, Decisions from review, "Who provides the billing automation?"
- Cross-domain contracts it relies on: [`reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration.md`](reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration.md) (draft, written with this contract). On the embedding side: [`billing-integration-operation`](../../../product-team/knowledge-catalog/contracts/billing-integration-operation.md) (Product Team).

## Open questions

1. What is checked before a change is approved (entry, open question 1).
2. Uptake of a release: whether and by when a team must take it, and how teams are told (entry, open question 2). Guarantee 6 says only that a release changes no product by itself.
3. Whether the provider's contract must be signed before work on the integration starts (entry, open question 3): precondition 1 asks only for the selection.
4. What billing and payment data the integration handles and which policy applies (entry, open question 4). Payment card data is settled by The Board's answer P-19 (guarantee 9); other billing data, and the Business Support policy entry that will carry P-19's text, are still open.
5. The billing requirements reach Reusable frameworks & components on no context-map row; the row to Product Teams ends in Product engineering while the capability that runs the integration sits in DevOps (entry, open question 5).
6. What follows a faulty release (entry, open question 6).
7. No law is stated. Card-data and sales-tax rules that bear on an integration (US: federal and the states involved, not listed; Canada differs federally and by province) have no source in the RAG.
8. Decided (tech-048, 9 December 2026): the one approval is the release approval in Component maintenance and release; the approve operation of this capability's tool design is removed (entry, open question 9).
9. Decided (Q-122, confirmed 10 December 2026): the publish operation and the event `tech:event/standard-billing-integration/billing-integration-released` are removed from this capability's tool design; the release is published, and `tech:event/component-maintenance-and-release/billing-integration-released` emitted, in Component maintenance and release.
