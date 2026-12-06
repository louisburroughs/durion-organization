---
id: tech:domain-model/review/agent-evaluation-tooling-release
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Providing agent evaluation tooling

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/agent-evaluation-tooling-release` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-ai-agent-engineering-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-ai-agent-engineering-1` | Are the AI agent requirements drafted in Agent requirements drafting (Automation & agent tooling) or in AI agent standards proposal (Technical standards), whose graph description also says 'Drafting and proposing'? | a capability's owner (which subdomain and role hold drafting), and stage 1 of tech:journey/agent-evaluation-tooling-release and stage 3 of tech:journey/agent-requirements-proposal |
| `tech-ai-agent-engineering-1` | May drafted, not yet approved, AI agent requirements serve as evaluation criteria that Product Teams rely on (the journey trigger says 'approved or proposed')? | a specification's outcome: whether stage 1 of tech:journey/agent-evaluation-tooling-release can hand a draft to Agent evaluation tooling at all |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-ai-agent-engineering-1` | tech:subdomain/automation-agent-tooling | tech:subdomain/technical-standards | The confirmed draft of the AI agent requirements, to be put forward as a proposed standard |
| `tech-ai-agent-engineering-1` | bss:subdomain/security-policy-risk | tech:subdomain/automation-agent-tooling | The published security and privacy policies the AI agent requirements must apply (the only row ends in Technical standards) |
| `tech-ai-agent-engineering-1` | pt:subdomain/devops | tech:subdomain/automation-agent-tooling | A Product Team's request for automation in its delivery pipeline (tech:journey/pipeline-automation-request, stage 1) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-ai-agent-engineering-1` | Whether any law sets requirements for AI agents (behaviour, autonomy, human oversight, checks) that drafted AI agent requirements must apply | US federal and the states where customers and data are (not listed); Canada federal and provincial; EU AI Act noted only as beyond scope | Statute or regulator guidance; NIST AI RMF as a non-binding framework |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-ai-agent-engineering-1` | Within the Technical Team (tech-ai-agent-engineering and tech-architecture-standards): tech:capability/agent-requirements-drafting and tech:capability/ai-agent-standards-proposal both describe drafting the AI agent requirements, in different subdomains. Not resolved; raised for the steward. |
| `tech-ai-agent-engineering-1` | tech:catalog/contract/ontology-check-integration cites the row 'automation' as having no cross-domain contract; one is now written in this run (automation-agent-tooling-to-ci-cd-practices-pipeline-tooling-automation), so its Inputs row and open question 4 are out of date. Not edited (another agent's file). |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-ai-agent-engineering-1` | No context-map row carries drafted AI agent requirements from Automation & agent tooling to Technical standards; needs agreement from tech-architecture-standards. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | No context-map row carries Business Support's security and privacy policies to Automation & agent tooling; needs agreement from bss-data-management-security. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Onward route of pipeline automation from CI/CD practices & pipeline tooling to a Product Team (possibly 'pipeline tooling, CI checks'); needs agreement from tech-delivery-practices-tooling. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Whether a failing automation step stops a team's pipeline or release; candidate to merge with tech.undecided.ontology-check-failure-effect-not-defined. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Whether the tool-catalog refresh is one of the pipeline automations (graph, MCP generator maintainer) or travels only on its own row from MCP tool generation. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Two approvals in series (Agent tooling engineer for the release, Pipeline tooling engineer for the packaged steps): whether both are meant. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Which data may be used to test pipeline automation in a sandbox. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Who holds the Agent tooling engineer role, and whether it is the approver the mode reasons call 'a role holder'. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
