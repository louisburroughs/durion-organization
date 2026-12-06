---
id: pt:domain-model/review/help-content-update
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Keeping help content in step with the product

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/help-content-update` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-architecture-standards-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-architecture-standards-1` | Does accessibility practice guidance cover help content and training, so that the Education content author can use it at stage 4 of pt:journey/help-content-update, and by which context-map row does it reach Customer onboarding & education? Or does stage 4 need a Product Team capability for the accessibility of help content? | The journey's stage 4 (its recorded gap) and this capability's scope; a new context-map row in both teams' maps if covered |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-architecture-standards-1` | tech:subdomain/design-systems-ux-practices | pt:subdomain/customer-onboarding-education | Accessibility practice for help content and training (pt:journey/help-content-update stage 4); the only row runs to Product design & UX |
| `tech-architecture-standards-1` | tech:subdomain/design-systems-ux-practices | tech:subdomain/technical-standards | An accessibility requirement for the standards path (graph note on tech:role/standards-proposer; tech:journey/design-and-accessibility-practice-update stage 3); the Technical context map records no links for Design systems & UX practices inside the team (same domain, so a shared model is allowed, but nothing is recorded) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-architecture-standards-1` | Which digital accessibility laws and standards apply to Durion's products and to help content and training customers use, and whether a practice may be relied on to meet them | US federal; the US states where customers are (not listed) | Federal statute and regulator guidance on digital accessibility; state law; Business Support Legal advice |
| `tech-architecture-standards-1` | Where Canada differs on digital accessibility for products and help content | Canada federal and the provinces involved (not listed) | Federal and provincial accessibility statutes and regulator guidance |
| `tech-architecture-standards-1` | Which published accessibility standard the practice draws on (the graph mode reason says 'published accessibility standards') | International standards body, as referenced by US and Canadian law | Standards body publication; needs a host added to the research allow-list |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-architecture-standards-1` | The cross-domain contract tech:catalog/contract/design-systems-ux-practices-to-product-design-ux-design-methods-systems exposes design methods only; accessibility practice should be added to its Exposed table and graph_nodes, or the row reworded to name it. Not edited here (written by an earlier run). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Which accessibility laws and standards the practice draws on, and that no capability watches accessibility law (gap on tech:journey/design-and-accessibility-practice-update stage 1). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether the Technical Team demonstrates accessibility practice on a team's own design or content, and by which link (graph role note of tech:role/design-system-steward). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether accessibility practice and its adoption are recorded in the one register. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Practice involving testing with people with disabilities, and the Business Support privacy requirements it carries; needs agreement from bss-data-management-security. | ontologies/business-support/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Withdrawing or replacing superseded accessibility practice and telling adopting teams. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What the hand-over of an accessibility requirement to the Standards proposer holds and what comes back. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
