---
id: tech:domain-model/review/model-integration-provision
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Providing a model integration

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/model-integration-provision` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-ai-agent-engineering-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-ai-agent-engineering-1` | Who holds an AI model provider's account and contract: Management Team Procurement (as for a shared vendor) or each team, and if each team, does the Technical Team hold one for its sandbox? | The journey's stages (whether stage 3 can be reached and who requests the account) and a capability's owner for the provider relationship. |
| `tech-ai-agent-engineering-1` | Is a model integration's release approved in Model integration (graph mode reason), in Component maintenance and release (stage 5), or in both? | The specification's outcome for an approved integration and a capability's owner for the release approval. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-ai-agent-engineering-1` | tech:subdomain/automation-agent-tooling | tech:subdomain/reusable-frameworks-components | The approved model integration, for release and registration (stage 5). |
| `tech-ai-agent-engineering-1` | tech:subdomain/automation-agent-tooling | tech:subdomain/component-sourcing-build-or-buy | Selection of provider and model with Vendor and licence assessment (stage 1). |
| `tech-ai-agent-engineering-1` | pt:subdomain/product-engineering | tech:subdomain/automation-agent-tooling | A Product Team's need to use a model from an AI model provider (journey trigger). |
| `tech-ai-agent-engineering-1` | bss:subdomain/privacy-data-protection | tech:subdomain/automation-agent-tooling | The data classes that may be sent to an AI model provider (stage 2 outcome); no row carries privacy requirements or data rules to Automation & agent tooling. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-ai-agent-engineering-1` | Whether sending data, in particular personal data, to an AI model provider through an integration is subject to a legal duty (for example disclosure to a service provider, cross-border transfer, or rules on automated processing). | US federal and the states where the people and customers whose data it is are located (not listed); Canada federal (and provinces where it differs) | Regulator guidance and statute text (US FTC and state privacy regulators; Office of the Privacy Commissioner of Canada) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-ai-agent-engineering-1` | bss:catalog/capability/vendor-security-requirements (Used by) places tech:journey/model-integration-provision at stage 1; the Technical graph and journey map place Vendor security requirements at stage 2. Reported, not resolved; it changes no stage or owner. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-ai-agent-engineering-1` | Which data classes may be sent to an AI model provider; Business Support's policies decide and do not yet state them (stage 2 gap). | ontologies/business-support/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Criteria and deciding role for selecting a provider and model (stage 1), and whether it is Shared vendor selection's when the provider is used by every product. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | What follows when a provider's models or APIs cannot be reached while an integration is built. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | The access requests row between Automation & agent tooling and Identity & access management has no cross-domain contract; what is exposed (access) is Business Support's, so it would be written from that side (bss-data-management-security). | ontologies/business-support/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Component maintenance and release takes components from the maintained reusable set through Component intake, which this journey does not use; whether an integration enters through Component intake is not recorded. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Stale reference: bss:catalog/capability/vendor-security-requirements lists tech:journey/model-integration-provision at stage 1; the graph uses it at stage 2. | ontologies/business-support/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Who holds the Agent tooling engineer role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
