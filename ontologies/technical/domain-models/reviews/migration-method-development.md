---
id: tech:domain-model/review/migration-method-development
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Developing a technology migration method

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/migration-method-development` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-architecture-standards-1`, `tech-knowledge-engineering-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-architecture-standards-1` | Does a migration method tried only in tools-development sandboxes count as 'proven in use' for the pattern catalog, or must a portability pattern first be used in a product? | Whether stage 5 of tech:journey/migration-method-development ends with the portability pattern in the catalog (its outcome 'offered as a portability pattern'), and the outcome of the specification's first scenario |
| `tech-knowledge-engineering-1` | What does ontology coverage mean: how much of a product's domain the ontology covers (graph description, against the domain model), whether capabilities and operations have their specifications, contracts, rules, tests, documentation and permissions (guide 6, Proposed), or both? | The outcome of the specification's first scenario (what a coverage measurement states) and of the Product Team's pre-release coverage check |
| `tech-knowledge-engineering-1` | What is 'without losing its ontology' measured against in a technology transfer? | The outcome of stage 4 of tech:journey/migration-method-development (no measurement can show an ontology preserved until it is defined); already raised by Migration method development and Technology transfer experiments |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-architecture-standards-1` | tech:subdomain/reference-architectures-patterns | pt:subdomain/product-engineering | The pattern catalog: the row 'Reference architectures & patterns / reference architectures / Out to the team' names reference architectures, not patterns; no cross-domain contract exists for that row |
| `tech-architecture-standards-1` | open | tech:subdomain/reference-architectures-patterns | Evidence that a pattern other than a portability pattern was proven in use (a Product Team's work, a packaged innovation); no row or capability names its source |
| `tech-knowledge-engineering-1` | tech:subdomain/technology-portability-migration-methods (Technology transfer experiments) | tech:subdomain/ontology-quality-validation-tooling | The ontology of an application after a trial transfer, to be measured (tech:journey/migration-method-development, stages 3 to 4) |
| `tech-knowledge-engineering-1` | tech:subdomain/ontology-quality-validation-tooling | tech:subdomain/technology-portability-migration-methods | The coverage measurement of a trial transfer, for the migration method and the portability pattern (stages 4 to 5); also listed by Migration method development and Portability pattern capture |
| `tech-knowledge-engineering-1` | tech:subdomain/generalization-validation | tech:subdomain/ontology-quality-validation-tooling | That a coverage tooling version is validated on more than one ontology (tech:journey/ontology-quality-tool-release, stage 3) |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-knowledge-engineering-1` | Guide 6 of the product-ontology guidelines (Proposed) defines coverage as artefact completeness (specifications, contracts, rules, tests, documentation, permissions); the Technical graph describes coverage measurement as how much of a product's domain the ontology covers. Both are Technical Team sources, not cross-team; reported for the steward (for_steward, first question). |
| `tech-knowledge-engineering-1` | New policy tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies was written in this run; the run writing Ontology consistency checking in parallel may need the same rule. Check for a duplicate before applying. |
| `tech-knowledge-engineering-1` | The cross-domain contract ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling was written by this run and then overwritten by the parallel Ontology consistency checking run. Its version was kept; this run only added the coverage half (an Exposed row, five error rows, a shared-meaning row, sources and links). Its error rows for coverage reuse this run's codes; check both runs' notes together when applying. The 'Product ontology' glossary term is still proposed but is no longer used by that contract. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-architecture-standards-1` | Answer to the cross-domain contract's open question 1 (needs agreement from tech-architecture-standards): the graph description of Pattern catalog curation ('including portability patterns') supports cataloguing portability patterns as patterns; whether the two words have one meaning is for the Technical glossary. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Answer to the cross-domain contract's open question 3: nothing is recorded as going back from Reference architectures & patterns to Technology portability & migration methods; this contract promises nothing back. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Cross-domain contract's open question 2: the Experimentation & Innovation to Architecture & Standards coupling reason names only packaged components; whether portability patterns ride on it is for the context map. | ontologies/technical/domain-models/context-map.md |
| `tech-architecture-standards-1` | What starts a refresh of a catalogued pattern, and whether a pattern can be retired from the catalog. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether a pattern can be catalogued as preserving an ontology (reuses tech.undecided.ontology-preservation-measure-not-defined; journey gap at stage 4). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Reused existing codes whose raised_by would gain tech:catalog/contract/pattern-catalog-curation: tech.not-ready.portability-pattern-not-approved, tech.not-found.portability-pattern-not-found, tech.undecided.ontology-preservation-measure-not-defined. | ontologies/technical/knowledge-catalog/contracts/errors.md (main session) |
| `tech-architecture-standards-1` | Role question: who holds the Reference architect role. | ontologies/management/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | The sources and limits of the AI comparison in coverage measurement (graph mode reason 'within set limits') are not recorded. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Whether a Product Team's quality results come back to the Technical Team, and on whose consent. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | What follows when the Ontology quality toolsmith finds an AI coverage estimate wrong at review. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Whether offering a validated tooling version should wait for a person (the candidate mode makes it unattended). | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Whether ontology validation tooling is listed in the one register of recommendations and adoptions; needs agreement from tech-architecture-standards. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Whether a product ontology's RAG may hold personal data that a measurement reads; which data may enter a Technical Team sandbox (Business Support's security and privacy policies). | ontologies/business-support/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | The row 'ontology validation tooling' ends in Catalog stewardship & change control, but Product Team journeys also name the Practitioner researcher and Delivery engineer when the tooling is run; whether pipeline checks cross on this row or on 'pipeline tooling, CI checks'. | ontologies/product-team/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Ontology consistency checking is in the plan for stage 4 but was not in this run's block; it has no entry, so the parallel_with edge points at a capability without a contract. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
