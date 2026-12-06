---
id: tech:catalog/contract/packaging-dissemination-to-product-engineering-packaged-reusable-assets
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/packaging-dissemination
  to: pt:subdomain/product-engineering
  carries: "packaged reusable assets"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [tech:subdomain/packaging-dissemination, pt:subdomain/product-engineering]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, tech:catalog/capability/adoption-support, tech:catalog/specification/adoption-support, tech:catalog/contract/adoption-support, tech:catalog/contract/adoption-documentation, tech:catalog/policy/one-register-of-recommendations-and-adoptions, tech:catalog/policy/tools-development-sandboxes-are-non-production]
---

# Packaging & dissemination to Product engineering, packaged reusable assets: cross-domain contract

Promises every Product Team that packaged reusable assets are published once, with demonstration and help to adopt them on request, and that taking one up is the team's own choice and its own work; the Technical Team approves, requires and runs nothing in the team's product.

## Context-map link realized

- Technical Team context map, section 4, Product Teams: "Packaging & dissemination | packaged reusable assets | Out to the team" (`ontologies/technical/domain-models/context-map.md`).
- Product Team context map, Technical Team: "Product engineering | packaged reusable assets | Into the Product Team" (`ontologies/product-team/domain-models/context-map.md`).

The two maps word what crosses identically. The Technical map names no Product Team subdomain; the receiving subdomain is taken from the Product Team map. The Technical graph relates Adoption support to the Product Team's Product Evolution domain instead ("destination of packaged reusable assets") (open question 2).

## Owner

Packaging & dissemination (Technical Team, Experimentation & Innovation) owns the meaning of a packaged reusable asset and of the help offered with it. Product engineering (Product Team, Product Development) is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `tech:capability/adoption-support`; the asset itself comes from Innovation packaging and its documentation from Adoption documentation, in the same subdomain. No Product Team capability contract is named as the receiver (open question 3).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| A packaged reusable asset | A packaged innovation, ready for teams to pick up. What a package holds is not recorded (Technical glossary, "Packaged innovation") | no | Once packaged and its adoption documentation approved (`tech:catalog/contract/adoption-documentation`). Open: how teams learn of it (open question 4) |
| A demonstration | The asset shown working, in a tools-development sandbox | no | When a team asks to see it (adoption support contract, guarantee 1) |
| Adoption help | Help while the team adopts the asset | no | Once the team has decided by its own consensus to adopt (adoption support contract, precondition 3) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The team's request | That a team asks to see an asset or for help | no | For a demonstration or help |
| The team's decision to adopt | That the team has decided to adopt the asset | no | For help during implementation |

Nothing is recorded as flowing back on this row: it runs one way, into the Product Team. Whether a team's adoption is confirmed back, and by which route it reaches the register, is open (open question 5).

## Permitted interactions

Kind of interface: a **service** the Technical Team publishes once for every Product Team (Technical context map, section 2, "Open host service": "Teams adopt them because they help, not because they must"). It is never an approval gate (context-map design rules).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Packaging & dissemination | Publish a packaged asset; demonstrate it; help a team that has decided to adopt it | Approve, require or stop a team's adoption; do work in a team's product; run anything in production (`tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 1); record an adoption in the register on its own (`tech:catalog/policy/one-register-of-recommendations-and-adoptions`) |
| Product engineering | Take up an asset or not; ask for a demonstration or for help; implement the asset in its own product | Nothing on this row binds the team; only Standards-approved standards bind (Technical domain map, purpose) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Packaged innovation | Technical Team | In the glossary (draft). "Packaged reusable asset", the row's wording, is in no glossary; proposed in this run's notes |
| Adoption | Technical Team | In the glossary (draft). The Product Team glossary has no entry |
| Adoption documentation | Technical Team | In the glossary (draft) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| Help during implementation is asked before the team has decided to adopt | `tech.not-ready.team-has-not-chosen-to-adopt` | Decides by its own consensus, then asks again; a demonstration is still available |
| Documentation is asked for an asset and none has been approved | `tech.not-found.adoption-documentation-not-found` (existing) | Waits for the documentation, or asks for a demonstration |
| The Technical Team is asked through this link to approve, require or stop an adoption, to work in the product, to run something in production, or to record the adoption | `tech.declined.outside-adoption-support` | Decides and implements itself; the adoption reaches the register by Innovation adoption reporting (route open) |

## Links

- Capability contracts on each side: [`adoption-support.md`](adoption-support.md); [`adoption-documentation.md`](adoption-documentation.md). Product Team: none named (open question 3).
- Specifications: [`../specifications/adoption-support.feature`](../specifications/adoption-support.feature)
- Rules: [`../policies/one-register-of-recommendations-and-adoptions.md`](../policies/one-register-of-recommendations-and-adoptions.md); [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md)
- Decisions: Technical domain map, purpose ("Demonstrate, don't police") and scope decision "Production operations".

## Open questions

1. Whether a recommended framework or component not packaged here reaches a team on this row or on "frameworks, standard billing integration" (Reusable frameworks & components); adoption help for it is promised in `tech:journey/agent-framework-recommendation`, stage 6. Needs agreement from `tech-architecture-standards`.
2. Where the row ends on the Product Team side: Product engineering (both context maps) or Product Evolution (Technical graph). Needs agreement from `pt-product-development` and `pt-product-evolution`.
3. Which Product Team capability receives assets and help; none is named in the journeys beyond Feature implementation and Shipped component inventory (`tech:journey/innovation-adoption-by-a-team`, stage 4).
4. How teams learn that an asset is published: "No capability names how a release is announced to the teams" (gap, `tech:journey/innovation-packaging-and-release`, stage 6).
5. Whether an adoption is confirmed back to the Technical Team, and by which row; the register's own contract records the same gap.
6. Needs agreement from `pt-product-development`: the Product Team side is stated only as its context map states it.
