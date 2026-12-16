---
id: tech:catalog/contract/design-systems-ux-practices-to-product-design-ux-design-methods-systems
status: accepted
steward: tech:role/design-system-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/design-systems-ux-practices
  to: pt:subdomain/product-design-ux
  carries: "design methods & systems"
  maps:
    - ontologies/technical/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - tech:subdomain/design-systems-ux-practices
  - pt:subdomain/product-design-ux
  - tech:capability/design-method-guidance
  - tech:capability/design-system-maintenance
sources:
  - "ontologies/technical/domain-models/context-map.md (Other Durion teams, Product Teams: Design systems & UX practices | design methods & systems | Out to the team)"
  - "ontologies/product-team/domain-models/context-map.md (Other Durion teams, Technical Team: Product design & UX | design methods & systems | Into the Product Team)"
  - "ontologies/technical/domain-models/domain-map.md (Design systems & UX practices; purpose; Decisions from review, 'Who covers design and user experience?')"
  - "ontologies/product-team/domain-models/domain-map.md (Product design & UX; Decisions from review, 'Who covers design and user experience?')"
  - tech:catalog/capability/design-method-guidance
  - tech:catalog/specification/design-method-guidance
  - tech:catalog/contract/design-method-guidance
  - tech:catalog/contract/design-system-maintenance
---

# Design methods and systems: cross-domain contract

Design systems & UX practices makes design methods and design systems available to each Product Team's Product design & UX, which uses them where they help in designing its own product. Written from Design method guidance (`pt:journey/feature-delivery`, stage 3); the row also carries design systems, from Design system maintenance.

## Context-map link realized

- Technical context map, Other Durion teams, Product Teams: "Design systems & UX practices | design methods & systems | Out to the team" (`ontologies/technical/domain-models/context-map.md`).
- Product Team context map, Other Durion teams, Technical Team: "Product design & UX | design methods & systems | Into the Product Team" (`ontologies/product-team/domain-models/context-map.md`).

The two maps word what crosses the same way, and both show it one way, into the Product Team.

## Owner

Design systems & UX practices subdomain, Architecture & Standards domain, Technical Team. It owns the meaning of the methods and systems it offers. Product design & UX is its customer and owns its product's design and its own design system (Product Team domain map, Product design & UX). A subdomain says where the responsibility lives; the accountable role is a separate question. The coupling pattern for Architecture & Standards to Product Teams is not recorded in the Technical context map (open question 2).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| An offered design method | A design or UX method a Product Team may use in its own design work | no | *Proposed:* Once the Design system steward has accepted it (capability contract, precondition 2) |
| A released design system version | A reusable design system version containing only changes the Design system steward checked, released in Component maintenance and release | no | Once released in Component maintenance and release (design-system-maintenance contract, guarantees 1, 6 and 7; tech-048) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing from Product design & UX to make a method available | The team takes up a method by its own choice | no | Open: whether a team asks for a demonstration, and by which link (open question 3) |

## Permitted interactions

This is a **service** from the Technical Team to the Product Teams, never an approval gate in either direction (`CLAUDE.md`, context-map design rules).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Design systems & UX practices | Make accepted methods available; *Proposed:* say what a method is for and what it is not | Design a team's product; approve or reject a team's design; require a team to use a method (only standards approved in Standards bind) |
| Product design & UX (Product Team) | Use an offered method where it helps, *Proposed:* adapt it, or not use it | Ask the Technical Team to design its product or approve its design |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Design method | none | Proposed in this run's notes for the Technical glossary |
| *Proposed.* Design system | none | No glossary defines it; the Management glossary has corporate brand terms only. Proposed in this run's notes |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* A method is asked for that has not been accepted | `tech.not-ready.design-method-not-accepted` | Waits for it |
| *Proposed.* Methods are asked for and none has been offered | `tech.not-found.no-design-method-offered` | Carries on with its own design methods |
| The Technical Team is asked to design a feature or approve a design | `tech.declined.products-are-designed-by-the-product-team` | Designs its own feature |
| A method is treated as binding on the team | `tech.declined.design-method-is-not-a-requirement` | Looks to approved standards for requirements |

## Links

- Capability contracts on each side: Technical: [`design-method-guidance`](design-method-guidance.md). Product Team: [`user-experience-design`](../../../product-team/knowledge-catalog/contracts/user-experience-design.md) (methods) and [`product-design-system-upkeep`](../../../product-team/knowledge-catalog/contracts/product-design-system-upkeep.md) (released design systems and accessibility practice).
- Specifications: [`../specifications/design-method-guidance.feature`](../specifications/design-method-guidance.feature)
- Rules: none in a catalog.
- Decisions: Technical and Product Team domain maps, Decisions from review, "Who covers design and user experience?"

## Open questions

1. The row also carries design systems (Design system maintenance, now in Exposed). Whether accessibility practice is added to this contract or needs its own row is open (accessibility-practice-guidance entry, open question 3); for help content it reaches Customer onboarding & education on its own row (Customer Experience 11).
2. The Technical context map's domain coupling table records no pattern for Architecture & Standards to Product Teams.
3. Whether a team may ask for a demonstration of a method on its own feature, and by which link; the row runs one way. Needs agreement from `pt-product-development`.
4. How the corporate design system (Management Team, Brand & corporate communications) relates to the Technical Team's design systems is undecided (`mgmt.undecided.corporate-and-technical-design-system-relation`).
