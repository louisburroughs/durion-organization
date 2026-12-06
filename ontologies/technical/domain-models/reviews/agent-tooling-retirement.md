---
id: tech:domain-model/review/agent-tooling-retirement
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Retiring agent tooling or a generator

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/agent-tooling-retirement` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-experimentation-innovation-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-experimentation-innovation-1` | When a tools-development sandbox is retired while it still holds records that must be kept (under a legal hold, or before their published period has passed), are the records kept in the sandbox, which then is not fully retired, or moved somewhere they are kept, and where? | The outcome of the specification's retirement scenarios and the journey's outcome ('its sandboxes are retired'); possibly a stage that moves records before retirement. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-experimentation-innovation-1` | tech:subdomain/reusable-frameworks-components (and tech:subdomain/consensus-decisions-escalation) | tech:subdomain/tools-development-sandboxes | Notice that agent tooling or a generator is retired and withdrawn from the register, so the sandboxes kept for it are no longer needed (tech:journey/agent-tooling-retirement, stages 2 and 3 to 5) |
| `tech-experimentation-innovation-1` | tech:subdomain/automation-agent-tooling and tech:subdomain/mcp-tool-generation | tech:subdomain/tools-development-sandboxes | Which sandboxes are kept for the agent tooling or generator being retired |
| `tech-experimentation-innovation-1` | bss:subdomain/records-management-retention | tech:subdomain/tools-development-sandboxes | The published retention periods and legal holds for records held in sandboxes (journey map 'Leads to: bss Records management & retention: retention rules for sandbox records'; bss policy open question 2) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-experimentation-innovation-1` | Whether any rule requires keeping, or bars disposing of, the contents of a non-production software environment (for example logs written by an AI agent under test) when it is decommissioned | US federal and the states involved (not listed); Canada federal and provincial | Regulator guidance on records retention and on personal data in test environments |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-experimentation-innovation-1` | No contradiction found. Tension noted, not a conflict between teams: the journey's outcome ('its sandboxes are retired') and the Business Support decision that the holder keeps a record for its period and under a legal hold cannot both hold for a sandbox still holding such records (see for_steward). |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-experimentation-innovation-1` | The limits of unattended sandbox upkeep, and which role sets them (graph mode reason 'within set limits'). | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | How the notice that a sandbox is no longer needed reaches Tools-development sandboxes, in this journey from Architecture & Standards or AI & Agent Engineering. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Which contents of a sandbox count as records (for example agent logs written during trials) and which may be discarded with it. | ontologies/business-support/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether retiring the sandboxes of agent tooling waits for migration help to adopters (stage 4) to end, for example while a demonstration still runs in one. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | What 'current' means for a sandbox, and how often upkeep runs; no frequency or time limit is recorded. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | A sandbox shared by several pieces of tooling or experiments, only one of which is retired. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
