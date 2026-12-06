---
id: pt:domain-model/review/production-release
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Releasing a product version to production

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/production-release` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-delivery-practices-tooling-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-delivery-practices-tooling-1` | Who accepts a release and roll-back practice before it is offered: the Pipeline tooling engineer alone (accountable role, Proposed), or only with the Reliability practice engineer's agreement on how deployment risk is judged and the roll-back criteria (graph contributing edge)? | The outcome of the specification's first scenario and precondition 2 of tech:catalog/contract/release-and-roll-back-practice |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-delivery-practices-tooling-1` | pt:subdomain/sre | tech:subdomain/ci-cd-practices-pipeline-tooling | A lesson from a failed or risky release (trigger of tech:journey/release-and-rollback-practice-adoption, which comes from a post-incident review in SRE) |
| `tech-delivery-practices-tooling-1` | tech:subdomain/ci-cd-practices-pipeline-tooling | pt:subdomain/devops | A release and roll-back practice, as distinct from its tooling: the row carries 'pipeline tooling, CI checks', and whether practices travel on it is not recorded |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-delivery-practices-tooling-1` | Whether any law or customer contract requires a recorded deployment-risk acceptance or a prepared roll-back for a production software release | US federal and the states involved (not listed); Canada federal and provincial | Regulator guidance or statute; customer contract terms |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-delivery-practices-tooling-1` | Whether practices, as distinct from tooling, travel on the row 'pipeline tooling, CI checks' to DevOps (also pt:catalog/contract/release-planning-and-rollback open question 5); needs agreement from pt-product-development. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | The cross-domain contract tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks should list the release and roll-back tooling in its Exposed table; not edited in this run (not this capability's own file). | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Whether the roll-back tooling is released here or as a release of pipeline tooling through Pipeline tooling provision, and how it is versioned. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Line between this capability, Reliability practice guidance and Incident practice guidance for roll-back during a product incident. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | No route for lessons from a team's failed release into CI/CD practices & pipeline tooling. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Withdrawing a superseded release and roll-back practice: no source. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | How a Product Team agrees a higher-risk release (consensus or a delegated call) remains the Product Team's gap at stage 1; no Technical Team practice settles it. | ontologies/product-team/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Who holds the Pipeline tooling engineer role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
