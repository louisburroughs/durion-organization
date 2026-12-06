---
id: pt:domain-model/review/contract-change-implementation
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Implementing a contract or tool catalog change

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/contract-change-implementation` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-delivery-practices-tooling-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-delivery-practices-tooling-1` | Which subdomain owns the meaning of the API documentation standards: API documentation & contract tooling (domain map, graph part_of and owner) or Technical standards (context-map row direction, graph relation 'setting and proposal')? And does an approved revision go through Standards proposal drafting or straight to Standards? | The specification's outcome (where an approved revision ends) and possibly the capability's owner; also which side writes the cross-domain contract for the row 'API documentation standards'. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-delivery-practices-tooling-1` | tech:subdomain/api-documentation-contract-tooling | tech:subdomain/technical-standards | An approved revision of the API documentation standards, ready to be proposed for standards approval (the only row runs the other way: Technical standards to API documentation & contract tooling, 'API documentation standards') |
| `tech-delivery-practices-tooling-1` | tech:subdomain/api-documentation-contract-tooling | pt:subdomain/product-engineering | The API documentation standards as advice before Standards approves them (approved ones travel on mgmt:catalog/contract/standards-to-product-engineering-approved-standards); also to pt:subdomain/contracts-mcp-tool-catalog |
| `tech-delivery-practices-tooling-1` | pt:subdomain/contracts-mcp-tool-catalog | tech:subdomain/api-documentation-contract-tooling | A team's report of gaps in the API documentation standards (tech:journey/api-documentation-standard-revision trigger) |
| `tech-delivery-practices-tooling-1` | mgmt:subdomain/standards | tech:subdomain/api-documentation-contract-tooling | Whether the API documentation standards are approved, and the published version (the Management row 'proposed ⇄ approved standards' names Technical standards, not this subdomain) |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-delivery-practices-tooling-1` | Within the Technical Team, not across teams: the Technical context map runs 'API documentation standards' from Technical standards (tech-architecture-standards) into API documentation & contract tooling, while the domain map and graph place the standards' maintenance here with the API contract steward as owner. tech:catalog/capability/standards-check-definition open question 4 raised the same point from the other side and asked for agreement from tech-delivery-practices-tooling; this run does not resolve it. Would change the specification's outcome of this capability (where an approved revision goes) and which side writes the cross-domain contract. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-delivery-practices-tooling-1` | No row carries API documentation & contract tooling to or from a Product Team (standards as advice; gap reports); the same gap is already open for OpenAPI generation and permissions file tooling. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Whether the API documentation standards restate, add to or hold guide 5's Established documentation rule. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Whether documentation that misses the standards is rejected in the pipeline (guide 5 proposed CI control; guidelines rule 14 Proposed). | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Which OpenAPI specification version the standards follow and how a change reaches them through the anti-corruption layer. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Version and transition rules for a revised API documentation standard (mgmt.undecided.standard-version-and-transition-rules). | ontologies/management/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | The validators could not be run in this session (no shell); validate_tools.py and validate_catalog.py should be run on the four files, in particular the empty preconditions list on the propose operation. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
