---
id: pt:catalog/contract/devops-to-enterprise-risk-delivery-risk
status: retired
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/devops
  to: mgmt:subdomain/enterprise-risk
  carries: delivery risk
  maps: [ontologies/product-team/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [pt:subdomain/devops, mgmt:subdomain/enterprise-risk]
sources:
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - pt:catalog/contract/release-deployment
  - mgmt:catalog/capability/enterprise-risk-register
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-029)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 10)
---

# DevOps to Enterprise risk, delivery risk: cross-domain contract

> **Retired on 10 December 2026** (open register 2, confirmation 10; `pt2-036`, `mgmt2-048`). The Board confirmed that `pt:capability/release-deployment` `relates_to` `mgmt:subdomain/enterprise-risk` is removed and this contract retired: delivery risk reaches Enterprise risk only inside the team's risk report, from the periodic delivery-risk input of Release planning and rollback (`pt:catalog/contract/release-planning-and-rollback`, guarantee 10; open register, pt-029). Nothing below is in force; the text is kept as history. Release deployment no longer raises or emits anything on this link.

Promises Enterprise risk (Management Team) that a Product Team's delivery risk reaches it from DevOps, in the team's own terms. An agreed message out of the team; it gives Enterprise risk no approval over a release.

## Context-map link realized

- Product Team context map, section 4, Management Team: "DevOps | delivery risk | Out to the Management Team" (`ontologies/product-team/domain-models/context-map.md`).
- Management context map: "Product Teams | Enterprise risk | Delivery risk | Into the Management Team" (`ontologies/management/domain-models/context-map.md`).

The maps word what crosses the same way (only the capital letter differs); the Management map names "Product Teams" without a subdomain.

## Owner

DevOps (Product Team, Product Development) owns the product's deployment and so the meaning of the delivery risk it reports; it governs this contract as the side that exposes it. Enterprise risk is its customer and translates the report into the enterprise risk taxonomy in its own anti-corruption layer (`mgmt:catalog/capability/enterprise-risk-register`). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Delivery risk | The risk the team's delivery of releases to production carries, in the team's own terms. Open: what it is (open question 1) | no | Open: when it is reported is not defined (gap, `pt:journey/production-release`, stage 7) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing on this link | The enterprise risk taxonomy is Enterprise risk's own; the team does not have to adopt it | no | n/a |

## Permitted interactions

An **agreed message** out of the Product Team, not an approval gate.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| DevOps | Report its delivery risk in its own terms | Report on another team's delivery |
| Enterprise risk | Record and translate the report into its taxonomy | Approve, stop or schedule a release; require the team to use the taxonomy |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Delivery risk | Product Team | Proposed in this run; not in a glossary yet. The Management Team may read it differently: Open |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| It must be said what delivery risk is reported, or when | `pt.undecided.delivery-risk-content` | Raises the open question with the team |

## Links

- Capability contracts on each side: [`release-deployment.md`](release-deployment.md); Management side: `mgmt:catalog/capability/enterprise-risk-register` (its contract was not checked for this link).
- Specifications: [`../specifications/release-deployment.feature`](../specifications/release-deployment.feature) (no scenario covers the report, because what is reported is not defined).
- Rules: none.
- Decisions: none beyond the context-map rows.

## Open questions

1. What delivery risk is, and when it is reported (gap, `pt:journey/production-release`, stage 7).
2. Which Product Team role sends it (`mgmt:catalog/capability/enterprise-risk-register`, open question 3).
3. How it differs from "Product and delivery risk", which Product portfolio management passes to Enterprise risk inside the Management Team (`mgmt:catalog/contract/product-portfolio-management-to-enterprise-risk-product-and-delivery-risk`).
