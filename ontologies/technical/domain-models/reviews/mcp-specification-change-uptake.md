---
id: tech:domain-model/review/mcp-specification-change-uptake
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Taking up a change to the MCP specification

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/mcp-specification-change-uptake` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-ai-agent-engineering-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-ai-agent-engineering-1` | Does Generator validation for other languages validate only MCP generators written in another programming language (graph, both journeys), or also OpenAPI and permissions generation for another technology (operating model, guide 5 'Language independence', Proposed)? The OpenAPI specification generation entry records the same gap. Needs agreement from tech-delivery-practices-tooling. | the specification's outcome (what is compared) and possibly a capability's owner (MCP tool generation or API documentation & contract tooling) |
| `tech-ai-agent-engineering-1` | After a change to the MCP specification, does a generator in another language recorded as equivalent keep its finding, need validating again against the updated reference generators, or count as not yet validated? | the journey's stages (whether this capability is in every pass through stage 3, and what stage 4 tells adopting teams) and the specification's outcome |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-ai-agent-engineering-1` | tech:subdomain/mcp-tool-generation | tech:subdomain/reusable-frameworks-components | The equivalence finding for a generator in another language, for the Recommendation and adoption register (stage 4 of this journey; stage 3 of tech:journey/generator-language-validation) |
| `tech-ai-agent-engineering-1` | tech:subdomain/mcp-tool-generation | Product Team (the generator's authors; subdomain not named) | The difference report for a generator in another language a Product Team offered |
| `tech-ai-agent-engineering-1` | tech:subdomain/tools-development-sandboxes | tech:subdomain/mcp-tool-generation | A ready tools-development sandbox for the comparison |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-ai-agent-engineering-1` | What the published MCP specification requires of a tool description, and so what an equivalent MCP tool catalog must hold | none (external specification, not law) | The MCP specification from the specification body (modelcontextprotocol.io), added to the Technical RAG |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-ai-agent-engineering-1` | No agreed reference set of OpenAPI.yaml and permissions.yaml inputs, and no criterion for what counts as an equivalent catalog (gap of tech:journey/generator-language-validation stage 2). | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Whether a generator in another language found equivalent is offered to Product Teams on the 'MCP generators' row, whose cross-domain contract is written for the reference generators' releases. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | The MCP specification itself is not in the Technical RAG. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Who holds the MCP generator maintainer role. | ontologies/management/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | No review of the personal-data flags by Data Management & Security (none of the six permissions touches personal data). | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
