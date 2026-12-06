---
id: mgmt:domain-model/review/mandatory-cross-team-change
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Running a mandatory cross-team change

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/mandatory-cross-team-change` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-experimentation-innovation-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-experimentation-innovation-1` | In 'Running a mandatory cross-team change', stage 3, does Migration method development draft the method of the declared change (with Cross-team migration method supplying it), or does Cross-team migration method do both, so that Migration method development has no place in that stage (and in stage 3 of the Product Team's 'Carrying out a mandatory change in the product', where Cross-team migration method is not used)? | The stages of mgmt:journey/mandatory-cross-team-change and pt:journey/mandatory-change-implementation (which capability each stage uses), and the outcome of this specification for a declared change. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-experimentation-innovation-1` | mgmt:subdomain/shared-services-management | tech:subdomain/technology-portability-migration-methods | The declared mandatory change and its fixed date (same gap as Cross-team migration method, open question 3). |
| `tech-experimentation-innovation-1` | tech:subdomain/ontology-quality-validation-tooling | tech:subdomain/technology-portability-migration-methods | Checks that an application's ontology survived a transfer (graph contributing role of the Ontology quality toolsmith; tech:journey/migration-method-development stage 4). |
| `tech-experimentation-innovation-1` | tech:subdomain/automation-agent-tooling | tech:subdomain/technology-portability-migration-methods | A portability need from Model provider watch (tech:journey/migration-method-development stage 1). |
| `tech-experimentation-innovation-1` | tech:subdomain/component-sourcing-build-or-buy | tech:subdomain/technology-portability-migration-methods | A portability need from Recommended component watch (tech:journey/migration-method-development stage 1). |
| `tech-experimentation-innovation-1` | tech:subdomain/technology-portability-migration-methods | pt:subdomain/project-management | The migration method a Product Team uses for a mandatory change (pt:journey/mandatory-change-implementation stage 3); the Product Team row 'technology transfer support' belongs to Technology transfer support, and the method's route to the teams is Cross-team migration method's open question 4. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-experimentation-innovation-1` | Whether transferring an application between technologies raises licence or data-handling obligations (for example re-use of components under their licences, or moving customer data). | US (federal and the states involved, not listed); Canada (federal) where it differs | Regulator or standards-body guidance on software licensing and data transfer; none in the RAG |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-experimentation-innovation-1` | Order of method and planning: mgmt:journey/mandatory-cross-team-change puts the supply of method (stage 3) before each Product Team's planning (stage 4, Mandatory change planning), while pt:journey/mandatory-change-implementation puts the team's receipt and planning (stages 1 and 2, Mandatory change planning) before its use of the Technical Team's method (stage 3). Files: ontologies/management/domain-models/journey-map.md and ontologies/product-team/domain-models/journey-map.md. Would change: a journey's stages (the order in one of the two journeys). Needs agreement from pt-management and mgmt-shared-operations. |
| `tech-experimentation-innovation-1` | Capability used for the method: pt:journey/mandatory-change-implementation stage 3 uses Migration method development, while tech:journey/mandatory-change-method-supply stages 3 and 5 use Cross-team migration method for the same method; mgmt:journey/mandatory-cross-team-change stage 3 uses both. Would change: a journey's stages (raised under for_steward). |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-experimentation-innovation-1` | What 'without losing its ontology' is measured against (gap in tech:journey/migration-method-development stage 4). | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether a method for a mandatory change must be tried before it is supplied. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | No context-map links into Technology portability & migration methods from Ontology quality & validation tooling, Automation & agent tooling or Component sourcing (build or buy). | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Who holds the Portability method steward role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
