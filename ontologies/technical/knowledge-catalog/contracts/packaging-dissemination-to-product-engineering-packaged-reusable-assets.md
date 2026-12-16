---
id: tech:catalog/contract/packaging-dissemination-to-product-engineering-packaged-reusable-assets
status: accepted
steward: tech:role/innovation-disseminator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/packaging-dissemination
  to: pt:subdomain/product-engineering
  carries: "packaged reusable assets"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [tech:subdomain/packaging-dissemination, pt:subdomain/product-engineering]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, tech:catalog/capability/adoption-support, tech:catalog/specification/adoption-support, tech:catalog/contract/adoption-support, tech:catalog/contract/adoption-documentation, tech:catalog/contract/adopter-fault-notification, tech:catalog/contract/innovation-packaging, tech:catalog/policy/one-register-of-recommendations-and-adoptions, tech:catalog/policy/tools-development-sandboxes-are-non-production]
---

# Packaging & dissemination to Product engineering, packaged reusable assets: cross-domain contract

Promises every Product Team that packaged reusable assets are published once, with demonstration and help to adopt them on request, and that taking one up is the team's own choice and its own work; the Technical Team approves, requires and runs nothing in the team's product.

## Context-map link realized

- Technical Team context map, section 4, Product Teams: "Packaging & dissemination | packaged reusable assets; for a packaged innovation outside the maintained reusable set, a warning of a fault in it, then the corrected package or notice that it is withdrawn; advice, the team decides (steward survey EI 3; open register, tech-046; The Board, R-47) | Out to the team" (`ontologies/technical/domain-models/context-map.md`).
- Product Team context map, Technical Team: "Product engineering | packaged reusable assets; for a packaged innovation outside the maintained reusable set, a fault warning, then the corrected package or notice of withdrawal, from Packaging & dissemination; advice, the team decides (steward survey EI 3; open register, tech-046; The Board, R-47) | Into the Product Team" (`ontologies/product-team/domain-models/context-map.md`).

The two maps word what crosses almost identically ("a warning of a fault in it" / "a fault warning"). The Technical map names no Product Team subdomain; the receiving subdomain is taken from the Product Team map. The Technical graph relates Adoption support to the Product Team's Product Evolution domain instead ("destination of packaged reusable assets") (open question 2).

## Owner

Packaging & dissemination (Technical Team, Experimentation & Innovation) owns the meaning of a packaged reusable asset and of the help offered with it. Product engineering (Product Team, Product Development) is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `tech:capability/adoption-support`; the asset itself comes from Innovation packaging and its documentation from Adoption documentation, in the same subdomain; for a packaged innovation outside the maintained reusable set, the fault warning comes from Adopter fault notification and the corrected package or notice of withdrawal from Innovation packaging, also in the same subdomain. No Product Team capability contract is named as the receiver (open question 3).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| A packaged reusable asset | A packaged innovation, ready for teams to pick up. *Proposed:* What a package holds is not recorded (Technical glossary, "Packaged innovation") | no | Once packaged and its adoption documentation approved (`tech:catalog/contract/adoption-documentation`). *Proposed:* Open: how teams learn of it (open question 4) |
| A demonstration | The asset shown working, in a tools-development sandbox | no | When a team asks to see it, once the Innovation generalizer has confirmed that it honestly shows the value (Experimentation & Innovation 6; The Board, R-51); an architecture is shown in Architecture demonstration instead |
| Adoption help | Help while the team adopts the asset | no | Once the team has decided by its own consensus to adopt (adoption support contract, precondition 3) |
| A fault warning, then the corrected package or notice of withdrawal | For a packaged innovation outside the maintained reusable set: a warning of a confirmed fault, with guidance; then the corrected package, or notice that it is withdrawn; advice, the team decides | no | Once the warning is approved (`tech:catalog/contract/adopter-fault-notification`); once the correction or withdrawal is approved (`tech:catalog/contract/innovation-packaging`, guarantee 9) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The team's request | That a team asks to see an asset or for help | no | For a demonstration or help |
| The team's decision to adopt | That the team has decided to adopt the asset | no | For help during implementation |

Nothing is recorded as flowing back on this row: it runs one way, into the Product Team. An adoption reaches the register when the adopting team's Product engineer records it there (R-28; pt4-061); nothing flows back on this row.

## Permitted interactions

Kind of interface: a **service** the Technical Team publishes once for every Product Team (Technical context map, section 2, "Open host service": "Teams adopt them because they help, not because they must"). It is never an approval gate (context-map design rules).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Packaging & dissemination | Publish a packaged asset; demonstrate it; help a team that has decided to adopt it; for a packaged innovation outside the maintained reusable set, warn adopting teams of a confirmed fault and send the corrected package or notice of withdrawal (EI 3; tech-046; R-47) | Approve, require or stop a team's adoption; do work in a team's product; run anything in production (`tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 1); record an adoption in the register on its own (`tech:catalog/policy/one-register-of-recommendations-and-adoptions`) |
| Product engineering | Take up an asset or not; ask for a demonstration or for help; implement the asset in its own product | Nothing on this row binds the team; only Standards-approved standards bind (Technical domain map, purpose) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Packaged innovation | Technical Team | In the glossary (draft). *Proposed:* "Packaged reusable asset", the row's wording, is in no glossary; proposed in this run's notes |
| Adoption | Technical Team | In the glossary (draft). The Product Team glossary has no entry |
| Adoption documentation | Technical Team | In the glossary (draft) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* Help during implementation is asked before the team has decided to adopt | `tech.not-ready.team-has-not-chosen-to-adopt` | Decides by its own consensus, then asks again; a demonstration is still available |
| *Proposed.* Documentation is asked for an asset and none has been approved | `tech.not-found.adoption-documentation-not-found` (existing) | Waits for the documentation, or asks for a demonstration |
| The Technical Team is asked through this link to approve, require or stop an adoption, to work in the product, to run something in production, or to record the adoption | `tech.declined.outside-adoption-support` | Decides and implements itself; the team's Product engineer records the adoption in the register (R-28) |

## Links

- Capability contracts on each side: [`adoption-support.md`](adoption-support.md); [`adoption-documentation.md`](adoption-documentation.md). Product Team: none named (open question 3).
- Specifications: [`../specifications/adoption-support.feature`](../specifications/adoption-support.feature)
- Rules: [`../policies/one-register-of-recommendations-and-adoptions.md`](../policies/one-register-of-recommendations-and-adoptions.md); [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md)
- Decisions: Technical domain map, purpose ("Demonstrate, don't police") and scope decision "Production operations"; steward survey, Experimentation & Innovation 3 and 6; open register, tech-046; The Board, R-28, R-47 and R-51.

## Open questions

1. Whether a recommended framework or component not packaged here reaches a team on this row or on "frameworks, standard billing integration" (Reusable frameworks & components); adoption help for it is promised in `tech:journey/agent-framework-recommendation`, stage 6. Needs agreement from `tech-architecture-standards`.
2. Where the row ends on the Product Team side: in Product engineering, as both context maps say (`pt-product-development`); the Technical graph's relation of Adoption support to Product Evolution is the one to align. Needs agreement from `pt-product-evolution`.
3. Which Product Team capability receives assets and help; none is named in the journeys beyond Feature implementation and Shipped component inventory (`tech:journey/innovation-adoption-by-a-team`, stage 4).
4. How teams learn that an asset is published: "No capability names how a release is announced to the teams" (gap, `tech:journey/innovation-packaging-and-release`, stage 6).
5. *Settled* (The Board, R-28; pt4-061): the adopting team's Product engineer records an adoption in the register; nothing is confirmed back on this row.
6. Needs agreement from `pt-product-development`: the Product Team side is stated only as its context map states it.
