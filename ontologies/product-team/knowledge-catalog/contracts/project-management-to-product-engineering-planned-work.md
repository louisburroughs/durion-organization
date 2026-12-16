---
id: pt:catalog/contract/project-management-to-product-engineering-planned-work
status: accepted
steward: pt:role/work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/project-management
  to: pt:subdomain/product-engineering
  carries: planned work
  maps: [ontologies/product-team/domain-models/context-map.md]
graph_nodes: [pt:subdomain/project-management, pt:subdomain/product-engineering]
sources:
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/capability/work-planning
  - pt:catalog/specification/work-planning
  - pt:catalog/contract/work-planning
---

# Project management to Product engineering, planned work: cross-domain contract

Promises Product engineering (Product Team, Product Development) that the work it takes up as planned work comes from a plan that has been approved. The link is inside one team but between two of its domains (Management and Product Development), so only an agreed message crosses.

## Context-map link realized

- Product Team context map, section 1, Subdomain connections: "Project management | Product engineering | planned work | The team plans and coordinates its own engineering work" (`ontologies/product-team/domain-models/context-map.md`).

The graph gives the same link as the relation of `pt:capability/work-planning` to Product engineering: "destination of planned work". The journey *Feature implementation and release* starts from it ("Project management hands planned work from an agreed roadmap item to the team", journey map).

## Owner

Project management (Product Team, Management domain) owns the meaning of "planned work" (domain map, Project management: "turning roadmap items into planned work"). Product engineering is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.) Both are the same team's: "The team manages its own projects; there is no project manager role above it."

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The planned work | The work the team has planned for itself, from an approved plan | no (*Proposed:* it names the work, not a member) | Once the plan that holds it is approved (`pt:catalog/contract/work-planning`, guarantees 1 and 2) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing recorded | The map shows nothing flowing back on this row. Progress is tracked in Project management (the candidate capability Progress tracking); how it is gathered from Product engineering is Open (question 1) | no | Open |

## Permitted interactions

An **agreed message** between two domains of one team. It is not an approval gate and gives no one authority over a member.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Project management | Make the planned work of an approved plan available, and the changed planned work when a new plan is approved | *Proposed:* Give work from a draft that is not approved as planned work; assign work to a member (who does the work is Commitment and capacity matching) |
| Product engineering | Read the planned work and build to it | Change the planned work or the roadmap (a trade-off goes to the team's consensus through Trade-off reporting) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Planned work | Product Team | In the glossary, draft. What a piece of planned work is (its size or kind) is not recorded |
| *Proposed.* Work plan | Product Team | Proposed in this run; not in a glossary yet |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| Planned work is asked for and the team has none | `pt.not-found.planned-work-not-found` | Waits for a plan to be drafted and approved |
| *Proposed.* Only a draft exists that is not approved | `pt.not-ready.work-plan-not-approved` | Waits; a draft is not planned work |
| *Proposed.* It matters how the members approve a plan | `pt.undecided.work-plan-approval-by-members` | Stops and raises the open question (question 2) |

## Links

- Capability contracts on each side: [`work-planning.md`](work-planning.md); Product engineering side: [`feature-implementation.md`](feature-implementation.md) and [`user-experience-design.md`](user-experience-design.md) (input "The planned work").
- Specifications: [`../specifications/work-planning.feature`](../specifications/work-planning.feature)
- Rules: none in a catalog governs the link. [`consensus-not-voting`](../invariants/consensus-not-voting.md) governs the trade-offs that are not settled on this link.
- Decisions: Product Team domain map, Management domain row "Project management". No "Decisions from review" row concerns the link.

## Open questions

1. Whether anything flows back from Product engineering on this link: progress, or a view on whether the planned work can be built. The map shows one direction only. Needs agreement from `pt-product-development`.
2. How the members approve a plan (`pt:catalog/contract/work-planning`, open question 3).
3. Whether planned work that is not engineering work (for example the steps of a product retirement done in other subdomains) crosses on a link of its own. No context-map row carries it. Needs agreement from `pt-product-evolution`, `pt-product-development`, `pt-customer-experience`, `pt-go-to-market` and `pt-finance`.
4. Whether Product engineering is told when the planned work changes or reads it on its own schedule.
