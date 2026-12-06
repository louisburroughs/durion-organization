---
id: tech:domain-model/review/technical-standard-proposal
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Proposing a new technical standard

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/technical-standard-proposal` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-architecture-standards-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-architecture-standards-1` | Where is the boundary between Standards' publication and versioning (Management) and Standards publication and guidance (Technical): does the Technical side publish the approved text too, or only help to meet it and proposals marked as advice? | Stage 6 of tech:journey/technical-standard-proposal (one capability or two) and which capability owns publishing the approved text; the outcome of the standards-publication-and-guidance specification. |
| `tech-architecture-standards-1` | Does Decision input to standards read the architecture decisions Product Teams record, and if so by what context-map row? | Stage 1 of tech:journey/technical-standard-proposal (whether a recurring Product Team decision can start it) and the outcome of the decision-input-to-standards specification. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-architecture-standards-1` | pt:subdomain/product-engineering | tech:subdomain/architecture-decision-practice-adrs | A Product Team's recorded architecture decisions, for flagging as input to standards (and for technical risk). |
| `tech-architecture-standards-1` | pt:subdomain/product-engineering | tech:subdomain/technical-standards | A team's question on meeting an approved standard (the graph's mode reason has AI answering it; the row 'technical standards' is one-way, out to the team). |
| `tech-architecture-standards-1` | mgmt:subdomain/standards | tech:subdomain/architecture-decision-practice-adrs | Exceptions Standards has granted, so their pattern can inform standards (tech:journey/standards-exception-advice, stage 4; not in this journey's scope). |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-architecture-standards-1` | What the row 'technical standards' (Technical standards to Product engineering) carries: the Technical graph describes publishing approved standards with help and marking proposals as advice; the Product Team reads it as proposed standards offered as advice (pt:catalog/contract/architecture-and-framework-selection, Inputs), with approved standards arriving only from Standards. Files: ontologies/technical/knowledge-graph/graph.yaml, ontologies/product-team/knowledge-catalog/contracts/architecture-and-framework-selection.md. Would change: the outcome of the standards-publication-and-guidance specification (tied to the stage 6 boundary question for the steward). Needs agreement from pt-product-development and mgmt-shared-operations. |
| `tech-architecture-standards-1` | Two capabilities publish standards to Product Teams on two rows (mgmt:capability/standards-publication-and-versioning on 'approved standards'; tech:capability/standards-publication-and-guidance on 'technical standards'); recorded as a journey gap and as mgmt.undecided.standards-publication-boundary-with-technical-team. Would change a capability's owner and stage 6; listed under for_steward. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-architecture-standards-1` | What makes a recorded decision 'recurring or significant'. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What input to standards holds, and what follows when the after-the-fact review finds input or guidance wrong. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | How a team's question on meeting a standard reaches Technical standards (no row). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | When a proposal is shown to teams as advice (tied to the open consultation-before-submission gap, stage 4). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Guidance on a new version and how long teams have to move to it. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether the Technical Team's advice needs its own glossary entry or uses Business Support's 'Advice (as opposed to approval)'. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Who holds the Reference architect and Standards proposer roles. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
