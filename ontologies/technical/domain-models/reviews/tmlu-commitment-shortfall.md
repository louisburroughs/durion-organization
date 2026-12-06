---
id: tech:domain-model/review/tmlu-commitment-shortfall
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Resolving a TMLU commitment shortfall

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/tmlu-commitment-shortfall` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-team-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-team-management-1` | May Progress tracking (AI-autonomous, unattended) point the TMLU steward to work matched to a member's commitments that is not delivered, or does it only give evidence when asked after a member or the team has found a shortfall? | The outcome of the specification's scenario 'Tracking raises no shortfall and changes nothing it tracks', and what starts stage 1 of tech:journey/tmlu-commitment-shortfall. |

## Hand-overs with no context-map row

None reported.

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-team-management-1` | Whether any law on electronic or other monitoring of employees' work (notice, consent, limits) applies to gathering the status of a member's work from work systems | US federal and the states where members work (not listed); Canada federal and by province | Statutes and regulator guidance on employee monitoring |
| `tech-team-management-1` | Whether evidence of a member's delivered work kept for a TMLU review is an employment or performance record with a set retention or access right | US federal and the states involved (not listed); Canada by province | Employment-record and privacy statutes; regulator guidance |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-team-management-1` | Which work systems status is gathered from, and what an AI agent may read there about a member's work. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Whether the progress the members see names who carries or delivered which work; team-risk-reporting's contract treats progress as not personal data, this contract marks per-member evidence as personal data. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | What follows when the review afterwards finds status wrong, including evidence already given to a TMLU review. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | What counts as delivered, and over what period. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | The graph's mode reason says 'a role reviews accuracy afterwards' without naming it; the files take the Work coordinator (the owned_by role) as a proposal. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | The TMLU steward reads a member's evidence in stage 1 but has no contributing edge on the capability; access capability tech:access/shortfall-evidence-reading uses basis 'contributes' for the stage role. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | Edge outside this journey: progress-tracking requires commitment-matching for evidence about a member (contract precondition 2); not reported as an edge because commitment-matching is not in this journey. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Where the progress and the evidence are recorded, and for how long (legal holds and retention reach records each team keeps). | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Role question: who holds the Work coordinator role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
