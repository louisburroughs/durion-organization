---
id: tech:domain-model/review/mandatory-change-method-supply
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Supplying the method for a mandatory cross-team change

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/mandatory-change-method-supply` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-product-development-1`, `tech-experimentation-innovation-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-product-development-1` | Must a Product Team follow the Technical Team's method and use its tooling for a mandatory change, or only make the change by the fixed date? | The outcome of feature-implementation at stage 6 of tech:journey/mandatory-change-method-supply (an added precondition and scenario), and whether stages 4 and 5 are 'requires' rather than 'precedes' |
| `tech-experimentation-innovation-1` | Must a method for a mandatory change be tried in Technology transfer experiments before Cross-team migration method supplies it? | The journey's stages (whether the stage 3 trial gates stage 5 publication) and the specification outcomes of Technology transfer experiments and Cross-team migration method; the parallel_with edge would become requires. |
| `tech-experimentation-innovation-1` | What is 'without losing its ontology' measured against? | The specification outcomes of Technology transfer experiments and Portability pattern capture: whether a judged trial or a pattern can ever be shown as preserving the ontology. |
| `tech-experimentation-innovation-1` | Must lessons drawn from one Product Team's transfer be generalized (Generalization & validation) before a portability pattern is approved? | The journey's stages (a generalization stage between support and capture) and the specification outcome of Portability pattern capture. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-product-development-1` | pt:subdomain/product-engineering | pt:subdomain/project-management | How far a change (including a mandatory change) has come in the product; the planned-work row runs one way only |
| `pt-product-development-1` | tech:subdomain/technology-portability-migration-methods | pt:subdomain/product-engineering | The method for a mandatory change; no row carries it into any Product Team subdomain (Technical row goes to Shared services management) |
| `pt-product-development-1` | tech:subdomain/ci-cd-practices-pipeline-tooling | pt:subdomain/product-engineering | The tooling for a mandatory change; the row 'pipeline tooling, CI checks' lands in DevOps, not Product engineering |
| `pt-product-development-1` | pt:subdomain/product-engineering | pt:subdomain/catalog-stewardship-change-control | Planned work that needs behaviour the approved catalog and contracts do not describe, sent back for catalog change |
| `tech-experimentation-innovation-1` | mgmt:subdomain/shared-services-management | tech:subdomain/technology-portability-migration-methods | The declared mandatory change and its fixed date, as input to transfer trials (already reported for Cross-team migration method) |
| `tech-experimentation-innovation-1` | tech:subdomain/component-sourcing-build-or-buy | tech:subdomain/technology-portability-migration-methods | The replacement vendor or component to trial a transfer against (already reported for Cross-team migration method) |
| `tech-experimentation-innovation-1` | tech:subdomain/ontology-quality-validation-tooling | tech:subdomain/technology-portability-migration-methods | Ontology check results after a transfer, for portability pattern capture |
| `tech-experimentation-innovation-1` | tech:subdomain/automation-agent-tooling | tech:subdomain/technology-portability-migration-methods | Migration guidance on a model change from the Model provider watcher, for technology transfer support |
| `tech-experimentation-innovation-1` | tech:subdomain/technology-portability-migration-methods | bss and tech teams (not Product Teams) | Technology transfer support for a team that is not a Product Team making a mandatory change |
| `tech-experimentation-innovation-1` | mgmt:subdomain/shared-services-management | tech:subdomain/technology-portability-migration-methods | That a mandatory change has closed, so its lessons can be captured (journey outcome) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-experimentation-innovation-1` | Whether the licence terms of a technology permit its use in a trial transfer in a sandbox, and who may accept a trial-only licence | US (contract law of the state governing each licence; states not known); Canada where a licence is governed by a province's law | Licence terms of the technologies concerned and Business Support (Legal) advice; the existing open code tech.undecided.trial-licence-terms-not-defined covers the same gap |
| `tech-experimentation-innovation-1` | Which data may be used in a tools-development sandbox for a trial transfer (for example whether a copy of a product's customer data may) | US federal and state privacy law (states of customers not listed); Canada federal privacy law (PIPEDA) and provincial law where it applies | Business Support's security and privacy policies (not yet stated) and the regulator sources behind them |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-experimentation-innovation-1` | The Management decision and glossary say a mandatory change binds 'every Product Team'; the Technical and Management context-map rows for the method and tooling say 'every team' (existing mgmt.undecided.mandatory-change-team-scope). It decides whether Technology transfer support reaches Business Support and the Technical Team; files: ontologies/management/domain-models/domain-map.md and ontologies/technical/domain-models/context-map.md. Would change a specification's outcome (Technology transfer support). |
| `tech-experimentation-innovation-1` | tech:journey/mandatory-change-tooling-supply stage 6 uses Technology transfer support for 'help for teams that are stuck', while tech:journey/mandatory-change-method-supply stage 8 says a team that cannot finish by the date is a Management Team question (cover arrangement). Within the Technical Team's journeys, but the cover side is the Management Team's (mgmt-shared-operations); no specification outcome here depends on it until the help is defined. Park in ontologies/management/domain-models/domain-map.md. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-product-development-1` | Who approves a built change beyond the accountable role, and whether a higher-risk change needs the team's agreement | ontologies/management/domain-models/domain-map.md (role questions) |
| `pt-product-development-1` | Discoveries made while building (row 'Product engineering / Local innovation / discoveries') have no cross-domain contract; not written here because the journey does not use the hand-over | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | No cross-domain contract for 'Contracts & MCP tool catalog / Product engineering / contracts, MCP catalog'; the Product Ontology domain owns what is exposed | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | Existing code pt.not-permitted.deployment-sits-in-devops names Live product maintenance in its meaning; it is reused here for Feature implementation, so its meaning could be widened to 'a Product engineering capability' | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | What follows a missed fixed date (mgmt.undecided.missed-fixed-date-handling) | ontologies/management/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | What flows back on the two-way row 'technology transfer support' (proposed: the team's request and what its transfer taught). | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | What closes a mandatory change so that its lessons are captured, and how this subdomain learns of it. | ontologies/management/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | What is transferred in a trial transfer (a sample application or a copy of a product's) and with what data. | ontologies/business-support/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether advice before a team has decided to transfer sits in Technology transfer support or Migration method development. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether Reference architectures & patterns reports back which portability patterns it uses, and whether a portability pattern is a kind of the Architecture & Standards 'pattern'. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether migration guidance on a model change is part of the model change notice or of Technology transfer support. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | What help Technology transfer support gives a team that is stuck or will miss the fixed date, short of doing the work. | ontologies/management/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Who holds the Portability method steward role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
