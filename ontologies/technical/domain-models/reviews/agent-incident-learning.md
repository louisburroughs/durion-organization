---
id: tech:domain-model/review/agent-incident-learning
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Learning from a product agent incident

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/agent-incident-learning` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-ai-agent-engineering-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-ai-agent-engineering-1` | In tech:journey/agent-incident-learning, does stage 4 hand a confirmed fault on to tech:journey/agent-tooling-fault-correction (with its confirmation by Cross-context validation, security referral, register and adoption-help stages), or does this journey warn adopters itself with Agent tooling fault notification alone? | the journey's stages (stage 4 and its hand-over to agent-tooling-fault-correction) |
| `tech-ai-agent-engineering-1` | May an agent tooling fault notice go to adopters before a corrected version exists, or must the recommendation then be withdrawn instead (Component advisory and withdrawal)? | a specification's outcome (the approved-notice scenario) and possibly the capability that withdraws agent tooling |
| `tech-ai-agent-engineering-1` | Are agent frameworks, automation tools and model integrations recommendations the one register holds, so that it shows whom to warn? | a specification's outcome (who receives the notice) |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-ai-agent-engineering-1` | pt:subdomain/sre | tech:subdomain/automation-agent-tooling | Post-incident findings about a Product Team's AI agent, its tools or its model (journey stage 2 gap; pt.undecided.incident-lessons-to-technical-team-not-agreed) |
| `tech-ai-agent-engineering-1` | tech:subdomain/automation-agent-tooling | pt:subdomain/product-engineering | Agent tooling fault notice with the corrected version (graph relation; the only row carries model change notices) |
| `tech-ai-agent-engineering-1` | tech:subdomain/reusable-frameworks-components | tech:subdomain/automation-agent-tooling | The teams the register shows as having adopted the faulty agent tooling (graph relation) |
| `tech-ai-agent-engineering-1` | tech:subdomain/automation-agent-tooling | tech:subdomain/packaging-dissemination | The corrected version, for help to adopting teams to take it up (graph relation) |
| `tech-ai-agent-engineering-1` | tech:subdomain/automation-agent-tooling | bss:subdomain/security-operations-incident-response | A fault in agent tooling with a security effect (tech:journey/agent-tooling-fault-correction stage 2) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-ai-agent-engineering-1` | Whether any law or customer contract requires notice of a fault in AI or agent tooling to those who use it, or a time limit for such notice | US (federal and the states involved, not listed); Canada (federal and provincial) | Regulator or statute text; Durion's customer contract terms |
| `tech-ai-agent-engineering-1` | Whether a fault in an AI system that contributed to an incident triggers a reporting duty beyond the US and Canada (for example serious-incident reporting for AI systems) | EU (background only; not researched) | eur-lex.europa.eu (EU AI Act) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-ai-agent-engineering-1` | No context-map row carries post-incident findings from SRE, the notice to Product engineering, the adopting teams from the register, or the corrected version to Packaging & dissemination | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Whether a role besides the Agent tooling engineer (for example the Component maintainer) approves a notice | ontologies/management/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Referral of a security-relevant fault in agent tooling to Business Support, and by which row | ontologies/business-support/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Which incident data may enter a tools-development sandbox to reproduce a fault | ontologies/business-support/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | No period for sending a fault notice is recorded | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Who holds the Agent tooling engineer role | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
