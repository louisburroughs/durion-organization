---
id: mgmt:catalog/contract/product-portfolio-management-to-product-succession-continuity-cover-for-a-product-whose-team-cannot-run-it
status: accepted
steward: mgmt:role/portfolio-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/product-portfolio-management
  to: pt:subdomain/product-succession-continuity
  carries: "Cover for a product whose team cannot run it"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/product-portfolio-management
  - pt:subdomain/product-succession-continuity
  - mgmt:capability/product-cover-arrangement
sources:
  - ontologies/management/domain-models/context-map.md (section 3, Other Durion teams, Product Teams and Product portfolio management)
  - ontologies/product-team/domain-models/context-map.md (section 4, Management Team)
  - ontologies/management/domain-models/domain-map.md (Product portfolio management; Decisions from review, cover)
  - ontologies/product-team/domain-models/domain-map.md (Decisions from review, what is reserved in an emergency)
  - mgmt:catalog/capability/product-cover-arrangement
  - mgmt:catalog/specification/product-cover-arrangement
  - mgmt:catalog/contract/product-cover-arrangement
  - mgmt:catalog/policy/product-cover-arranged-case-by-case-in-portfolio
  - ontologies/management/domain-models/reviews/open-register-2/ (Q-052)
---

# Product portfolio management to Product succession & continuity, cover for a product: cross-domain contract

Promises a Product Team that cannot run its product that the cover the Management Team arranges for it is made known to the team, with when it starts, and that the end of cover and the team that runs the product again are made known too.

## Context-map link realized

The two maps word the ends differently; both are quoted and neither is chosen.

- Management context map, section 3, Other Durion teams (`ontologies/management/domain-models/context-map.md`): Product Teams | Product portfolio management | "Cover for a product whose team cannot run it" | Out to the team.
- Product Team context map, section 4, Management Team (`ontologies/product-team/domain-models/context-map.md`): Product succession & continuity | "Cover for a product whose team cannot run it" | Into the Product Team.

The Management map names the Product Teams as a whole; the Product Team map names Product succession & continuity as the receiving subdomain. This contract uses the latter.

## Owner

Product portfolio management subdomain, Strategy & Governance domain, Management Team. It owns the meaning of the cover arranged. Product succession & continuity (Product Evolution domain, Product Team) is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `mgmt:capability/product-cover-arrangement`. On the Product Team side the graph has `pt:capability/product-handover` and `pt:capability/product-continuity-planning`.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The cover arranged | Which people keep the product running, and from when. Event `mgmt:event/product-cover-arrangement/cover-arranged` | yes (the people who cover); where the record is held is open | When the arrangement is recorded (cover contract, guarantees 1 and 2) |
| The return of the product to a team | That cover has ended and which team runs the product again. Event `mgmt:event/product-cover-arrangement/product-returned-to-team` (open register 2, Q-052) | no | When a team takes the product back (cover contract, guarantee 5) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing is required on this row | The row runs out to the team only. The report that the team cannot run its product, and the continuity plan, reach Product portfolio management on no recorded row (open question 2) | no | Open |

## Permitted interactions

Kind of interface: a service to the team, given as an agreed message. Arranging cover is reserved to the Management Team in an emergency (Product Team domain map, Decisions from review); it is not a routine approval gate, and the team asks no permission on it.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Product portfolio management | Tell the team the cover arranged and when it ends | Decide the product's succession, transfer or retirement, or rebuild the team, through this link; *Proposed:* pass more about the people who cover than the team needs to hand the product over |
| Product succession & continuity (Product Team) | Receive the cover arranged and hand the product to it; receive the return of the product, with the hand-back of what changed while it was in cover, which the cover's Continuity steward gives and the receiving team's Continuity steward acknowledges (P-38, R-13) | Treat the cover as a decision on the product's future, or change the arrangement: it is the Management Team's |

Whether the team may object to a person arranged as cover is Open (open question 3).

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Cover (for a product) | Management | Proposed there; the Management Team's to confirm |
| Product handover | Product Team | What the team does with the cover arranged |
| Continuity plan | Product Team | |
| *Proposed.* Return of the product to a team | Management | *Proposed* name for the end of cover (stage 6 of `mgmt:journey/product-cover-arrangement`) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* The cover is asked about for a product with none recorded | `mgmt.not-found.cover-arrangement-not-found` | The team asks whether cover is being arranged |
| *Proposed.* No suitable person is available | `mgmt.not-found.no-person-available-for-cover` | Open |
| *Proposed.* A person arranged withdraws while covering | `mgmt.withdrawn.cover-person-declined` | Open: the team is told; what follows is not recorded |
| *Proposed.* The cover is to end and nothing defines what shows that a team can take the product back | `mgmt.undecided.product-return-readiness-not-defined` | The cover stays in place; the open question is raised |

## Links

- Capability contracts on each side: Product portfolio management: [`product-cover-arrangement`](product-cover-arrangement.md). Product Team: `pt:catalog/contract/product-handover` (Product Evolution).
- Specifications: [`../specifications/product-cover-arrangement.feature`](../specifications/product-cover-arrangement.feature)
- Rules: [`../policies/product-cover-arranged-case-by-case-in-portfolio.md`](../policies/product-cover-arranged-case-by-case-in-portfolio.md)
- Decisions: Management domain map, Decisions from review, "Which Management subdomain arranges cover for a product whose team cannot run it?"; Product Team domain map, Decisions from review, "What is reserved to the Management Team in an emergency?"

## Open questions

1. The maps name different receiving ends (Product Teams; Product succession & continuity). Neither is chosen beyond using the subdomain the Product Team map names.
2. No row carries the report that a team cannot run its product, or its continuity plan, into Product portfolio management.
3. Whether the team may object to a person arranged as cover, and which facts about the people who cover the team receives.
4. Needs agreement from `pt-product-evolution`: this contract states the Product Team's side only as the maps state it. `pt-product-evolution` agrees the Product Team side as stated, with the events and the hand-back added (round 6).
