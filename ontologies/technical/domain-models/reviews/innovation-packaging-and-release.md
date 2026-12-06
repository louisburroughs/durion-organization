---
id: tech:domain-model/review/innovation-packaging-and-release
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Packaging and releasing a validated innovation

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/innovation-packaging-and-release` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-architecture-standards-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-architecture-standards-1` | When, if ever, does a packaged innovation go forward as a standard proposal in stage 7 of tech:journey/innovation-packaging-and-release: directly from Packaging & dissemination, only through the pattern catalog once proven in use, or not at all? | The stages of tech:journey/innovation-packaging-and-release (whether stage 7 uses Standards proposal drafting) and the outcome of the standards-proposal-drafting specification (no scenario drafts from a packaged innovation yet). |
| `tech-architecture-standards-1` | Must the teams a standard would bind be consulted on a draft before it is submitted to Standards, and if so where does that sit (it may not become an approval gate)? | The stages of tech:journey/technical-standard-proposal (stage 4 has no capability) and the outcome of the standards-proposal-drafting specification. |
| `tech-architecture-standards-1` | How does a team's request for a standard, a revision or a retirement reach Technical standards (an intake capability and a context-map row)? | The stages of tech:journey/technical-standard-proposal (stage 1) and mgmt:journey/standard-retirement (stage 1), both recorded as gaps with no capability. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-architecture-standards-1` | tech:subdomain/packaging-dissemination | tech:subdomain/technical-standards | A packaged innovation offered as a candidate standard (tech:journey/innovation-packaging-and-release stage 7); only 'proven patterns' from Reference architectures & patterns and 'decisions' from ADRs reach Technical standards. |
| `tech-architecture-standards-1` | Product Teams (pt:subdomain/product-engineering) and Business Support | tech:subdomain/technical-standards | A team's request for a new standard, a revision or the retirement of a standard (any team may ask, domain-map decision); the Product Team row for Technical standards is out to the team only. |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-architecture-standards-1` | Technical context map row 'Technical standards / proposed ⇄ approved standards (Standards) / Two-way' against Management context map row 'Technical Team / Standards / Technical standards / Out to the team': different wording and direction for the same link. The new cross-domain contract copies the Technical wording and leaves the choice open. Would change none of a journey's stages, a capability's owner or a specification's outcome; park in ontologies/technical/domain-models/domain-map.md (and the Management one) open questions. Needs agreement from mgmt-shared-operations. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-architecture-standards-1` | What a proposal holds, including whether a retirement proposal names its successor; the retirement side of tech:catalog/contract/technical-standards-to-standards-retirement-proposals-and-exception-advice can now point to tech:catalog/contract/standards-proposal-drafting, but was not edited by this run (another run's file). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether a proposal returned by Standards with reasons may be redrafted and resubmitted, and how the reasons are kept. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | By when Standards decides a proposal, and whether Product Teams comment before approval (gap, mgmt:journey/technical-standard-approval stage 2). | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether Standards drafts a working standard from a regulatory requirement or asks the Technical Team to propose it (gap, mgmt:journey/regulatory-requirement-to-standard stage 3). | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Typed edge standards-proposal-drafting triggers or precedes mgmt:capability/technical-standards-approval is implied by the journeys but not reported here, because that capability is not in this journey. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | The Management side has no contract or event id for receiving a proposal (mgmt:capability/technical-standards-approval has no catalog entry); the event ids tech:event/standards-proposal-drafting/standard-proposed and .../retirement-proposed have no mirror. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Role question: who holds the Standards proposer role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
