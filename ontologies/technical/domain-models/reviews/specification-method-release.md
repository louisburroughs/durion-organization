---
id: tech:domain-model/review/specification-method-release
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Releasing specification and contract methods

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/specification-method-release` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-architecture-standards-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-architecture-standards-1` | Does ADR practice sit in Architecture decision practice (ADRs) (ADR method and templates) or in Specification & contract methods (ADR and DDR practice), or is it split, ADRs to the Reference architect and DDRs to the Specification practice coach as the role descriptions suggest? | A capability's owner (the ADR part of tech:capability/adr-and-ddr-practice or this capability), and stage 3 of tech:journey/specification-method-release and stage 1 of tech:journey/architecture-decision-recording, which each use both capabilities. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-architecture-standards-1` | tech:subdomain/architecture-decision-practice-adrs | pt:subdomain/product-engineering | The ADR method and templates a Product Team uses to record its own architecture decisions (graph relates_to; no row in the Technical or Product Team context map). |
| `tech-architecture-standards-1` | tech:subdomain/architecture-decision-practice-adrs | tech:subdomain/specification-contract-methods | The ADR method, for alignment with the DDR practice, and the DDR practice back (graph relates_to 'overlap to settle'; no row in the Technical context map, which allows only agreed messages between domains). |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-architecture-standards-1` | Within the Technical Team, not cross-team: the Technical domain map places 'ADR and DDR practice' in Specification & contract methods and 'How architecture decisions are recorded' in Architecture decision practice (ADRs); tech:capability/adr-and-ddr-practice and tech:capability/adr-method-and-templates both claim ADR method. Reported in for_steward; not resolved. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-architecture-standards-1` | How the ADR method reaches Product Teams: no context-map row from Architecture decision practice (ADRs) to Product Teams; needs a row in both teams' maps if agreed. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | How teams learn that the ADR method changed; no capability covers a notice. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Which Product Team capability records ADRs (pt:capability/model-decision-record may cover DDRs only); needs agreement from pt-product-development. | ontologies/product-team/domain-models/domain-map.md |
| `tech-architecture-standards-1` | No catalog rule states for Architecture & Standards what tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies states for Knowledge Engineering; the contract applies it by analogy. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Who holds the Reference architect role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
