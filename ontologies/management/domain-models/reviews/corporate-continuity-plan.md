---
id: mgmt:domain-model/review/corporate-continuity-plan
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Keeping the corporate continuity plan ready

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/corporate-continuity-plan` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-team-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-team-management-1` | Who finds that a Management Team key-person dependency can be relieved only by a new member (the responsibilities steward, the membership steward, or the team by consensus)? | The specification's outcome of 'A dependency only a new member can relieve is an input to the need, not a vacancy' and the accountable role for that hand-over |
| `mgmt-team-management-1` | May the Management Team's input to the corporate continuity plan name the member a dependency rests on, or only the responsibility? | The outcome of the specification scenario 'The continuity plan receives the team's input without taking over the team's view' and of Corporate continuity planning's input (personal data in the plan) |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-team-management-1` | mgmt:subdomain/responsibilities-tmlus | mgmt:subdomain/enterprise-risk | The Management Team's input on critical people (which responsibilities depend on a single member) to Corporate continuity planning, journey stage 1 |
| `mgmt-team-management-1` | mgmt:subdomain/responsibilities-tmlus | mgmt:subdomain/enterprise-risk | The Management Team's aggregate people-risk signal (graph relation; journey gap, mgmt-key-person-dependency stage 5) |
| `mgmt-team-management-1` | mgmt:subdomain/responsibilities-tmlus | mgmt:subdomain/workplace-technology-support | Accounts critical to the team's work that only one member holds, for emergency access (graph relation) |
| `mgmt-team-management-1` | mgmt:subdomain/enterprise-risk | mgmt:subdomain/responsibilities-tmlus | The call for inputs on critical people when the corporate continuity plan is prepared or revised |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-team-management-1` | Whether any law bears on recording that a business process depends on one employee, or on passing that fact to an internal risk or continuity function | US federal and the states involved (not listed); Canada federal and provincial | Employment and employee-privacy law; regulator guidance |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-team-management-1` | How often the Management Team reviews its key-person dependency, and which changes in people trigger a review. | ontologies/management/domain-models/domain-map.md (Open questions) |
| `mgmt-team-management-1` | Who confirms a listed key-person dependency finding in the Management Team (the Product Team has its Continuity steward agree findings). | ontologies/management/domain-models/domain-map.md (Open questions) |
| `mgmt-team-management-1` | How Key-person dependency management, Responsibility coverage review and Responsibility deputy cover divide the work, and whether a responsibility with a named deputy can still be a key-person dependency. | ontologies/management/domain-models/domain-map.md (Open questions) |
| `mgmt-team-management-1` | The Management Team has no catalog policy of its own for the decision 'Each team manages its own key-person dependency'; only the Product Team's policy states it. | ontologies/management/domain-models/domain-map.md (Open questions) |
| `mgmt-team-management-1` | Whether an aggregate of the Management Team's key-person dependency can avoid pointing to one person in a team this small. | ontologies/management/domain-models/domain-map.md (Open questions) |
| `mgmt-team-management-1` | mgmt.not-ready.allocation-of-responsibilities-missing is worded for the coverage review; it is now reused by deputy cover and key-person dependency management and its meaning would need widening. | ontologies/management/domain-models/domain-map.md (Open questions) |
| `mgmt-team-management-1` | Role question: who holds the Management Team responsibilities steward role. | ontologies/management/domain-models/domain-map.md (Open questions, 7) |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
