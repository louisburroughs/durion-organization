---
id: tech:domain-model/review/team-work-planning-cycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Planning and tracking the team's work

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/team-work-planning-cycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-team-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-team-management-1` | Is a clash of priorities between the Technical Team's domains settled by the whole team's consensus (Consensus decision-making) or by the agreement of the members whose work is affected, within delegated authority? | The outcome of the specification scenario 'A clash between the team's domains is resolved only by the members', and whether work-coordination triggers tech:capability/consensus-decision-making (a typed edge and possibly a stage of tech:journey/team-work-planning-cycle) |
| `tech-team-management-1` | What follows when a dependency of the team's planned work cannot be met in time: replanning in Team work planning, a clash put to the members, or a report to Team risk reporting? | A specification outcome (no scenario is written for it) and possibly the stages of tech:journey/team-work-planning-cycle, which hands to Team risk reporting |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-team-management-1` | tech:subdomain/project-management | the Technical Team's other domains (Experimentation & Innovation, Knowledge Engineering, AI & Agent Engineering, Architecture & Standards, Delivery Practices & Tooling, Talent Development) | Coordination prompts about dependencies and hand-offs of their planned work, and the priorities the members agreed on a clash between domains |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-team-management-1` | Whether any law on monitoring employees' work applies when an AI agent watches dependencies in work that names which member carries it (same point as Progress tracking's open question 6). | US federal and the states involved (not listed); Canada by province | Federal and state statutes or regulators' guidance on electronic monitoring of employees |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-team-management-1` | Whether a coordination prompt names a member, and what an AI agent may read to watch dependencies (Proposed: only the work plan and Progress tracking's output). | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Where the coordination record is kept and for how long (retention schedule sets no period). | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Whether 'the team coordinates its own work' becomes a catalog rule, and in which team's catalog. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Who holds the Work coordinator role, and whether it may settle a clash alone under delegated authority. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | No context-map row carries prompts or agreed priorities from Project management to the team's other domains; the context map says Team Management has no recorded links inside the team. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Whether a binding emergency decision may override priorities the team agreed by consensus (already open as mgmt.undecided.emergency-binding-decision-scope). | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
