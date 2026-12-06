---
id: mgmt:domain-model/review/mgmt-code-of-conduct-in-team
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Applying the code of conduct within the Management Team

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/mgmt-code-of-conduct-in-team` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-team-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-team-management-1` | What may the Management Team handle itself when a conduct concern arises in its own work, short of referring a complaint to Governance? | The specification's outcome for a concern that is not a complaint (today every such case stops on mgmt.undecided.conduct-concern-handled-within-team) and the journey's stage 2, which may gain an in-team ending. |
| `mgmt-team-management-1` | Who applies the code when the concern is about the holder of the consensus facilitator role (this capability's accountable role) or about a decision the whole team took? | The capability's owner for that case and the specification's outcome. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-team-management-1` | mgmt:subdomain/governance | mgmt:subdomain/consensus-decisions-escalation | The code of conduct (and conflict-of-interest rule) to the Management Team's own Consensus decisions & escalation; rows exist only for the Product Teams, Business Support and Technical Teams |
| `mgmt-team-management-1` | mgmt:subdomain/consensus-decisions-escalation | mgmt:subdomain/governance | Referral of a complaint about a Management Team member arising in the team's own work |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-team-management-1` | Whether any law protects a person who raises a conduct concern about a colleague, or governs keeping a record of such a concern, before it becomes a formal complaint | United States: federal and the states involved (not listed); Delaware for the entity; Canada: federal and provincial | regulator guidance (EEOC; state labour departments; Canadian federal and provincial labour and human-rights bodies) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-team-management-1` | Boundary between Code of conduct application and Decision conflict handling (a personal stake in a decision versus a conduct concern). | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | What the team does while no code of conduct is in force. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | Whether anything of an open complaint reaches the team's stage 3 (responsibility allocation, work planning) while personal data stays in Human Resources. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | Who decides that a concern has become a complaint (role question). | ontologies/management/domain-models/domain-map.md (open question 7) |
| `mgmt-team-management-1` | Proposed holding of concern records in Consensus decisions & escalation, and who may read them. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
