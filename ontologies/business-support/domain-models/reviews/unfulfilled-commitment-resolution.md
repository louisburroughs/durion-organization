---
id: bss:domain-model/review/unfulfilled-commitment-resolution
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Resolving an unfulfilled TMLU commitment

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/unfulfilled-commitment-resolution` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-team-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-team-management-1` | Is the direct discussion of stage 1 part of TMLU review, or a capability of its own (the journey's stage 1 gap says no capability names it, yet the stage uses TMLU review)? | the stages of bss:journey/unfulfilled-commitment-resolution (stage 1's capability) and the outcome of bss:catalog/specification/tmlu-review's first two scenarios |
| `bss-team-management-1` | What counts as an unfulfilled TMLU commitment, and who in the Business Support Team may raise it? | the outcome of bss:catalog/specification/tmlu-review (who may open a review, and on what); currently no scenario states it |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-team-management-1` | bss:subdomain/responsibilities-tmlus | bss:subdomain/mediation-conflict-resolution | An unfulfilled commitment of the team's own member that direct discussion and renegotiation have not settled, for conflict coaching (graph relation 'conflict coaching over unfulfilled commitments'; the only row starts at TMLU facilitation) |
| `bss-team-management-1` | bss:subdomain/responsibilities-tmlus | bss:subdomain/consensus-facilitation-escalation-support | The fact that a direct discussion was held, as one of the steps already taken on escalation (Escalation process history) |
| `bss-team-management-1` | mgmt:subdomain/governance | bss:subdomain/responsibilities-tmlus | The TMLU procedures (review interval, who takes part, how a result is reached); the only row carries them to TMLU facilitation |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-team-management-1` | Whether a review of an employee's commitments is an employment or performance record, and what an employer must keep or disclose of it | US federal and the states involved (not listed); Canada by province | Federal and state regulator guidance on personnel and performance records |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-team-management-1` | The graph description of bss:capability/tmlu-review includes 'renegotiating those that no longer fit', while every Business Support journey puts renegotiation in TMLU negotiation at a later stage; the entry treats renegotiation as TMLU negotiation's. Same tension as pt:catalog/capability/tmlu-review open question 3. Inside the Business Support Team; no cross-team conflict found with pt-management, tech-team-management or mgmt-strategy-governance. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-team-management-1` | Interval of a scheduled review, who takes part and how a result is reached: the TMLU procedures, owned by Governance, not in a catalog. | ontologies/management/domain-models/domain-map.md |
| `bss-team-management-1` | What an AI agent may read of a member's TMLU to prepare a flag. | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | Where a review's result is kept and for how long, and whether it is part of the TMLU record. | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | What follows when the member disagrees with the result; personal stake of a member in another member's review. | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | Role question: who holds the Business Support TMLU record keeper role, and whether 'member' needs a role in the graph. | ontologies/management/domain-models/domain-map.md |
| `bss-team-management-1` | Whether a Conflict coach may coach a disagreement inside the coach's own team (journey stage 3 gap); the review only meets it as an existing undecided code. | ontologies/business-support/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
