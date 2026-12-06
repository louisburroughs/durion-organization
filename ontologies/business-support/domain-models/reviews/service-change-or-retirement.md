---
id: bss:domain-model/review/service-change-or-retirement
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Changing or retiring a Business Support service

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/service-change-or-retirement` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-shared-operations-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-shared-operations-1` | When the Shared services agreement owner does not agree to a service change Business Support has decided by consensus, what happens: does Business Support's decision stand, may the Management side keep the agreement as it is, or does it go to escalation? | The outcome of mgmt:catalog/specification/service-agreement-management (no scenario covers it) and possibly a stage of bss:journey/service-change-or-retirement. |
| `mgmt-shared-operations-1` | Must a changed service agreement be checked against the service standards (Service standards alignment) before it is agreed, as the lifecycle journey does at stage 3? | The stages of bss:journey/service-change-or-retirement (a stage using mgmt:capability/service-standards-alignment would be added). |
| `mgmt-shared-operations-1` | Where does a withdrawal or change that would move a responsibility a decision from review assigned to Business Support go (journey gap, stage 2), and may the agreement be withdrawn before the user decides? | The stages of bss:journey/service-change-or-retirement and the withdrawal scenario's outcome. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-shared-operations-1` | bss:subdomain/service-usage-demand-reporting | mgmt:subdomain/shared-services-management | The case for a change (usage, performance and satisfaction, journey stage 1) behind a decided service change; the only row with Shared services management starts in Service catalog & service levels |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-shared-operations-1` | Open requests for a service that changes or ends: whether the withdrawn agreement says anything about them (journey gap, stage 4, Business Support's). | ontologies/business-support/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | What a service agreement contains and whether it states service levels itself or refers to the published ones. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | First agreements and renewals are not specified; no service agreement is recorded for any service. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | The Technical Team row (Service agreements for research, tools and methods) has no cross-domain contract. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | How Product Teams, as customers, are heard on the terms and service levels of a service agreement (gap in mgmt:journey/service-agreement-lifecycle stage 4). | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | The graph names no contributing role for the capability; the journey names bss:role/service-catalog-owner beside the owner. | ontologies/management/domain-models/domain-map.md (open question 7, roles) |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
