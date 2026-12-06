---
id: tech:domain-model/review/mandatory-change-tooling-supply
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Supplying tooling for a mandatory cross-team change

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/mandatory-change-tooling-supply` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-product-development-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-product-development-1` | Must a Product Team use the Technical Team's tooling for a mandatory change, or only make the change by the fixed date? | Adds a precondition to stage 5 of tech:journey/mandatory-change-tooling-supply and changes the outcome of the scenario 'A declared mandatory change is built and checked in the team's own pipeline'. |
| `pt-product-development-1` | What counts as evidence that a team has made a mandatory change, and how does it reach Shared services management? | Adds an output to stage 5 and a hand-over to stage 7 of tech:journey/mandatory-change-tooling-supply. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-product-development-1` | pt:subdomain/devops | pt:subdomain/project-management | Progress of a mandatory change made in the team's pipeline, for Project management to report to Shared services management (already reported in release-deployment; pt.undecided.mandatory-change-progress-handover) |
| `pt-product-development-1` | pt:subdomain/devops | mgmt:subdomain/shared-services-management | What the pipeline shows as evidence that a mandatory change is done (journey-map gap on tech:journey/mandatory-change-tooling-supply stage 3) |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-product-development-1` | Whether the tooling for a mandatory change travels on the row 'DevOps / pipeline tooling, CI checks' (whose cross-domain contract holds only the dependency watch tooling so far) or through Shared services management. | ontologies/technical/domain-models/domain-map.md |
| `pt-product-development-1` | Who approves a pipeline change beyond the accountable role (graph says 'a role'). | ontologies/management/domain-models/domain-map.md |
| `pt-product-development-1` | What help a team gets when its pipeline cannot make a mandatory change in time. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
