---
id: tech:domain-model/review/graduate-and-developing-employee-placement
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Taking in a placed graduate or developing employee

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/graduate-and-developing-employee-placement` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-team-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-team-management-1` | At stage 4 of the placement journey the placed person has no TMLU yet (the first TMLU is agreed in tech:journey/first-tmlu-agreement, which uses commitment matching again at its stage 5). Is commitment matching used at stage 4 on the person's first responsibilities, or only after the first TMLU? | The journey's stages (whether commitment matching stays in stage 4 of tech:journey/graduate-and-developing-employee-placement) and the specification's Background and precondition 2. |
| `tech-team-management-1` | Is the member's confirmation of a match the approval the mode asks for, or does the Work coordinator also approve? | The specification's first scenario and the approver of both commands in the tool design; the owner is unchanged. |
| `tech-team-management-1` | What follows for planned work that no member's commitment covers: replanning, a TMLU review, the team's consensus, or a staffing need? | The specification's outcome for unmatched work (a new scenario) and possibly an edge to TMLU review or Staffing needs planning. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-team-management-1` | tech:subdomain/responsibilities-tmlus | tech:subdomain/project-management | Members' recorded TMLU commitments, read for matching (inside the Team Management domain; the context map records no links between its five subdomains) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-team-management-1` | Whether any law limits or conditions an AI agent's analysis of employees' recorded commitments (automated processing of personnel information), and what notice it would need | US federal and the states involved (not listed); Canada federal and provincial | regulator guidance or statute; none is in the RAG, so no law is stated in the files |
| `tech-team-management-1` | How long a record of matches between work and members' commitments must or may be kept | US federal and the states involved (not listed); Canada differs by province | the retention schedule from Records management & retention (Business Support), which is not in the repository |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-team-management-1` | No cross-team contradiction met. Inside the team: the graph description of tech:capability/commitment-matching matches work to TMLU commitments, while tech:journey/graduate-and-developing-employee-placement uses it at stage 4, before the placed person has a TMLU (tech:journey/first-tmlu-agreement follows). Reported, not resolved; it changes the journey's stages. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-team-management-1` | The existing code tech.not-ready.person-not-a-team-member is reused; its 'Raised by' in errors.md should add tech:catalog/contract/commitment-matching, and its meaning now also covers matching. The same for tech.undecided.placement-or-own-selection. | ontologies/technical/knowledge-catalog/contracts/errors.md (main session) |
| `tech-team-management-1` | Whether a placed person is a member on placement alone (journey stage 2 gap); already open in Responsibility allocation and New-hire onboarding. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | What an AI agent may read of a TMLU to compare planned work with commitments; the operating model's 'restricted AI access' is a proposal only. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Where a match is recorded and for how long; what happens to a match when a TMLU is revised or the member leaves. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | How a responsibility, an allocated commitment and a TMLU commitment relate is not defined in any glossary. | ontologies/product-team/domain-models/domain-map.md |
| `tech-team-management-1` | Whether 'the team matches its work to members' commitments' becomes a catalog rule, and in which team's catalog. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | Who holds the Work coordinator role (role question). | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | mgmt:journey/leave-request stage 3 uses this capability; the contract was written for the placement journey only and its use there was not examined. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
