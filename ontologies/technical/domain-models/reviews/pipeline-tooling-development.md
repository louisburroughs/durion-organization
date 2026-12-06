---
id: tech:domain-model/review/pipeline-tooling-development
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Developing and releasing pipeline tooling

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/pipeline-tooling-development` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-delivery-practices-tooling-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-delivery-practices-tooling-1` | Is a release of pipeline tooling made available to the Product Teams by CI/CD practices & pipeline tooling directly (row 'pipeline tooling, CI checks' into DevOps), or only once it has been validated beyond the originating team and packaged in Packaging & dissemination (row 'packaged reusable assets'), and what versioning practice applies? The fault-response journey releases corrected tooling with no validation stage. | The stages of tech:journey/pipeline-tooling-development (where the release happens: stage 3 or stage 5) and of tech:journey/delivery-tooling-fault-response, and the outcome of the first scenario of the specification. |
| `tech-delivery-practices-tooling-1` | Which role approves a release of pipeline tooling? The graph says only 'a role approves each release'; the contract and tool design assume the Pipeline tooling engineer, who is also the accountable role. | The specification's outcome (who approves in the first two scenarios) and the approver_role of every command. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-delivery-practices-tooling-1` | tech:subdomain/packaging-dissemination | tech:subdomain/ci-cd-practices-pipeline-tooling | A stated tooling need gathered in stage 1 (Tooling needs gathering), to build for in stage 3. |
| `tech-delivery-practices-tooling-1` | tech:subdomain/technology-research-experiments | tech:subdomain/ci-cd-practices-pipeline-tooling | An experiment's finding that a pipeline practice is better (stage 2), to build for in stage 3. |
| `tech-delivery-practices-tooling-1` | tech:subdomain/tools-development-sandboxes | tech:subdomain/ci-cd-practices-pipeline-tooling | A ready tools-development sandbox for building and testing pipeline tooling (the only row from Tools-development sandboxes goes to Technology research & experiments). |
| `tech-delivery-practices-tooling-1` | tech:subdomain/ci-cd-practices-pipeline-tooling | tech:subdomain/generalization-validation | The built release of pipeline tooling, for validation beyond the originating team (stage 4). |
| `tech-delivery-practices-tooling-1` | tech:subdomain/ci-cd-practices-pipeline-tooling | tech:subdomain/packaging-dissemination | The release of pipeline tooling, for packaging and adoption documentation (stage 5). |
| `tech-delivery-practices-tooling-1` | tech:subdomain/ci-cd-practices-pipeline-tooling | tech:subdomain/reusable-frameworks-components | The release of pipeline tooling, for recording as a recommendation (stage 6), if pipeline tooling belongs in the register. |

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
| `tech-delivery-practices-tooling-1` | Six hand-overs between CI/CD practices & pipeline tooling and the Experimentation & Innovation and Architecture & Standards domains have no context-map row (needs, experiment results, sandbox, release to validation, packaging and the register). | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | The cross-domain contract tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks lists only the dependency watch tooling in its Exposed table; the release of pipeline tooling (and tech:capability/pipeline-tooling-provision in graph_nodes) should be added there. Not edited here: another run's file. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | The existing code tech.not-ready.tooling-sandbox-not-ready is reused; add tech:catalog/contract/pipeline-tooling-provision to its raised_by in errors.md. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | The graph's mode reason says every Product Team's pipeline 'inherits' a release; read as the reason for approval, not an obligation, against 'Demonstrate, don't police'. Whether a check for an approved standard may be made mandatory in team pipelines is already a recorded gap (Turning an approved standard into a documentation and permissions check, stage 4). | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | What the deterministic secondary mode covers is not recorded. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Whether pipeline tooling belongs in the one recommendation register (journey gap, stage 6) is the register's question. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Who holds the Pipeline tooling engineer role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
