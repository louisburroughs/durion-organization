---
id: pt:domain-model/review/backup-and-recovery-assurance
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Assuring backup and recovery

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/backup-and-recovery-assurance` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-delivery-practices-tooling-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-delivery-practices-tooling-1` | Stage 4 ('Intake of the approved requirements and practice by the team') uses Backup and recovery practice with the Site reliability engineer and the Standards steward, but this capability only offers a practice, the Standards steward has no edge to it, and publishing approved requirements sits in Standards publication and versioning, which the journey does not use. Should stage 4 use Standards publication and versioning (and a Product Team intake capability) instead of, or beside, this capability? | The capabilities and roles of stage 4 of pt:journey/backup-and-recovery-assurance |
| `tech-delivery-practices-tooling-1` | No backup and recovery requirements are approved yet. May a general backup and recovery practice be offered to Product Teams before Standards approves any, or is nothing offered until then? | The outcome of the first scenario of tech:catalog/specification/backup-and-recovery-practice (and precondition 3 of its contract) |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-delivery-practices-tooling-1` | tech:subdomain/reliability-observability-practices | pt:subdomain/sre | Backup and recovery practice and tooling for recovery exercising; the only row carries 'observability practices & tooling' and whether it also carries this is not recorded |
| `tech-delivery-practices-tooling-1` | tech:subdomain/reliability-observability-practices | pt:subdomain/devops | Backup and restore practice and tooling (backup and restore exercises as pipeline jobs) for Backup and restore operation, which sits in DevOps |
| `tech-delivery-practices-tooling-1` | mgmt:subdomain/standards | tech:subdomain/reliability-observability-practices | The approved backup and recovery requirements the practice is written to meet |
| `tech-delivery-practices-tooling-1` | tech:subdomain/technical-standards | tech:subdomain/reliability-observability-practices | Check definitions for the approved backup and recovery requirements (same stage 3); different domains, so only an agreed message may cross |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-delivery-practices-tooling-1` | Whether any law or customer contract requires backups or recovery of a given form (frequency, retention, recovery time) that a practice offered to Product Teams should reflect | US federal and the states where customers and data are (not listed); Canada federal and provincial | Regulator guidance or statute on data availability and backup for software providers; customer contract terms |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-delivery-practices-tooling-1` | Where the practice lands in a Product Team: the Technical graph relates tech:capability/backup-and-recovery-practice only to pt:subdomain/sre ('backup, restore and recovery exercises for the team's product'), while the Product Team catalog places Backup and restore operation in DevOps (pt:catalog/capability/backup-and-restore-operation) and only Recovery exercising in SRE. Would change: none of a journey's stages, a capability's owner or a specification's outcome; park in ontologies/technical/domain-models/domain-map.md open questions (and the Product Team's). |
| `tech-delivery-practices-tooling-1` | Direction between practice and requirements: mgmt:catalog/capability/backup-and-recovery-requirements-approval cites a graph edge to Reliability & observability practices as 'source of the reliability practices the requirements build on' (practice feeds requirements), while this capability's graph description makes the practice follow the approved requirements. Both may hold in a cycle; no row carries either direction. Would change: none; park in ontologies/technical/domain-models/domain-map.md open questions. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-delivery-practices-tooling-1` | Which context-map rows carry backup and recovery practice and tooling to SRE and DevOps (needs agreement from pt-product-development). | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Which rows bring the approved requirements (from Standards) and check definitions (from Technical standards) to Reliability & observability practices (needs agreement from tech-architecture-standards and mgmt-shared-operations). | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | The line between Backup and recovery practice and Standards check definition (whether its tooling runs the checks), and with Monitoring tooling provision (tech.undecided.observability-tooling-split). | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | What is checked before a practice is accepted, and whether a recovery demonstration must come first. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Withdrawing a superseded practice when the approved requirements are revised. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Which data may enter a tools-development sandbox for a recovery demonstration (Business Support's security and privacy policies, not yet stated). | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Who holds the Reliability practice engineer role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
