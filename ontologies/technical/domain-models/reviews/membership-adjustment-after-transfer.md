---
id: tech:domain-model/review/membership-adjustment-after-transfer
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Adjusting membership after a member is selected by another team

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/membership-adjustment-after-transfer` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-team-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-team-management-1` | Does a plan, or a change to it such as the replanning after a member is selected by another team, need the Technical Team's consensus before it stands? The planning-cycle journey has a stage 'Team agreement of the plan'; the membership-adjustment journey replans at stage 5 with none. | The journey's stages (a consensus stage or capability in stage 5 of tech:journey/membership-adjustment-after-transfer) and the specification's outcome (a scenario that a plan does not stand until the team has agreed it). |
| `tech-team-management-1` | Stage 5 is named 'Replanning of work, mentor capacity and staffing' but uses only Team work planning and Staffing needs planning. Is Mentor capacity monitoring (tech-talent-development) used in the stage? | The journey's stages (a capability added to stage 5). |
| `tech-team-management-1` | What follows when the Technical Team's method or tooling work cannot be ready in time for a mandatory change's fixed date: who is told, and what gives way? | The specification's outcome (a new scenario) and a hand-over to Shared services management that has no context-map row. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-team-management-1` | mgmt:subdomain/shared-services-management | tech:subdomain/project-management | The declaration that a cross-team change is mandatory, and its fixed date (the Product Team context map has such a row into its Project management; the Technical Team's has none) |
| `tech-team-management-1` | tech:subdomain/technology-research-experiments | tech:subdomain/project-management | Technical priorities and experiment work to plan (graph relation; the Management Team's row 'technical priorities' ends in Technology research & experiments) |
| `tech-team-management-1` | tech:subdomain/technology-portability-migration-methods | tech:subdomain/project-management | The method work for a mandatory cross-team change, to be planned |
| `tech-team-management-1` | tech:subdomain/ci-cd-practices-pipeline-tooling | tech:subdomain/project-management | The tooling work for a mandatory cross-team change, to be planned |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-team-management-1` | How long a team's work plan, where it names members and their work, must or may be kept | US federal and the states involved (not listed); Canada differs by province | the retention schedule from Records management & retention (Business Support), which is not in the repository; no law is stated in the files |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-team-management-1` | No contradiction with another team's agent was met. Difference between maps, reported and not resolved: the Product Team context map has a row carrying mandatory cross-team changes and their dates into its Project management; the Technical Team context map has no such row, although the graph relates tech:capability/team-work-planning to mgmt:subdomain/shared-services-management for exactly that. It changes no stage, owner or specification outcome; park in ontologies/technical/domain-models/domain-map.md. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-team-management-1` | The plan's block for this run also lists tech:capability/tmlu-record-keeping (stage 4); the run's block file does not, and it is written by the run of batch b4/5. It was not written here. | main session (batch bookkeeping), not a domain map |
| `tech-team-management-1` | Whether the work plan and the workload view name members, what an AI agent may read to draft a plan, and where the plan is recorded and for how long. The tool design sets those personal-data flags to false as a proposal. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | What a planning period is and how often the team plans. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Whether 'the team plans its own work' and 'the Technical Team runs no mandatory cross-team change' become catalog rules (policies), and in which team's catalog; both are stated in the Technical domain map, and no policy entry was written because the second is one decision recorded for several teams. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | The contract was written for the membership-adjustment journey; the capability is used by seventeen other journeys (planning cycle, mandatory change, research agenda, budget cycle and others) whose uses were not examined. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Who holds the Work coordinator role (role question). | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | What happens to planned work no remaining member can carry after a member leaves, beyond the workload view going to Staffing needs planning. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
