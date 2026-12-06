---
id: tech:domain-model/review/product-technology-transfer-support
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Supporting a Product Team's technology transfer

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/product-technology-transfer-support` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-knowledge-engineering-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-knowledge-engineering-1` | What is 'with its ontology intact' (the transfer journey's outcome) measured against? Until it is defined, stage 5 can only report consistency, not that the ontology survived the transfer. | the outcome of tech:journey/product-technology-transfer-support stage 5 and a scenario of the specification (whether the check can show the ontology preserved) |
| `tech-knowledge-engineering-1` | At stage 5, is the Ontology quality toolsmith's part only the tooling (the Product Team runs the check, as guide 6 says), or does the toolsmith also run or interpret the check at the team's request? | the roles of stage 5 and who may call check-ontology-consistency |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-knowledge-engineering-1` | tech:subdomain/ontology-quality-validation-tooling (or the Product Team that ran the check) | tech:subdomain/technology-portability-migration-methods | Results of the ontology check after a transfer, for Portability pattern capture (stage 6) and for judging whether the ontology survived; existing code tech.undecided.migration-method-input-not-agreed |
| `tech-knowledge-engineering-1` | pt:subdomain/catalog-stewardship-change-control | tech:subdomain/ontology-quality-validation-tooling | A Product Team's consistency results shared back to the Technical Team (by consent, per the gap in tech:journey/ontology-practice-assessment stage 1); the row 'ontology validation tooling' runs one way |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-knowledge-engineering-1` | Management journeys mgmt:journey/organization-ontology-change (stage 5) and mgmt:journey/product-ontology-guideline-approval (stage 2) use tech:capability/ontology-consistency-checking on this organization repository, while the Technical domain map's Decisions from review records 'Tooling for this repository: Not the Technical Team. The organization ontology repository belongs to the Management Team.' Files: ontologies/technical/domain-models/domain-map.md and ontologies/management/knowledge-graph/graph.yaml (journey uses). Would change: the stages of the two Management journeys (which capability checks the organization ontology), not this journey. Needs mgmt-strategy-governance and tech-knowledge-engineering. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-knowledge-engineering-1` | Which quality criteria the consistency checks test; whether guide 6's consistency questions are the first set until Ontology engineering methods writes its own (Proposed). | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Limits for unattended AI flagging of contradictions in meaning. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Node and edge types for product graphs (guide 8) not agreed with the Technical Team; schema faults in a product graph cannot be checked by rule until they are. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Whether the consistency checks read RAG documents that may hold attributed practitioner evidence, or only the manifest, graph, catalog and contracts. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | tech.undecided.consistency-results-sharing-not-defined and tech.undecided.coverage-results-sharing-not-defined describe the same gap for one row; consider one code. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Role question: who holds the Ontology quality toolsmith role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
