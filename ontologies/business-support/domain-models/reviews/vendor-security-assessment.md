---
id: bss:domain-model/review/vendor-security-assessment
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Checking a vendor against security and privacy requirements

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/vendor-security-assessment` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-data-management-security-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

None reported.

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | bss:subdomain/vendor-management (Vendor security requirements guidance), bss:subdomain/service-catalog-service-levels (Service request intake) or the buying team | bss:subdomain/data-governance-stewardship | The description of the data a vendor will touch, for its classification |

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
| `bss-data-management-security-1` | The classification scheme, its levels and criteria, and which subdomain writes it (Data governance & stewardship, or Security policy & risk with privacy and retention contributions). | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | The graph places data classification in Data governance & stewardship, while the domain map's row for that subdomain does not name classification; the context map names it in the domain's shared kernel. For confirmation, not a conflict. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Whether the classification must be approved before the vendor security requirements are applied at stage 2. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | What follows a disagreement between the Data steward and a contributing role (Security risk architect, Privacy officer, Records manager). | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Existing code bss.declined.vendor-check-is-not-a-purchase-decision is reused by bss:catalog/contract/data-classification; its 'Raised by' column in errors.md lists only vendor-security-requirements-guidance. | ontologies/business-support/knowledge-catalog/contracts/errors.md (main session) |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
