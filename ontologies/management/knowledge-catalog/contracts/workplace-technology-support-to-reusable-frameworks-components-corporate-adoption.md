---
id: mgmt:catalog/contract/workplace-technology-support-to-reusable-frameworks-components-corporate-adoption
status: accepted
steward: mgmt:role/workplace-technology-planner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/workplace-technology-support
  to: tech:subdomain/reusable-frameworks-components
  carries: "Corporate adoption of a recommended item, recorded in the register of recommendations and adoptions in Reusable frameworks & components"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/technical/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/workplace-technology-support
  - tech:subdomain/reusable-frameworks-components
  - mgmt:capability/workplace-technology-planning
  - tech:capability/recommendation-and-adoption-register
sources:
  - ontologies/management/domain-models/context-map.md (section 3, Technical Team and Workplace technology & support, corporate adoption)
  - ontologies/technical/domain-models/context-map.md (Reusable frameworks & components, corporate adoption)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-055; R-28; tech4-048)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-040, mgmt5-056, tech5-033; W row mgmt5-080)
  - mgmt:catalog/contract/workplace-technology-planning
  - tech:catalog/contract/recommendation-and-adoption-register
---

# A corporate adoption of a recommended item: cross-domain contract

When an approved workplace technology plan adopts, for the corporation, an item the Technical Team's register of recommendations and adoptions shows as recommended, the adoption is recorded in that register from Workplace technology & support, so that the corporation can be reached later like an adopting team. Written in the fifth open register (work item mgmt5-080) for the row the fourth open register drew (mgmt4-055 (a)), with the sending capability that mgmt5-040 settled. It promises nothing about which items are recommended: that stays the Technical Team's.

## Context-map link realized

| Team | Subdomain | What flows | Direction |
| --- | --- | --- | --- |
| Management Team (Workplace technology & support) | Reusable frameworks & components (Technical Team) | Corporate adoption of a recommended item, recorded in the register of recommendations and adoptions (The Board, R-28; fourth open register, mgmt4-055) | Out of the Management Team, into the Technical Team |

Shown in [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 3, Technical Team table) and mirrored in the Technical Team's context map.

## Owner

The sending side is Workplace technology & support, Shared Operations domain, Management Team: what workplace technology the corporation adopts is decided there. The register and the meaning of an adoption entry are the Technical Team's (`tech:subdomain/reusable-frameworks-components`; owned by `tech-architecture-standards`, which confirms the receiving side, mgmt5-056). A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/workplace-technology-planning`, from `mgmt:operation/workplace-technology-planning/approve-system-requirements` when an approved plan adopts an item from the register (fifth open register, mgmt5-040; closes X22). Receiving capability: `tech:capability/recommendation-and-adoption-register` (operation `tech:operation/recommendation-and-adoption-register/record-adoption`, input "A corporate adoption of a recommended item").

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| A corporate adoption of a recommended item | That the corporation has adopted an item the register shows as recommended: which item, and that the adopter is the corporation | no | Once an approved plan adopts the item |

No event is written. The Workplace technology administrator (`mgmt:role/workplace-technology-administrator`) enters the adoption directly with `record-adoption`, because a corporate adoption has no shipped-component record (R-28; fourth open register, tech4-048). The register is an open host service: adoption is recorded by the adopter, not reported on request.

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| That the item is in the register as recommended | The register entry of the item | no | Before the adoption is recorded |

## Permitted interactions

Kind of interface: an open host service the Technical Team publishes once and the corporation uses by choice. It is not an approval gate on either side.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Workplace technology & support (Workplace technology administrator) | Record the corporation's adoption of an item the register shows as recommended | Record an adoption for a team; add or change a recommendation; record an item the register does not show |
| Reusable frameworks & components (Technical Team) | Hold the adoption in the register; reach the corporation later as an adopter | Approve or decline the corporation's adoption; ask the corporation for a separate report |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Recommendation and adoption register | Technical | One register; a recommendation is not a requirement |
| *Proposed.* Corporate adoption | none (proposed for the Management glossary) | An adoption by the corporation for its own workplace technology, not by a Product Team |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The item is not in the register as recommended | `tech.not-found.recommendation-not-in-register` | Asks the Technical Team about the item, or adopts nothing from the register |
| The adoption is entered into a second register | `tech.declined.one-register-only` | Records it in the one register |

## Links

- Capability contracts on each side: Workplace technology & support: [`workplace-technology-planning`](workplace-technology-planning.md). Technical Team: `tech:catalog/contract/recommendation-and-adoption-register` (input "A corporate adoption of a recommended item").
- Decisions: The Board, R-28; mgmt4-055 (a) and tech4-048 (fourth open register); mgmt5-040, mgmt5-056 and tech5-033 (fifth open register).

## Open questions

1. Proposal (`mgmt-shared-operations`): no event is needed, since the Workplace technology administrator calls the register's own operation; if the Technical Team wants the register driven by events (its tool design, open question 2), an event id is for `tech-architecture-standards` and this team to name together.
2. The approval in `approve-system-requirements` is the Workplace technology planner's; the entry is made by the Workplace technology administrator. Whether the plan approval is enough, or the administrator needs a separate instruction, is not recorded.
