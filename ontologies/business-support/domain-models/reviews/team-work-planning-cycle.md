---
id: bss:domain-model/review/team-work-planning-cycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Planning and tracking the team's own work

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/team-work-planning-cycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-team-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-team-management-1` | Does Progress tracking itself pass a deviation from the plan to replanning and TMLU review, or does it only show progress, leaving the work coordinator to start stage 5? And what counts as a deviation? | What starts stage 5 of bss:journey/team-work-planning-cycle (a triggers edge from progress-tracking to team-work-planning or tmlu-review), and the outcome of the scenario 'Tracking acts on nothing it shows'. |
| `bss-team-management-1` | Who reviews the tracked outcome for the team ('the team reviews the outcome periodically'): the team by consensus, or the Business Support work coordinator as accountable role (proposed here)? | The outcome of the scenario 'The outcome is reviewed after it is recorded' and the approver role of every command in the tool design. |

## Hand-overs with no context-map row

None reported.

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-team-management-1` | Whether any law on monitoring employees' work applies to gathering the status of a member's work items | US federal and the states involved (not listed); Canada federal and by province | Federal and state statutes or regulator guidance on electronic monitoring of employees; Canadian federal and provincial privacy and employment law |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-team-management-1` | None found. The Technical Team's progress tracking (ontologies/technical/knowledge-catalog/contracts/progress-tracking.md) has the Work coordinator review accuracy afterwards and gathers status from 'work systems'; the Business Support graph says 'the team reviews the outcome periodically' and names no source. The shapes were kept parallel; the wording differs by graph, not by contradiction. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-team-management-1` | Where status of the team's work items is gathered from, and what an AI agent may read there about a member's work. | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | The period of the team's review of tracked progress. | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | Whether the progress members see names who carries or delivered which work. | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | What follows when the review finds recorded status wrong, including evidence already given to a TMLU review. | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | Where the progress and the evidence are recorded and for how long (retention schedule sets no period). | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | Whether Service level performance reporting (Service Management, same stage 4) feeds Progress tracking; no source or context-map row says it does. | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | Uses in bss:journey/tmlu-review-cycle (stage 2) and bss:journey/key-person-cover-planning (stage 1) were not examined. | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | Role question: who holds the Business Support work coordinator role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
