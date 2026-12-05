---
id: mgmt:domain-model/review/corporate-vendor-lifecycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Managing a corporate vendor from selection to exit

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/corporate-vendor-lifecycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-shared-operations-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-shared-operations-1` | Are a Product Team's own purchases and vendors part of the company-wide spend overview, and must a team supply them? (An obligation would be a new constraint on Product Teams.) | Stage 1 of 'Reviewing company-wide vendor spend' and the specification's outcome (what the overview shows). |
| `mgmt-shared-operations-1` | Must vendor sourcing and selection follow the approved category approach, or only have it to hand? | The edge between the two capabilities in stage 1 of 'Managing a corporate vendor from selection to exit' (none today; would become requires) and a specification outcome in vendor sourcing and selection. |
| `mgmt-shared-operations-1` | Who approves a category approach: the Corporate buyer alone, or the Management Team by consensus in its own planning? | The specification's outcome (who approves) and the approver in the tool design. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-shared-operations-1` | mgmt:subdomain/payables | mgmt:subdomain/procurement | What was paid to each supplier, for the spend overview (graph edge only; the only row between them runs from Procurement to Payables) |
| `mgmt-shared-operations-1` | pt:subdomain/purchasing-outside-services | mgmt:subdomain/procurement | A Product Team's own purchases and vendors, for the spend overview (graph edge and 'Reviewing company-wide vendor spend', stage 1) |
| `mgmt-shared-operations-1` | mgmt:subdomain/procurement | bss:subdomain/sourcing-purchasing | The spend overview and category approach, for use when advising Product Teams (graph edge and 'Reviewing company-wide vendor spend', stage 4) |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-shared-operations-1` | The Management graph has this capability take a Product Team's own purchases and vendors as a source and pass the overview to Business Support's Sourcing & purchasing, while the Management context map has no row for either; the journey map itself records that an approach binding Product Teams' own buying needs a recorded decision. Not resolved; needs agreement from pt-finance and bss-procurement-advisory. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-shared-operations-1` | No context-map rows for payments from Payables to Procurement, a team's purchases to Procurement, or the overview to Business Support's Sourcing & purchasing. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | What the buying categories are; the period and readers of the spend overview. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Whether a payee can be a person, and whether reimbursed expenses and company-card spend are in the overview. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Whether what the Business Support and Technical Teams buy for themselves is in the overview. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Whether a declined later draft leaves an earlier approved category approach standing. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Proposed shape: the spend overview is a query compiled by rule, with no command recording it. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: passed
- `generate_catalog_index --check`: passed
- `validate_tools`: passed
- `generate_tools --check`: passed
