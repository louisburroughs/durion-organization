---
id: mgmt:domain-model/review/service-agreement-lifecycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Agreeing and renewing a shared-service agreement

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/service-agreement-lifecycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-experimentation-innovation-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-experimentation-innovation-1` | Where are the proposed service levels of a Technical Team service drafted? Stage 2 is 'Description of the service on offer and its proposed service levels'; Service level definition covers Business Support services and Technical service offering has no service levels in the graph. | A capability's owner (Service level definition in Business Support, or Technical service offering), and this specification's outcome. |
| `tech-experimentation-innovation-1` | Does the service catalog list Technical Team services? The context maps carry 'service catalog' two-way between Packaging & dissemination and Service catalog & service levels, and the Technical journey publishes the offering there, yet Business Support's glossary says it is not decided. | The stages of mgmt:journey/service-agreement-lifecycle (stage 5) and tech:journey/technical-service-offering-cycle (stage 3) for a Technical Team service. |

## Hand-overs with no context-map row

None reported.

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-experimentation-innovation-1` | Business Support glossary, 'Service catalog' ('Whether it also points to Technical Team and Management Team services is not decided') against the Technical and Business Support context maps (row 'service catalog', two-way, with Packaging & dissemination) and tech:journey/technical-service-offering-cycle stage 3, which publishes the Technical offering in the catalog. Reported, not resolved. |
| `tech-experimentation-innovation-1` | mgmt:catalog/contract/service-agreement-management and mgmt:catalog/contract/service-standards-alignment are written for Business Support services only, while mgmt:journey/service-agreement-lifecycle and the Management context map's Technical Team row cover Technical Team services too. Reported, not resolved. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-experimentation-innovation-1` | What a description of a Technical Team service holds (scope, how to ask, limits) is not recorded. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | What follows when the Innovation disseminator declines a description while an agreement is falling due for renewal. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | No cross-domain contract exists for the rows 'service catalog' (owned by Business Support's Service catalog & service levels) or 'service agreements: research, tools, methods' (owned by Shared services management); this run did not write them because the other side owns what each row carries. Until one exists, Technical service offering emits no event. | ontologies/management/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether stage 1 of mgmt:journey/service-agreement-lifecycle (Business Support's demand and performance review) covers Technical Team services; no edge was proposed from the stage-1 capabilities for that reason. | ontologies/management/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Who holds the Innovation disseminator role (role question). | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
