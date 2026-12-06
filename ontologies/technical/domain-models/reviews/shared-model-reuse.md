---
id: tech:domain-model/review/shared-model-reuse
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Reusing a shared semantic model

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/shared-model-reuse` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-knowledge-engineering-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-knowledge-engineering-1` | Is a Product Team's decision not to adopt a registered model recorded in the registry? The journey's outcome reads '(or decided not to), and the registry records the adoption and version'. | A specification's outcome (Model adoption record would gain a scenario recording a decision not to adopt) and possibly the journey's stage 5. |

## Hand-overs with no context-map row

None reported.

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-knowledge-engineering-1` | The cross-domain contract for the row 'shared model registry; originating team governs' does not list the adopted model reaching Model adoption record in its Required table; adding it needs agreement from pt-product-ontology. The row exists, so this is not a hand-over without a row. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Versioning convention for registered models is not defined (gap, tech:journey/shared-model-version-update stage 2); the record names only the version the registry entry names. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | How a team leaves Model adoption record or changes its version (stops using a model, product handed over, retired or sold). | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Retention period for Model adoption record; the retention schedule sets none (bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything). | ontologies/business-support/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Readers of Model adoption record outside the registry (the governing team, other adopters, Packaging & dissemination). | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Mode is deterministic yet the journey names the Semantic registry curator at stage 5: whether a role records each adoption or it follows by rule alone. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Edge outside this journey, already parked by an earlier run: tech:capability/shared-model-fault-notification requires tech:capability/model-adoption-record (its precondition 3; tech:journey/shared-model-fault-or-withdrawal stages 2 then 3). Model adoption record now has its entry and contract, so it could be added. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Who holds the Semantic registry curator role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
