---
id: pt:domain-model/review/shared-asset-change-response
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Responding to a change in a shared model, generator or validation tool

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/shared-asset-change-response` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-delivery-practices-tooling-1`, `tech-knowledge-engineering-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-delivery-practices-tooling-1` | Are MCP catalog refresh (CI/CD practices & pipeline tooling) and Tool-catalog refresh in pipelines (MCP tool generation) one capability, or does packaging a released generator as a step stay with MCP tool generation while this capability only offers the step to the teams and keeps the offer current (Proposed by this domain, consistent with the existing cross-domain contract's Owner section)? Needs agreement from tech-ai-agent-engineering. | a capability's owner (a merge would leave one owner, Pipeline tooling engineer or MCP generator maintainer) |
| `tech-delivery-practices-tooling-1` | When a generator version is found faulty or withdrawn (this journey's trigger), is an offered catalog refresh step that runs it withdrawn from the offer, kept with a warning, or simply superseded by a corrected step; and which versions count as 'supported' for the journey's outcome? | a specification's outcome (no scenario can be written for the withdraw operation until decided) |
| `tech-knowledge-engineering-1` | The trigger of pt:journey/shared-asset-change-response is 'a change, withdrawal or fault'. Shared model fault notification carries only faults and withdrawals; no capability in stage 1 carries notice of an ordinary new version or other change of a shared model. Should a capability (for example Model adoption record, or a new one) be added to stage 1, or the trigger narrowed? | the journey's stages (stage 1's capabilities or the trigger) |
| `tech-knowledge-engineering-1` | Must a team warned that a shared model it adopted is faulty or withdrawn act, by when, and may it keep using the model meanwhile? | a specification's outcome (Shared model fault notification and Shared asset dependency tracking) |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-delivery-practices-tooling-1` | tech:subdomain/ci-cd-practices-pipeline-tooling | pt:subdomain/contracts-mcp-tool-catalog | The graph names Contracts & MCP tool catalog as 'destination of the refreshed tool catalog'; no context-map row runs from CI/CD practices & pipeline tooling there (the catalog is refreshed inside the team, so this may be descriptive only). |
| `tech-delivery-practices-tooling-1` | tech:subdomain/mcp-tool-generation | tech:subdomain/ci-cd-practices-pipeline-tooling | Notice that a generator version a step runs has been found faulty or withdrawn; the 'tool-catalog refresh' row carries steps, not fault notices. |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-knowledge-engineering-1` | pt:journey/shared-asset-change-response's trigger says 'The Technical Team notifies a change, withdrawal or fault'; the Technical domain map's decision 'Who governs shared semantic models?' makes the governing team (often a Product Team) the one that finds and raises a fault, the registry only passing it on. Wording only; changes none of a journey's stages, a capability's owner or a specification's outcome. Park in ontologies/product-team/domain-models/domain-map.md (needs agreement from pt-product-ontology). |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-delivery-practices-tooling-1` | Onward row for the step: Proposed 'pipeline tooling, CI checks' (to DevOps) rather than 'MCP generators'; the neighbouring entry's open question 2 asked tech-delivery-practices-tooling for agreement. Needs agreement from pt-product-ontology. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | The cross-domain contract ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks lists only the dependency watch tooling in Exposed; the offered catalog refresh step (and its event tech:event/mcp-catalog-refresh/catalog-refresh-step-offered) should be added there if the route is agreed. Not edited in this run. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Missing or stale inputs (rule 14, Proposed) and delivered versus deployed API version (guide 5, Proposed) remain undecided, as for Tool-catalog refresh in pipelines and MCP catalog generation. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | The existing codes tech.undecided.catalog-refresh-stale-input-handling-not-defined and tech.undecided.catalog-refresh-api-version-not-defined say 'A step is to be packaged'; this contract also raises them when offering; their meaning could be widened and raised_by extended to tech:catalog/contract/mcp-catalog-refresh (also for tech.not-ready.catalog-refresh-step-not-published, tech.not-found.catalog-refresh-step-not-found and tech.undecided.catalog-refresh-packaging-line-not-drawn). | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Role question: who holds the Pipeline tooling engineer role. | ontologies/management/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | The cross-domain contract for the row 'shared model registry; originating team governs' does not list the governing team's raising of a fault (Required) or the warning (Exposed); it should be extended so the emitted event tech:event/shared-model-fault-notification/shared-model-fault-warning rests on a listed fact. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Edge outside this journey: tech:capability/shared-model-fault-notification requires tech:capability/model-adoption-record (precondition 3; tech:journey/shared-model-fault-or-withdrawal stages 2 then 3). Not reported as a journey edge; Model adoption record has no catalog entry yet. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Registry statuses for faulty, superseded or withdrawn models are not defined, so whether a superseded model is warned about is open (gap, tech:journey/shared-model-fault-or-withdrawal stage 5). | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Who receives a warning for a recorded adopting team that can no longer be reached (product handed over, retired, sold; team rebuilt). | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | A team that uses a shared model without a recorded adoption is not warned; how adoptions reach Model adoption record is open (cross-domain contract open question 2). | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Whether the warning carries the governing team's description of the fault or correction guidance (Ontology rule correction method, tech:journey/shared-model-fault-or-withdrawal stage 4). | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | The uses in tech:journey/shared-model-fault-or-withdrawal (home) and tech:journey/shared-model-governance-handover stage 4 were not examined. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Who holds the Semantic registry curator role. | ontologies/management/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Whether 'Adopting team' (Technical glossary, recommendation and adoption register) also covers a recorded adopter of a shared model; proposed here as a separate term. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
