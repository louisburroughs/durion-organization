---
id: pt:domain-model/review/local-innovation-sharing
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Sharing a local innovation with the Technical Team

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/local-innovation-sharing` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-experimentation-innovation-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-experimentation-innovation-1` | pt:journey/local-innovation-sharing has no Cross-context validation: generalization, readiness assessment and packaging all sit at stage 6, yet readiness is judged from validation evidence and packaging takes only a validated innovation. Should the journey add validation (and sandbox preparation) to stage 6 or a new stage, or hand over to tech:journey/innovation-generalization-and-validation? | the journey's stages; the outcome of the readiness and packaging specifications in this journey |
| `tech-experimentation-innovation-1` | May a received innovation be generalized on the origin team's own local trial, with no Technical Team experiment (Practical experimentation), given the row 'promising results' says only results that hold up are generalized? | the journey's stages (whether an experiment stage sits between stages 5 and 6); the outcome of the generalization specification |
| `tech-experimentation-innovation-1` | What evidence counts as 'ready' for reuse, and what happens to an innovation judged not ready? | the outcome of the reuse readiness assessment specification |
| `tech-experimentation-innovation-1` | Which capability tells the origin team the outcome of generalization and readiness and credits its discovery? Stage 7 reports adoption only. | the journey's stages (a report of the outcome to the origin team) |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-experimentation-innovation-1` | tech:subdomain/generalization-validation | pt:subdomain/local-innovation | Questions to the origin team to check that a general form keeps the original meaning (graph mode reason of innovation generalization); the only row runs one way, into the Technical Team. |
| `tech-experimentation-innovation-1` | tech:subdomain/generalization-validation | pt:subdomain/local-innovation | The outcome of generalization and of the readiness judgement, and credit for the discovery (gap, tech:journey/innovation-generalization-and-validation stage 5). |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-experimentation-innovation-1` | Which rules bear on carrying customer data or personal data from a product into a generalized form of an innovation | US federal and the states involved (not listed); Canada federal and provincial | privacy statutes and regulator guidance |
| `tech-experimentation-innovation-1` | Ownership of an innovation an employee makes while building a product, and whether it must be recorded or assigned before it is restated for reuse by other teams | US federal and the states involved (not listed), Delaware for the entity; Canada federal and provincial | statutes on employee inventions and intellectual property office guidance |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-experimentation-innovation-1` | Where a shared innovation arrives in the Technical Team: both context maps carry 'innovations discovered locally' into Technology research & experiments (ontologies/technical/domain-models/context-map.md; ontologies/product-team/domain-models/context-map.md), while the Product Team graph has pt:capability/innovation-sharing relates_to tech:subdomain/generalization-validation ('destination of innovations to generalize'); already raised as open question 7 of pt:catalog/contract/innovation-sharing. The generalization contract follows the context maps. Would change: none of a journey's stages or an owner; park in the Product Team domain map's open questions. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-experimentation-innovation-1` | Who holds the Innovation generalizer role, and whether the Innovation disseminator takes part in the readiness judgement or only gives a view. | ontologies/management/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether a local innovation must be recorded as Durion IP before it is generalized. | ontologies/product-team/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Which data from a product may be carried into the material and the generalized form of an innovation. | ontologies/business-support/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | What happens to a draft or a generalized innovation when the origin team withdraws what it shared. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether generalization may change a shared semantic model the building team governs (tech:journey/shared-model-registration stage 2 gap); not in this journey. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | How long a readiness judgement stands and whether new evidence calls for a new one. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether packaging must wait for a readiness judgement in every journey (tech.undecided.reuse-readiness-before-packaging), raised again here. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
