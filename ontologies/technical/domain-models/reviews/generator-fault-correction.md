---
id: tech:domain-model/review/generator-fault-correction
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Correcting a faulty MCP generator

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/generator-fault-correction` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-ai-agent-engineering-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-ai-agent-engineering-1` | When does a wrong permission mapping produced by a generator count as a security incident to refer to Business Support, and by which row? (stage 2 gap; needs agreement from bss-data-management-security) | The journey's stages: whether stage 2 runs always, conditionally or not at all, and whether a scenario of this capability refers the fault |
| `tech-ai-agent-engineering-1` | Must every adopting team regenerate its catalog after a generator fault warning? The journey's outcome says every adopting team 'has regenerated its catalog'; the Technical domain map says only approved standards bind. | A specification's outcome (this capability's 'requires nothing of the team') and the journey's outcome |
| `tech-ai-agent-engineering-1` | Are MCP generators recommendations the one register holds, so that stage 3 can name the adopting teams; if not, how are teams that took a version reached? | The journey's stages: stage 3 (register) may not be the source of the recipients |
| `tech-ai-agent-engineering-1` | Does the warning wait for the corrected generator's release, go with it, or may it go before a fix exists? The journey puts the warning (stage 4) before the release into the refresh step (stage 5). | The journey's stages (order of 4 and 5) and this capability's outcome |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-ai-agent-engineering-1` | pt:subdomain/contracts-mcp-tool-catalog (or a pipeline check in a team's own pipeline) | tech:subdomain/mcp-tool-generation | A report that a released generator produced a wrong MCP tool catalog or permission mapping (stage 1); the MCP generators row runs one way |
| `tech-ai-agent-engineering-1` | tech:subdomain/mcp-tool-generation | pt:subdomain/contracts-mcp-tool-catalog | The generator fault warning (stage 4). The 'MCP generators' row exists and its cross-domain contract says notices 'may travel the same row', but its Exposed table does not list a warning; adding it would change that contract |
| `tech-ai-agent-engineering-1` | tech:subdomain/reusable-frameworks-components | tech:subdomain/mcp-tool-generation | The teams the register shows as having adopted a generator (stage 3 to stage 4) |
| `tech-ai-agent-engineering-1` | tech:subdomain/mcp-tool-generation | bss:subdomain (Security operations & incident response) | Referral of a wrong permission mapping with a security effect (stage 2) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-ai-agent-engineering-1` | Whether any law or customer contract requires notice to users when tooling produced an MCP tool catalog that exposed a tool beyond its permissions, and within what period | US federal and the states involved (not listed); Canada federal and provincial | Regulator guidance on security incident and breach notice; Business Support's security policy once written |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-ai-agent-engineering-1` | tech:journey/generator-fault-correction outcome ('every adopting team ... has regenerated its catalog') reads as a requirement on Product Teams, while the Technical domain map ('Demonstrate, don't police') and the Product Team context map (Technical Team to Product Development and Product Ontology: open host service, adopted by demonstrated value) say nothing from the Technical Team binds a team. Needs agreement from pt-product-ontology; reported, not resolved. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-ai-agent-engineering-1` | No context-map row carries a fault report from a Product Team or a pipeline check back to MCP tool generation (MCP generators contract, open question 3). | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Whether the MCP generators cross-domain contract's Exposed table should list the generator fault warning; until it does, no event is emitted. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | The graph description says this capability 'releases a corrected generator', while the journey releases it through MCP tool catalog generation at stage 5; both sit in MCP tool generation with the same accountable role. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | What happens to a faulty generator version and to an offered refresh step that runs it (existing code tech.undecided.catalog-refresh-step-withdrawal-not-defined). | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | The mode reason says 'a role holder' approves; the files take the accountable MCP generator maintainer. Whether the Component maintainer or a Product Team role also confirms the fault at stage 1 is not recorded. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Who holds the MCP generator maintainer role. | ontologies/management/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | No period for sending a warning is recorded. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
