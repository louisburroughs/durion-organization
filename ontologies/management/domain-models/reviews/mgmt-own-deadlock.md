---
id: mgmt:domain-model/review/mgmt-own-deadlock
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Resolving a deadlock in the Management Team

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/mgmt-own-deadlock` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-team-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-team-management-1` | Outside hiring decisions, is an outcome the CEO or the CTO decided on a Management Team deadlock carried out as it stands, or does it return to the team for consensus like a hiring decision? | The outcome of team-work-planning's specification (a scenario is withheld; mgmt.undecided.executive-outcome-carrying-out is raised instead) and whether stage 6 of mgmt:journey/mgmt-own-deadlock needs Consensus decision-making before Team work planning |
| `mgmt-team-management-1` | When the outcome's work sits in another domain of the Management Team, is it planned in Team Management's Project management or handed to that domain? | The capabilities in stage 6 of mgmt:journey/mgmt-own-deadlock, and a context-map row |
| `mgmt-team-management-1` | Do the Management Team's members approve their work plan by consensus, or does the work coordinator approve for them? | The outcome of team-work-planning's specification and the approver of the approve-work-plan operation |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-team-management-1` | mgmt:subdomain/project-management | the Management Team domain whose matter was decided (for example Strategy & Governance, from the corporate strategy cycle) | The work that carries out the outcome of a deadlock or decision when that work sits outside Team Management |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-team-management-1` | Whether any law on monitoring employees' work bears on gathering the status of a member's work for progress tracking | United States (federal and the states where members work, not listed); Canada (provincial privacy law) | Regulator guidance or statute on electronic monitoring of employees |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-team-management-1` | The planning period and its cadence for the Management Team's work plan | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | Where the status of planned work is gathered from and what an AI agent may read about a member's work | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | What counts as slipping and whether progress tracking passes it to replanning | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | Who may see a member's progress, and whether published progress names members | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | Whether the CEO or the CTO who decided a deadlock is told that its outcome has been carried out | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | Whether the outcome's work is matched to members' commitments (Commitment matching, no catalog entry yet) before the plan is approved | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | Retention of the work plan and the progress record | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | Who holds the Management Team work coordinator role, and whether it rotates (role question) | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | The access bundle for reading roles uses basis 'contributes', but the graph records no contributing role for either capability; those roles read the plan in other journeys of the domain | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
