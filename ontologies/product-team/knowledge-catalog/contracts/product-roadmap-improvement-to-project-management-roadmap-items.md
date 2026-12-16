---
id: pt:catalog/contract/product-roadmap-improvement-to-project-management-roadmap-items
status: accepted
steward: pt:role/roadmap-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/product-roadmap-improvement
  to: pt:subdomain/project-management
  carries: roadmap items
  maps: [ontologies/product-team/domain-models/context-map.md]
graph_nodes: [pt:subdomain/product-roadmap-improvement, pt:subdomain/project-management]
sources:
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/capability/roadmap-item-handoff
  - pt:catalog/specification/roadmap-item-handoff
  - pt:catalog/contract/roadmap-item-handoff
  - pt:catalog/contract/work-planning
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 18)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-55, pt3-060)
---

# Product roadmap & improvement to Project management, roadmap items: cross-domain contract

Promises Project management (Product Team, Management domain) that the roadmap items it receives from Product roadmap & improvement (Product Team, Product Evolution) are agreed improvements, each confirmed as saying what the team meant, ready to be planned into work. The link is inside one team but between two of its domains, so only an agreed message crosses.

## Context-map link realized

- Product Team context map, section 1, Subdomain connections: "Product roadmap & improvement | Project management | roadmap items | Roadmap items are planned into work" (`ontologies/product-team/domain-models/context-map.md`).

The graph gives the same link as Roadmap item handoff's relation to Project management, "destination of roadmap items to plan", and Work planning's relation to Product roadmap & improvement, "source of roadmap items".

## Owner

The meaning of "roadmap item" sits in Product roadmap & improvement (Product Team, Product Evolution), the providing side of this contract. Project management is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Roadmap items | Agreed improvements, defined and confirmed, each with its measurable intended result and, for an imposed change, any binding date, to be planned into work | *Proposed:* no (*Proposed*: an item names an improvement, not a customer or a member) | Once the Roadmap steward has confirmed them (`pt:catalog/contract/roadmap-item-handoff`, guarantee 1) |

What an item holds beyond its intended result and any binding date is Open (question 1).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing recorded | The map shows nothing flowing back on this link. Progress and trade-offs go from Project management to Consensus decisions & escalation, not here | no | Open (question 3) |

## Permitted interactions

An **agreed message** between two domains of one team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Product roadmap & improvement | Hand on roadmap items from the roadmap the team agreed, once each is confirmed | Hand on a draft, or anything not in the agreed roadmap; plan work or match work to a member |
| Project management | Plan the items into work (Work planning) | Change the agreed roadmap, its order or what an item means through planning (`pt:catalog/contract/work-planning`, guarantee 5); a trade-off goes to the team's consensus |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Roadmap item | Product Team | In the glossary; "What an item holds is not recorded" |
| Roadmap (agreed roadmap) | Product Team | In the glossary |
| Planned work | Product Team | In the glossary; what Project management makes of the items |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* Roadmap items are looked for and none have been handed on | `pt.not-found.roadmap-item-not-found` | Waits, or asks the Roadmap steward; Work planning has nothing to plan from (`pt.not-ready.nothing-to-plan-from`) |
| *Proposed.* A drafted item is offered before it is confirmed | `pt.not-ready.roadmap-item-not-confirmed` | Does not plan from it |
| Planning is used to change the roadmap | `pt.declined.planning-changes-no-roadmap-or-commitment` (Work planning's code) | Takes the change or trade-off to the team's consensus decision |
| *Proposed.* The team agrees a new order after items were handed on | `pt.undecided.handed-off-item-after-new-order` | Stops and raises the open question; drops no planned work on an assumption |

## Links

- Capability contracts on each side: [`roadmap-item-handoff.md`](roadmap-item-handoff.md); [`work-planning.md`](work-planning.md).
- Specifications: [`../specifications/roadmap-item-handoff.feature`](../specifications/roadmap-item-handoff.feature); [`../specifications/work-planning.feature`](../specifications/work-planning.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions: decisions from the steward survey, Product Evolution 3 and 18; third open register P-55 (pt3-060)

## Open questions

1. What a roadmap item holds. *Settled in part:* every item states a measurable intended result (Product Evolution 18) in five parts: one named measure and its source, baseline at hand-off, target, when it is checked, no personal data (third open register P-55, pt3-060, 10 December 2026). Anything else it holds is not recorded.
2. What becomes of items already handed on, and of work planned from them, when the team agrees a new order.
3. Whether anything flows back on this link (for example, that an item has been planned). The map shows one direction only. Needs agreement from `pt-management`.
4. Whether items are pushed when confirmed or read when planning starts.
