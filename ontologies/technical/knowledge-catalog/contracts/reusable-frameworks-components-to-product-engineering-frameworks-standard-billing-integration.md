---
id: tech:catalog/contract/reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration
status: accepted
steward: tech:role/component-maintainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/reusable-frameworks-components
  to: pt:subdomain/product-engineering
  carries: "frameworks, standard billing integration"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [tech:subdomain/reusable-frameworks-components, pt:subdomain/product-engineering]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, ontologies/product-team/domain-models/domain-map.md, tech:catalog/capability/standard-billing-integration, tech:catalog/specification/standard-billing-integration, tech:catalog/contract/standard-billing-integration, tech:catalog/policy/one-standard-billing-service-for-every-product, pt:catalog/contract/billing-integration-operation, "ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 10)", "ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-19, bss4-073)", tech:catalog/contract/component-maintenance-and-release]
---

# Reusable frameworks & components to Product engineering, frameworks and standard billing integration: cross-domain contract

Promises every Product Team that a release of the standard billing integration it takes from the Technical Team contains only changes the Component maintainer approved and reaches the one standard billing service; and leaves embedding, deploying and running it to the Product Team. The row also carries frameworks: that half is released by Component maintenance and release (`tech:catalog/contract/component-maintenance-and-release`).

## Context-map link realized

- Technical Team context map, section 4, Product Teams: "Reusable frameworks & components | frameworks, standard billing integration | Out to the team" (`ontologies/technical/domain-models/context-map.md`).
- Product Team context map, Technical Team: "Product engineering | frameworks, standard billing integration | Into the Product Team" (`ontologies/product-team/domain-models/context-map.md`).

The two maps word what crosses identically.

## Owner

Reusable frameworks & components (Technical Team, Architecture & Standards) owns the meaning of the standard billing integration and its releases. Product engineering (Product Team, Product Development) is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `tech:capability/standard-billing-integration`; a release is published, and its one event `tech:event/component-maintenance-and-release/billing-integration-released` emitted, by `tech:capability/component-maintenance-and-release` (Q-122, the billing-integration fold, confirmed by The Board on 10 December 2026; that contract's guarantee 14). On the Product Team side the capability that embeds and runs the integration is `pt:capability/billing-integration-operation`, which sits in DevOps, not in Product engineering where the row ends (open question 1).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| A release of the standard billing integration | The integration each product embeds, containing the approved changes | no | Once the Component maintainer has approved the changes in it (integration contract, guarantees 1 and 4) |
| *Proposed.* That no release exists yet | That nothing has been published | no | On asking |
| A release of a shared framework or component | The component as products may embed it, identified by its version | no | Once the Component maintainer has approved it (`tech:catalog/contract/component-maintenance-and-release`, guarantee 5) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing is recorded as flowing back on this row | The row is one-way, out to the Product Team | no | Open: whether a team reports which release it has embedded, or a fault it has found (open question 2). The Technical Team keeps a register of what it has recommended and who adopted it (Technical domain map), which is another capability's |

## Permitted interactions

Kind of interface: a **service** the Technical Team publishes once for every Product Team (context map, "Open host service"). It is never an approval gate: a Product Team embeds a release on its own accountable role's approval, and the Technical Team approves nothing in a product. For billing only, what is embedded is not a free choice: billing stays standardized (`tech:catalog/policy/one-standard-billing-service-for-every-product`, point 1).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Reusable frameworks & components | Publish a release of the integration once its changes are approved; say which release is current | Embed, deploy or run the integration in a product; configure the billing service; collect revenue (integration contract, guarantee 5); provide an integration to a second billing service (guarantee 7) |
| Product engineering, and the Product Team's DevOps | Take a release; embed and run it in its own product on its own approval (`pt:catalog/contract/billing-integration-operation`, guarantee 4); ask which release is current | Bill through a service other than the standard billing service. *Proposed:* Open: whether it may change the integration it embeds (open question 3) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Standard billing integration | Technical Team | In the Technical glossary. The Product Team's contract describes it as "The component that embeds the standard billing service in a product"; its glossary has the related term "Embedded billing integration" |
| *Proposed.* Standard billing service | Product Team | In the Product Team glossary (candidate term); the Management glossary also defines it, in its own words. Whether one glossary should hold it is open |
| *Proposed.* Release (of the integration) | Technical Team | Proposed term; in the Technical glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* A release is asked for and none has been published | `tech.not-found.no-billing-integration-released` | Waits for, or asks for, a release; its own side raises `pt.not-ready.billing-integration-not-running` until one is embedded |
| The Technical Team is asked through this link to embed, deploy or run the integration, to configure the billing service or to collect revenue | `tech.declined.integration-is-provided-not-run` | The Product Team's DevOps embeds and runs; Revenue collection & billing operations configures and collects |
| An integration to a billing service other than the standard one is asked for | `tech.declined.one-standard-billing-service-only` | The product embeds the standard billing integration |
| *Proposed.* It is needed whether, or by when, a team must take a release | `tech.undecided.billing-integration-release-uptake` | Either side stops and raises the open question |
| *Proposed.* It is needed what billing and payment data the integration handles, other than payment card data (card data stays with the provider; only its token, the last four digits and the card type may pass on: The Board, P-19, fourth open register) | `tech.undecided.billing-integration-data-handling` | Either side stops and raises the open question |

## Links

- Capability contracts on each side: [`standard-billing-integration.md`](standard-billing-integration.md); Product Team: [`billing-integration-operation`](../../../product-team/knowledge-catalog/contracts/billing-integration-operation.md).
- Specifications: [`../specifications/standard-billing-integration.feature`](../specifications/standard-billing-integration.feature)
- Rules: [`../policies/one-standard-billing-service-for-every-product.md`](../policies/one-standard-billing-service-for-every-product.md)
- Decisions: Technical domain map, scope decision "Billing"; Product Team domain map, DevOps ("including its pipelines and embedded billing integration").

## Open questions

1. The row ends in Product engineering; the Product Team's capability that embeds and runs the integration sits in DevOps (its contract lists "the standard billing integration from the Technical Team" among hand-overs with no row ending in DevOps). Which subdomain is the customer is for the two teams' maps.
2. Whether anything comes back: which release a product has embedded, or a fault a team has found.
3. Whether a Product Team may change the integration it embeds, and whether a new release taken in unchanged needs its accountable role's approval (the Product Team's contract, open question 6).
4. Whether and by when a team must take a release, and how teams are told of one.
5. Needs agreement from `pt-product-development`: the Product Team side is stated only as its context map and its contract of Billing integration operation state it.
