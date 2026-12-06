---
id: pt:domain-model/review/catalog-first-behavior-change
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Changing product behavior through the catalog first

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/catalog-first-behavior-change` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-customer-experience-1`, `tech-ai-agent-engineering-1`, `tech-delivery-practices-tooling-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-customer-experience-1` | At stage 8 of pt:journey/catalog-first-behavior-change, does Help content currency redraft lagging content itself (as its graph mode reason says), or should User guide and help content authoring be added to the stage, as in pt:journey/help-content-update where currency only identifies affected content and authoring rewrites it? | the journey's stages (stage 8 capabilities) and the outcome of the specification's update scenarios |
| `pt-customer-experience-1` | Does an approved update to help content wait for the changed behaviour to be released to customers, or is it brought in step as soon as the catalog changes? | the journey's stages (whether a release stage precedes stage 8) and a specification's outcome |
| `tech-ai-agent-engineering-1` | Are Tool-catalog refresh in pipelines (MCP tool generation, owned by the MCP generator maintainer) and MCP catalog refresh (CI/CD practices & pipeline tooling, owned by the Pipeline tooling engineer) one capability, and if not, where does packaging the generators end and providing the pipeline step begin? Both graph descriptions say much the same and both sit in stage 2 of the same two Technical journeys. | a capability's owner (which subdomain and role hold the refresh step), and the stages of tech:journey/mcp-catalog-pipeline-adoption and tech:journey/mcp-catalog-refresh-setup |
| `tech-ai-agent-engineering-1` | What does the refresh step do with an operation that lacks documentation or a permissions.yaml entry, or with stale entries: stop the delivery, leave the operation out, or report it? Rule 8 (Established) requires them; rejection in CI is rule 14 (Proposed). | a specification's outcome (this capability, tech:capability/mcp-tool-catalog-generation and pt:capability/mcp-catalog-generation, which carry the same open question) |
| `tech-delivery-practices-tooling-1` | When the contract compatibility check reports an incompatible change, does the team's pipeline stop, and how does the finding bear on the team's release decision (or on whether engineering may start, stage 7)? Only an approved standard could make it binding. | The specification's outcome for an incompatible change (no scenario written), and possibly whether stage 5 must pass before stage 6 and 7 (precedes would become requires). |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-customer-experience-1` | Product Development (Release planning and rollback / Feature implementation) | pt:subdomain/customer-onboarding-education | Notice of what a release changes, as a currency signal (already reported for User guide and help content authoring) |
| `pt-customer-experience-1` | pt:subdomain/customer-onboarding-education | pt:subdomain/catalog-stewardship-change-control | A help content gap that needs meaning the catalog lacks (cross-domain contract open question 2) |
| `tech-ai-agent-engineering-1` | tech:subdomain/tools-development-sandboxes | tech:subdomain/mcp-tool-generation | a ready sandbox for packaging and testing the catalog refresh step |
| `tech-ai-agent-engineering-1` | pt:subdomain/devops | tech:subdomain/mcp-tool-generation | a Product Team's request for its MCP tool catalog to be refreshed on delivery (trigger of tech:journey/mcp-catalog-pipeline-adoption; its stage 1 uses Tooling needs gathering, so the request may arrive through Packaging & dissemination instead) |
| `tech-delivery-practices-tooling-1` | tech:subdomain/api-documentation-contract-tooling | pt:subdomain/contracts-mcp-tool-catalog | A release of the contract compatibility check, run by the Contract and tool curator in this journey (stage 5). The only row to a Product Team is CI/CD practices & pipeline tooling to DevOps, 'pipeline tooling, CI checks'; proposed as the route, not confirmed. |
| `tech-delivery-practices-tooling-1` | pt:subdomain/contracts-mcp-tool-catalog | tech:subdomain/api-documentation-contract-tooling | Reports of missed or false compatibility findings (tech:journey/contract-compatibility-check-lifecycle, stage 5); no row carries findings back. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-customer-experience-1` | Whether help content and training customers use must meet a digital accessibility standard, and which | US federal and the US states involved (not listed); then Canada, federal and provincial | Regulator guidance (for example ADA.gov) and the applicable statute or regulation |
| `tech-ai-agent-engineering-1` | What the published MCP specification requires of a tool description, which the generated catalog the step refreshes must meet | none (specification body, not law) | MCP specification (modelcontextprotocol.io), as a RAG source |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-ai-agent-engineering-1` | Within the Technical Team, not cross-team: tech:capability/tool-catalog-refresh-in-pipelines (MCP tool generation) and tech:capability/mcp-catalog-refresh (CI/CD practices & pipeline tooling) describe nearly the same work with different owners; reported to tech-delivery-practices-tooling, not resolved. |
| `tech-ai-agent-engineering-1` | pt:catalog/capability/mcp-catalog-generation (open question 5) says the Technical Team's MCP generators row has no cross-domain contract; one exists (tech:catalog/contract/mcp-tool-generation-to-contracts-mcp-tool-catalog-mcp-generators). Stale statement in the Product Team entry, no change to stages, owners or outcomes; park in ontologies/product-team/domain-models/domain-map.md. |
| `tech-delivery-practices-tooling-1` | Not a contradiction, a shared gap: pt:catalog/contract/contract-definition raises pt.undecided.incompatible-contract-change and this contract raises tech.undecided.compatibility-failure-effect-not-defined for the same undecided question; one answer should settle both. |
| `tech-delivery-practices-tooling-1` | The specification-contract-methods cross-domain contract (open question 1) reads its row as carrying the method and templates, not product contracts; this run agrees: product contracts stay with each team and only the method crosses. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-customer-experience-1` | Who checks the accessibility of updated help content, and against what standard. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | How updated help content reaches customers; no context-map row from Customer onboarding & education to Customers. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether help content passes Governance's disclosure gate. | ontologies/management/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether and how customers who relied on wrong help content are told (gap on pt:journey/catalog-error-correction stage 7). | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether training updates (Customer training delivery) are approved under this capability or their own. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Policy catalog-updated-before-behavior-changes, statement 2, lists what follows a catalog update and does not name help content; whether it should. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether support reports or help content may carry customer data or a person; the personal-data flags assume not. | ontologies/business-support/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Which row carries the catalog refresh step on to a Product Team: pipeline tooling, CI checks (CI/CD practices & pipeline tooling to DevOps) or MCP generators (MCP tool generation to Contracts & MCP tool catalog). | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Whether the refresh describes the delivered or the deployed API version (guide 5's proposed CI control). | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Whether a packaged step needs a test result before it is made available, and how a step that runs a faulty generator version is withdrawn (tech:journey/generator-fault-correction uses MCP catalog refresh, not this capability). | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | What the packaging rules are that the graph says a role owns. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Whether pt:capability/mcp-catalog-generation's guarantee 2 (regenerated automatically in the delivery pipeline) requires this capability's step, which would turn the parallel_with edge into requires. | ontologies/product-team/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Who holds the MCP generator maintainer role. | ontologies/management/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Which route carries the check to a Product Team: CI/CD practices & pipeline tooling's row 'pipeline tooling, CI checks' to DevOps (proposed) or a new row to Contracts & MCP tool catalog; the cross-domain contract on the CI/CD row lists only dependency watch tooling. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | What the check compares (capability and cross-domain contracts, the generated OpenAPI.yaml, or both) and which kinds of change count as incompatible; the contract method does not say. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | How a deliberate breaking change is versioned and announced (journey-map gap). | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Which earlier version a change is compared with (last released, or the version tied to the catalog version). | ontologies/product-team/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Who approves a release of the check before it is made available. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
