---
id: mgmt:domain-model/review/corporate-brand-change
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Changing the corporate brand

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/corporate-brand-change` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-architecture-standards-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-architecture-standards-1` | What stage 5 of mgmt:journey/corporate-brand-change asks of Design system maintenance: is an approved corporate brand change taken into the Technical Team's design systems, is the corporate design system one of them, or do the two stay separate (journey gap; mgmt.undecided.corporate-and-technical-design-system-relation)? | The journey's stage 5 (whether the Design system steward and this capability belong in it) and this specification's outcome (a scenario for carrying a corporate change) |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-architecture-standards-1` | mgmt:subdomain/brand-corporate-communications | tech:subdomain/design-systems-ux-practices | An approved corporate brand change (logos, design system, style guide), for publication and roll-out in mgmt:journey/corporate-brand-change stage 5 |
| `tech-architecture-standards-1` | pt:subdomain/product-design-ux | tech:subdomain/design-systems-ux-practices | Design patterns proven in products, collected for a design system release (tech:journey/design-system-release-and-adoption stage 1); the row 'design methods & systems' runs one way, out to the team |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-architecture-standards-1` | Which accessibility requirements apply to digital interfaces of products sold to customers, and so what a design system's components may help teams meet | US federal and the states where customers are (not listed); Canada federal and provincial differ | Statute and regulator guidance (accessibility), with Legal advice |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-architecture-standards-1` | None new. The open relation between the corporate design system (Management Team, Brand & corporate communications; mgmt:catalog/contract/corporate-brand-stewardship open question 2) and the Technical Team's design systems is the same open question on both sides, not a contradiction; it needs agreement from mgmt-strategy-governance. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-architecture-standards-1` | Whether the Component maintainer must also approve a release of the design system's shared components (tech.undecided.design-system-release-co-approval). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether a released design system, and a team's adoption of it, is a recommendation the one register holds (tech.undecided.what-counts-as-a-recommendation). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Withdrawing or superseding a released design system version and telling adopting teams. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | The existing cross-domain contract tech:catalog/contract/design-systems-ux-practices-to-product-design-ux-design-methods-systems lists 'A design system' as open; its Exposed row and error table should be completed from tech:catalog/contract/design-system-maintenance (guarantees 1, 2, 6; tech.not-found.no-design-system-released, tech.declined.design-system-is-not-a-requirement). Not edited in this run. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | The Technical context map records no coupling pattern for Architecture & Standards to Product Teams. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Who holds the Design system steward role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
