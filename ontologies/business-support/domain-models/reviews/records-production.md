---
id: bss:domain-model/review/records-production
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Producing records for an inquiry, audit or dispute

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/records-production` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-data-management-security-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

None reported.

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | the holders of business data assets (any team or subdomain) | bss:subdomain/data-governance-stewardship | Descriptions of business data assets for the data catalog |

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
| `bss-data-management-security-1` | The catalog format the graph's mode reason names is not recorded. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Whether the data catalog describes data held by other teams (product data, mail and chat, team-kept records), where the records-production journey's stage 4 gap lies, and where that meets the product-ontology line. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Sampling: how many entries, how often, and what follows an entry found wrong after it was relied on. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | What crosses the two-way row 'data catalog, stewardship' with the Technical Team's Shared semantic model registry, and which side owns what; no cross-domain contract written (not used in this journey). | ontologies/technical/domain-models/domain-map.md |
| `bss-data-management-security-1` | Whether the Privacy officer marks every entry personally or reviews markings afterwards (the tool design writes the latter to fit the AI-autonomous mode). | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | 'Business data asset' is undefined, and so is its relation to 'company record' and 'retained records'. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Existing code bss.undecided.records-collection-from-other-holders is reused by bss:catalog/contract/data-catalog-maintenance; its 'Raised by' column in errors.md lists only records-production. | ontologies/business-support/knowledge-catalog/contracts/errors.md (main session) |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
