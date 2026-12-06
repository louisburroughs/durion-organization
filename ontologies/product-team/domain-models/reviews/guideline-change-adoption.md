---
id: pt:domain-model/review/guideline-change-adoption
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Bringing the ontology into line with a new or changed guideline

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/guideline-change-adoption` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-knowledge-engineering-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-knowledge-engineering-1` | Does a product-ontology guideline change drafted in Ontology engineering methods go to Standards directly, or through Technical standards (Architecture & Standards)? Needs agreement from tech-architecture-standards and mgmt-shared-operations. | The stages of tech:journey/product-ontology-guideline-revision (whether Standards proposal drafting is a stage) and the outcome of the hand-over scenario; the context-map row to add in both maps |
| `tech-knowledge-engineering-1` | Are Product Teams' ontology stewards heard before a guideline change is put forward or approved? | The stages of mgmt:journey/product-ontology-guideline-approval and tech:journey/product-ontology-guideline-revision, and a specification outcome of this capability (whether hand-over waits for it) |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-knowledge-engineering-1` | tech:subdomain/ontology-engineering-methods | mgmt:subdomain/standards | An approved product-ontology guideline change put forward for approval as a standard (graph relation 'approval of the guidelines as standards'; every Technical-to-Standards row starts in Technical standards) |
| `tech-knowledge-engineering-1` | tech:subdomain/ontology-engineering-methods | Product Teams (pt:subdomain/catalog-stewardship-change-control or another) | The case for change and each rule's source behind an approved guideline change, at stage 1 of pt:journey/guideline-change-adoption; the row 'ontology methods, coaching' carries methods, not guidelines |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-knowledge-engineering-1` | The graph relates tech:capability/product-ontology-guideline-drafting directly to mgmt:subdomain/standards, while the Technical and Management context maps route every Technical Team proposal into Standards from Technical standards; the Management journey 'Approving a product-ontology guideline' says 'Comes from: Technical Team: knowledge engineering method work'. Report only (tech graph and both context maps; mgmt-shared-operations, tech-architecture-standards). |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-knowledge-engineering-1` | Whether a product-ontology guideline's retirement is drafted in Ontology engineering methods or in Technical standards | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Whether and how a guideline change Standards leaves Proposed with reasons is redrafted | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Whether a draft is put forward before or after Security policy incorporation (stage 3 of the revision journey) | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | How a team's request for a guideline change reaches Ontology engineering methods (no intake, no context-map row) | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | The Agent methods engineer (AI & Agent Engineering) contributes section drafts; the only context-map row between the two subdomains runs from Ontology engineering methods to Domain agent methods | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Who holds the Ontology methodologist role | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
