---
id: bss:domain-model/review/business-data-asset-onboarding
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Bringing a business data asset under governance

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/business-data-asset-onboarding` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-knowledge-engineering-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-knowledge-engineering-1` | At stage 4 of bss:journey/business-data-asset-onboarding, what does Semantic model registration register: only a model a team offered at stage 1 through Shared model registration, or also a business data asset (or its domain knowledge) with no model offered? | The specification's outcome for Semantic model registration and Registry and data catalog alignment, and possibly the journey's stage 4 (whether registration belongs there for assets with no model). |
| `tech-knowledge-engineering-1` | When the registry and the data catalog disagree, which side changes (gap, tech:journey/registry-data-catalog-alignment, stage 3)? | The specification's outcome for Registry and data catalog alignment (today differences are only listed). |
| `tech-knowledge-engineering-1` | Does a change that touches Business Support's data catalog need the Data steward's approval, the Semantic registry curator's (graph mode reason), or neither (Data catalog maintenance records entries without prior approval)? | The specification's outcome and the approver of Registry and data catalog alignment. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-knowledge-engineering-1` | bss:subdomain/data-governance-stewardship | tech:subdomain/shared-semantic-model-registry | A business data asset, or the domain knowledge it carries, put forward for the registry by Business Support (or spotted by the Technical Team) with no Product Team offer; only the Product Team row carries offers to the registry, and the Business Support row carries 'data catalog, stewardship'. |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-knowledge-engineering-1` | The Technical graph's mode reason for tech:capability/registry-and-data-catalog-alignment says 'changes touch another team's catalog, so a role holder approves each one', and the capability is owned_by tech:role/semantic-registry-curator; Business Support's bss:catalog/contract/data-catalog-maintenance (guarantee 1) has catalog entries recorded without prior approval and sampled afterwards by bss:role/data-steward, in Data governance & stewardship. Who approves a change touching the data catalog is not settled; this run's contract only changes the registry and lists catalog-side differences. Would change a specification's outcome (listed under for_steward). Files: ontologies/technical/knowledge-graph/graph.yaml; ontologies/business-support/knowledge-catalog/contracts/data-catalog-maintenance.md. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-knowledge-engineering-1` | Registration criteria, the versioning convention and registry entry statuses are not defined. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | When a person checks an unclear registry entry (secondary mode of Semantic model registration). | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | The knowledge formats of the registry and of the data catalog are not recorded. | ontologies/technical/domain-models/domain-map.md (and ontologies/business-support/domain-models/domain-map.md for the catalog format) |
| `tech-knowledge-engineering-1` | No cross-domain contract for the two-way row 'data catalog, stewardship'; the row's wording names Business Support's side, so this run, owning neither the data catalog nor stewardship, did not write one. What the registry exposes on it and which side owns the contract is open (also bss:catalog/contract/data-catalog-maintenance, open question 5). | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Review points of the cycle tech:journey/registry-data-catalog-alignment are not recorded. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Who holds the Semantic registry curator role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
