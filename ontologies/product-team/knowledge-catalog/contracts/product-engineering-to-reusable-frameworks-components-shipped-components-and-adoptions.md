---
id: pt:catalog/contract/product-engineering-to-reusable-frameworks-components-shipped-components-and-adoptions
status: accepted
steward: pt:role/product-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/product-engineering
  to: tech:subdomain/reusable-frameworks-components
  carries: shipped-component records, read for adoption; component adoptions recorded in the register
  maps: [ontologies/product-team/domain-models/context-map.md, ontologies/technical/domain-models/context-map.md]
graph_nodes: [pt:subdomain/product-engineering, tech:subdomain/reusable-frameworks-components]
sources:
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/context-map.md
  - pt:catalog/contract/shipped-component-inventory
  - tech:catalog/contract/recommendation-and-adoption-register
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-061, tech4-048)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-033)
  - ontologies/management/domain-models/reviews/open-register-5/README.md (pt5-027, W)
---

# Product engineering to Reusable frameworks & components, shipped components and adoptions: cross-domain contract

Promises Reusable frameworks & components (Technical Team) two things on one widened row: it may read a product's shipped-component record to see what the product adopted, and the team's Product engineer records the team's adoptions of recommended items in the Technical Team's register of recommendations and adoptions. Nothing else is asked of the team: adoptions are read, not reported (Architecture & Standards 9; R-28; fourth open register, pt4-061 and tech4-048 (a); fifth open register, tech5-033 option A, contract (2)).

## Context-map link realized

- Product Team context map, section 4, Technical Team: "Product engineering | Shipped-component records, read for adoption; component adoptions recorded in the recommendation and adoption register by the adopting team's Product engineer (R-28; fourth open register, pt4-061) | Out to the Technical Team".
- Technical context map: "Reusable frameworks & components | Shipped-component records, read for adoption; component adoptions recorded in the recommendation and adoption register by the adopting team's Product engineer (R-28; fourth open register, pt4-061) | Into the Technical Team".

## Owner

Product engineering (Product Team, Product Development) owns the meaning of what the product ships: the shipped-component record is the team's own (`pt:catalog/contract/shipped-component-inventory`). It governs this contract as the side that exposes it. Reusable frameworks & components is its customer and keeps the register, whose entries are its own (`tech:catalog/contract/recommendation-and-adoption-register`). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The product's shipped-component record | The third-party and open-source components and versions the product ships, generated at each build | no | After each build (`shipped-component-inventory`, `record-shipped-components`) |
| A component adoption | That the product embeds an item the register shows as recommended, recorded by the team's Product engineer in the register (`tech:operation/recommendation-and-adoption-register/record-adoption`) from the shipped-component record | no | When the record shows a recommended item; a team's own purchase of a recommended component is recorded the same way, never from the purchase order (pt2-018) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing | Nothing flows back on this row; the register's own use (warnings, upgrade help) travels on other rows | no | n/a |

## Permitted interactions

An **agreed message** between two teams. It is not an approval gate: it approves nothing in a product and asks nothing more of the team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Product engineering; Product engineer | Expose the shipped-component record; record the team's adoptions in the register | Be asked for a separate adoption report |
| Reusable frameworks & components | Read the shipped-component record for adoption; keep the register entries | Change the shipped-component record; require a component; treat the register as the shipped-component record |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Shipped component inventory | Product Team | The record `shipped-component-inventory` keeps, called the shipped-component record on the row |
| Recommendation and adoption register | Technical Team | The one register (R-28) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* The record is read before any build has generated it | `pt.not-ready.shipped-component-inventory-not-generated` | Waits for the next build |
| A component is looked for and the product does not ship it | `pt.not-found.shipped-component-not-found` | Records no adoption |

## Links

- Capability contracts on each side: [`shipped-component-inventory.md`](shipped-component-inventory.md); Technical side: `tech:catalog/contract/recommendation-and-adoption-register`.
- No event: the record is read and the adoption is recorded by the Product engineer directly in the register.
- Decisions: R-28 (third open register); fourth open register, pt4-061 and tech4-048 (a); fifth open register, tech5-033 option A and pt5-027.

## Open questions

1. Which tooling generates the shipped-component record, and on which row it comes in (`shipped-component-inventory` contract open question 3).
2. Needs agreement from `tech-delivery-practices-tooling` and `tech-architecture-standards` (pt5-027).
