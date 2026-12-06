---
id: tech:domain-model/review/technology-scouting-to-experiment
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Scouting a new technology into an experiment

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/technology-scouting-to-experiment` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-ai-agent-engineering-1`, `tech-experimentation-innovation-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-ai-agent-engineering-1` | Does a change to the MCP specification start tech:journey/technology-scouting-to-experiment? The journey's trigger names scouting, a vendor, an open-source community and a model provider change, not a specification body, and the capability already has its own route (tech:journey/mcp-specification-change-uptake). If not, MCP specification tracking leaves stage 1. | the journey's stages (stage 1 capabilities) |
| `tech-ai-agent-engineering-1` | Stage 1 names the Technology researcher, the Model provider watcher and the Agent tooling engineer but not the MCP generator maintainer, who owns MCP specification tracking. Should the owner be named in the stage, or does the capability not belong there? | the journey's stages (stage 1 roles) |
| `tech-experimentation-innovation-1` | In 'Scouting a new technology into an experiment', may the Technology researcher send one scouted topic to an experiment on their own choice between planning cycles, or does it need the Technical Team's consensus (as in 'Setting the research agenda', stage 4) first? | The stages of tech:journey/technology-scouting-to-experiment (a consensus stage after stage 2, or none) and the outcome of the specification's third scenario for this journey; precondition 4 of the contract. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-ai-agent-engineering-1` | tech:subdomain/mcp-tool-generation | tech:subdomain/technology-research-experiments | A specification change worth scouting or an experiment, as a candidate for the research agenda (tech:journey/technology-scouting-to-experiment, stages 1 to 2). |
| `tech-ai-agent-engineering-1` | tech:subdomain/automation-agent-tooling | tech:subdomain/mcp-tool-generation | The Agent tooling engineer's assessment of a specification change's effect on agent frameworks and model integration (same domain, shared kernel; no inside-team link row either). |
| `tech-experimentation-innovation-1` | tech:subdomain/technology-research-experiments | tech:subdomain/project-management | The agreed research agenda, for planning the team's work (graph relation 'planning of the team's work from the agreed agenda'); the Technical context map records no link to any Team Management subdomain. |
| `tech-experimentation-innovation-1` | mgmt:subdomain/strategy | tech:subdomain/technology-research-experiments | Strategic themes the agenda takes into account (graph relation; tech:journey/research-agenda-cycle stage 2); no row carries strategic themes to the Technical Team. |
| `tech-experimentation-innovation-1` | tech:subdomain/consensus-decisions-escalation | tech:subdomain/technology-research-experiments | The team's consensus on the agenda draft (tech:journey/research-agenda-cycle stage 4); no row inside the team. |
| `tech-experimentation-innovation-1` | tech:subdomain/mcp-tool-generation | tech:subdomain/technology-research-experiments | Signals of MCP specification changes as candidate topics (stage 1 of tech:journey/technology-scouting-to-experiment); same gap as Technology scouting open question 4. |
| `tech-experimentation-innovation-1` | tech:subdomain/automation-agent-tooling | tech:subdomain/technology-research-experiments | Signals of new or changing AI models from Model provider watch as candidate topics (stage 1 of tech:journey/technology-scouting-to-experiment). |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-experimentation-innovation-1` | The Technical graph relates tech:capability/research-agenda-setting to mgmt:subdomain/strategy as the 'source of the strategic themes the agenda takes into account', and tech:journey/research-agenda-cycle stage 2 reads Strategic theme setting; but the only Management-to-Technology research & experiments row in both context maps is 'technical priorities', sent from Product portfolio management (ontologies/management/domain-models/context-map.md, Technical Team row; ontologies/technical/domain-models/context-map.md, section 4). Which Management subdomain feeds the agenda, and whether themes or priorities bind it, is not settled. Would change: none of a journey's stages, an owner or a specification outcome directly; park in the Technical domain map's open questions, needs agreement from mgmt-strategy-governance. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-ai-agent-engineering-1` | Limits of unattended watching of the MCP specification (sources, published or draft versions, parts, frequency). | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Boundary between MCP specification tracking (translating changes into generator updates) and MCP tool catalog generation (updating the generators, uptake journey stage 3), both in MCP tool generation. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | What follows a declined generator update. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Through what the published MCP specification is received, and what follows when it cannot be read. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Edges with MCP tool catalog generation, Component adoption support and the Product Team's MCP catalog generation belong to tech:journey/mcp-specification-change-uptake and were not reported here. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | How candidate topics are ranked against each other (gap in tech:journey/innovation-intake-and-experiment stage 3). | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether a candidate not chosen is set aside with a reason at agenda setting or only after an experiment. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | How long an agenda draft and an agreed research agenda are kept (retention schedule reaches them; no period set). | ontologies/business-support/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Who holds the Technology researcher role. | ontologies/management/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Cross-domain contract for the row 'technical priorities' (Product portfolio management to Technology research & experiments) is the Management Team's to write. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
