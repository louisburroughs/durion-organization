---
id: mgmt:domain-model/review/engagement-and-retention-review
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Reviewing engagement and retention

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/engagement-and-retention-review` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-coaching-mediation-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-coaching-mediation-1` | Do anonymised coaching patterns reach the Management Team's Talent retention for the retention-risk review, and on what context-map row? Today no row exists in either map, so stage 3 of mgmt:journey/engagement-and-retention-review hands nothing on. | The journey's stages (stage 3 has no effect until a row exists) and the outcome of the specification (a scenario handing a pattern to Talent retention, or one declining it). |
| `bss-coaching-mediation-1` | Is a privacy check (re-identification check by the Privacy officer) required before a pattern leaves coaching? The home journey has it as stage 2; the Management journey has no such stage. | The Management journey's stages (a check stage before stage 3 or inside it) and a specification outcome. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-coaching-mediation-1` | bss:subdomain/team-individual-coaching | mgmt:subdomain/talent-retention | Anonymised coaching patterns for the retention-risk review (mgmt:journey/engagement-and-retention-review, stage 3 to stage 4); neither team's context map has a row, and mgmt:catalog/contract/retention-risk-review lists the input with an open source. |
| `bss-coaching-mediation-1` | mgmt:subdomain/talent-retention | bss:subdomain/team-individual-coaching | The ask for patterns at a review point (stage 3 of the same journey). |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-coaching-mediation-1` | Whether any law bears on drawing anonymised patterns from coaching conversations with employees, or defines when information about employees counts as de-identified | US federal and the states where people work (not listed); Canada federal and provincial | Statute or regulator guidance on employee privacy and de-identification |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-coaching-mediation-1` | None found. mgmt:catalog/capability/retention-risk-review and its contract agree that nothing said in coaching reaches the review and that no context-map row carries anonymised patterns to Talent retention; the Management journey map nonetheless places this capability at stage 3, which neither context map supports. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-coaching-mediation-1` | The test for adequate anonymisation, including how few engagements are too few in a small company; same undecided point as mgmt:catalog/policy/people-risk-reported-in-aggregate-only. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | What an anonymised pattern holds, how long it is kept, and whether a recipient may pass it on. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Whether patterns go to People-practice training & materials, and whether the row 'people-practice coaching' carries them (bss:journey/anonymised-pattern-sharing, stage 4). | ontologies/business-support/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
