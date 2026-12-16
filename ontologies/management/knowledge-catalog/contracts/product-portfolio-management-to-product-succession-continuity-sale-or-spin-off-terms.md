---
id: mgmt:catalog/contract/product-portfolio-management-to-product-succession-continuity-sale-or-spin-off-terms
status: accepted
steward: mgmt:role/portfolio-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/product-portfolio-management
  to: pt:subdomain/product-succession-continuity
  carries: "The signed terms of a product's sale or spin-off that bind the hand-over (what transfers, to whom, and by when) and the approved IP assignment; never the price or negotiation papers"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/product-portfolio-management
  - pt:subdomain/product-succession-continuity
  - mgmt:capability/product-sale-and-spin-off
  - mgmt:capability/ip-ownership-and-assignment-approval
  - pt:capability/product-handover
sources:
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-066, label A)
  - ontologies/management/domain-models/reviews/open-register-4/ROUND-2-OUTCOME.md (pt4-066)
  - mgmt:catalog/capability/product-sale-and-spin-off
  - mgmt:catalog/contract/product-sale-and-spin-off
  - mgmt:catalog/contract/above-limit-contract-signature
  - mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
---

# Product portfolio management to Product succession & continuity, terms of a sale or spin-off: cross-domain contract

Promises the Product Team whose product is sold or spun off that it receives, once the transaction is signed, the terms that bind its hand-over (what transfers, to whom, and by when) and the approved IP assignment, and nothing of the price or the negotiation.

## Context-map link realized

The row was agreed in the fourth open register (pt4-066, option a, label A, 11 December 2026): Product portfolio management (Management Team) to Product succession & continuity (Product Team), out to the team, in both teams' maps. It is drawn by `context-map-cartographer` in the same apply; the existing two-way retirement row (Q-139) and Product Team context-map line 253 are unchanged.

## Owner

Product portfolio management subdomain, Strategy & Governance domain, Management Team. It owns the meaning of the terms passed on. Product succession & continuity (Product Evolution domain, Product Team) is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capabilities: `mgmt:capability/product-sale-and-spin-off` (the signed terms) and `mgmt:capability/ip-ownership-and-assignment-approval` (the approved assignment). On the Product Team side the graph has `pt:capability/product-handover`.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The terms that bind the hand-over | What transfers (the product and what goes with it), to whom (the buyer or the spin-off), and by when, as the signed transaction contracts state them | *Proposed:* Open: the terms may name people who move with the product (see Permitted interactions) | Once the transaction contracts are signed by someone who may bind the company (`above-limit-contract-signature`, guarantee 7; `product-sale-and-spin-off`, precondition 5) |
| The approved IP assignment | That the assignment of the product's intellectual property is approved, and what it assigns | no | Once the Management Team has approved it (`mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing is required on this row | The row runs out to the team only | no | n/a |

## Permitted interactions

Kind of interface: a service to the team, given as an agreed message; not an approval gate on anything the team decides.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Product portfolio management | Pass on the signed terms that bind the hand-over and the approved IP assignment | Pass the price, the negotiation papers or anything not signed; decide through this link whether any member moves with the product |
| Product succession & continuity (Product Team) | Receive the terms and the assignment and plan the hand-over by them | Treat an unsigned draft as binding |

Any member who moves with the product joins the receiving team only by that team's consensus on membership, which is a hiring decision (pt4-044; K-03, K-04). A privacy check comes before customer personal data goes to a buyer outside Durion, and records under a legal hold do not leave until the hold is dealt with (pt3-039, carried in Product handover by `pt-product-evolution`).

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| IP assignment | Management | As used in IP ownership and assignment approval |
| Product handover | Product Team | What the team does with the terms |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The terms are asked for and the transaction is not signed | `mgmt.not-ready.product-sale-not-decided` | The team waits; nothing is passed on before signature |
| The IP assignment is asked for and is not approved | `mgmt.not-ready.ip-assignment-not-approved` | The team waits; the intellectual property does not pass |
| The sale is abandoned | `mgmt.withdrawn.product-sale-abandoned` | Nothing is handed over; the team keeps running its product |

## Links

- Capability contracts on each side: Product portfolio management: [`product-sale-and-spin-off`](product-sale-and-spin-off.md). Product Team: `pt:catalog/contract/product-handover` (Product Evolution).
- Rules: [`../policies/ip-assignment-reserved-to-the-management-team.md`](../policies/ip-assignment-reserved-to-the-management-team.md)

## Open questions

1. No event id is named for the terms or the assignment; none is invented here.
2. Whether the signed terms may name people who move with the product, and so carry personal data.
3. Settled (fourth open register, pt4-066): `pt-product-evolution` consented to the row as labelled A.
