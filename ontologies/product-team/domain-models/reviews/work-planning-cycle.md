---
id: pt:domain-model/review/work-planning-cycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Planning and tracking the team's work

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/work-planning-cycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

None reported.

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-management-1` | pt:subdomain/product-engineering | pt:subdomain/project-management | The status of planned work, for tracking progress. The context map carries 'planned work' one way only (Project management to Product engineering); its cross-domain contract records nothing flowing back. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-management-1` | Whether any law on monitoring employees' work, or on notice of it, applies to gathering the status of work from work systems where it shows which member did the work. | US federal and the states involved (not listed); Canada federal and by province | Federal and state statutes or regulator guidance on electronic monitoring of employees; Canadian federal and provincial privacy or employment standards guidance |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-management-1` | Which work systems status is gathered from, what an AI agent may read there about a member's work, and which link brings status back from Product engineering (needs agreement from pt-product-development). | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | What 'coordinating it across members' (graph description) covers beyond making progress visible. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | Whether the progress the members see names who carries or delivered which work, and who may see a member's progress. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | What follows when the review afterwards finds recorded status wrong, including a trade-off report that already used it. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | Who reviews the picture afterwards: the mode reason says 'members'; the tool design uses the candidate owner, the Work coordinator. No role id stands for a member. | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | Where the progress is recorded and for how long (retention schedule reaches the records each team keeps itself). | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | Whether progress back to the Management Team on mandatory cross-team changes ('progress back' interface) is Progress tracking's or Trade-off reporting's. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | Role question: who holds the Work coordinator role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
