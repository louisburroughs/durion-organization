---
id: pt:domain-model/review/ai-model-change
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Adapting the product to an AI model change

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/ai-model-change` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-ai-agent-engineering-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-ai-agent-engineering-1` | Does agent evaluation tooling reach a Product Team on its own context-map row (Automation & agent tooling to Product engineering or SRE), or only through Packaging & dissemination or CI/CD pipeline tooling? | the stages of pt:journey/ai-model-change (stage 3) and tech:journey/agent-evaluation-tooling-release, and the specification's outcome that approved tooling is available to teams |
| `tech-ai-agent-engineering-1` | When a model changes, must existing evaluation tooling be revised and approved again before the team relies on it for the replacement model? | the stages of pt:journey/ai-model-change (a Technical Team step in stage 3) and the specification's outcomes |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-ai-agent-engineering-1` | tech:subdomain/automation-agent-tooling | pt:subdomain/product-engineering | Approved agent evaluation tooling for the Product engineer choosing a replacement model (pt:journey/ai-model-change stage 3) |
| `tech-ai-agent-engineering-1` | tech:subdomain/automation-agent-tooling | pt:subdomain/sre | Approved agent evaluation tooling for running the evaluation and monitoring of the team's own agent (graph relation) |
| `tech-ai-agent-engineering-1` | pt:subdomain/product-engineering | tech:subdomain/automation-agent-tooling | A Product Team's request for a way to evaluate its agent's actions |
| `tech-ai-agent-engineering-1` | tech:subdomain/ontology-quality-validation-tooling | tech:subdomain/automation-agent-tooling | The ontology consistency checks the evaluation builds on (graph relation) |
| `tech-ai-agent-engineering-1` | tech:subdomain/tools-development-sandboxes | tech:subdomain/automation-agent-tooling | A ready sandbox for building and testing the evaluation tooling |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-ai-agent-engineering-1` | Whether evaluating, testing or monitoring a product's AI agent before release or in use is subject to a legal duty (for example sector or state AI rules) for Durion's products. | US federal and the states where customers are located (not listed); then Canada (federal and provincial) | Regulator guidance or statute; NIST AI RMF as a non-binding framework |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-ai-agent-engineering-1` | The Technical graph relates tech:capability/agent-evaluation-tooling to pt:subdomain/sre ('running of the evaluation and monitoring for its own product's agent'), and pt:journey/ai-model-change uses it in stage 3, but neither ontologies/technical/domain-models/context-map.md nor ontologies/product-team/domain-models/context-map.md has a row carrying agent evaluation tooling to a Product Team. Reported, not resolved; needs agreement from pt-product-development. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-ai-agent-engineering-1` | Whether proposed, not approved, AI agent requirements may serve as evaluation criteria. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Whether the Agent methods engineer also approves the criteria tied to ontology rules. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Which data may be used to test evaluation tooling in a sandbox (Business Support's security and privacy policies). | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Whether a change of model provider is also a team purchase or vendor change (journey stage 3 gap); not this capability's, noted only. | ontologies/product-team/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Who holds the Agent tooling engineer role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
