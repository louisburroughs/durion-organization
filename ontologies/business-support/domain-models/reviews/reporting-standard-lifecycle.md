---
id: bss:domain-model/review/reporting-standard-lifecycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Reporting standard and metric definition from proposal to adoption

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/reporting-standard-lifecycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-shared-operations-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-shared-operations-1` | Are reporting standards (Business Support's common metric definitions) Management-approved standards that Standards approves and publishes, or agreed among teams and published by Business Support alone? | The journey's stages: whether stage 4 (approval and publication in Standards) exists in bss:journey/reporting-standard-lifecycle, and whether a reporting standard binds a team. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-shared-operations-1` | mgmt:subdomain/standards | bss:subdomain/business-analytics-methods-training | A published (reporting) standard, where reporting standards are ruled Management-approved; no context-map row links Standards to Business Support |
| `mgmt-shared-operations-1` | bss:subdomain/business-analytics-methods-training | mgmt:subdomain/standards | A reporting standard put forward for approval (journey stage 3 to 4); no row |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-shared-operations-1` | The journey stage 4 is named 'Approval of the standard where required' but uses only Standards publication and versioning (a deterministic publishing capability that approves nothing); the approval capability (mgmt:capability/technical-standards-approval or another) is not in the stage. ontologies/business-support/domain-models/journey-map.md vs mgmt:capability/standards-publication-and-versioning graph description. Would change the journey's stages; same question as for_steward. |
| `mgmt-shared-operations-1` | The Management context map has the link to Product Teams as 'Standards' with no Product Team subdomain; the Product Team context map has 'approved standards' into Product engineering. Wording only; changes none of stages, owner or outcome; park in ontologies/management/domain-models/domain-map.md. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-shared-operations-1` | Boundary between Standards publication and versioning and the Technical Team's Standards publication and guidance | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | What counts as a new version of a standard and how long teams have to move to it | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Whether granted exceptions are published with the standard | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | The Technical Team row 'Technical standards, out to the team' has no cross-domain contract; the Technical context map words it 'proposed ⇄ approved standards (Standards)', two-way | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
