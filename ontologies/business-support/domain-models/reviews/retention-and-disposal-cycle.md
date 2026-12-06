---
id: bss:domain-model/review/retention-and-disposal-cycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Keeping and disposing of records under the retention schedule

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/retention-and-disposal-cycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-shared-operations-1`, `pt-product-development-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-shared-operations-1` | Is removing company data from workplace equipment the disposal of records under the retention schedule (so the period must have passed before wiping), or of copies only? | The specification's outcome for equipment disposal: whether a retention-period check is a precondition and a scenario. |
| `pt-product-development-1` | Which Product Team capability disposes of records a product holds (customer data inside the product, outside off-boarding and retirement)? The journey names Live product maintenance at stage 5, whose graph description says nothing about records. | The capabilities named at stage 5 of bss:journey/retention-and-disposal-cycle, or the outcome of the Live product maintenance specification's disposal scenarios |
| `pt-product-development-1` | Who agrees that the product's AI agent may return to service after a halt? The graph's mode reason makes the Site reliability engineer accountable for restoring; pt:journey/ai-agent-misbehaviour records it as undecided. | The outcome of a Production AI agent oversight specification scenario (restoration) and precondition 1 of its contract |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-shared-operations-1` | bss:subdomain/records-management-retention | mgmt:subdomain/workplace-technology-support | Notice of a legal hold, or the answer to a hold check, for company data on equipment (also raised by bss:catalog/contract/legal-hold-handling open question 2) |
| `mgmt-shared-operations-1` | mgmt:subdomain/workplace-technology-support | bss:subdomain/records-management-retention | Evidence of disposal of equipment and the data on it (retention journey, stage 6) |
| `mgmt-shared-operations-1` | mgmt:subdomain/workplace-technology-support | mgmt:subdomain/accounting-financial-reporting | Report of a piece of equipment disposed of, for the books (also open in mgmt:catalog/contract/fixed-asset-accounting) |
| `mgmt-shared-operations-1` | bss:subdomain/security-policy-risk | mgmt:subdomain/workplace-technology-support | The security policies data removal works within (already open in mgmt:catalog/policy/workplace-technology-within-security-and-access-policies) |
| `pt-product-development-1` | bss:subdomain/records-management-retention | pt:subdomain/product-engineering | The retention schedule, legal hold notices and the approved disposal method for records the product holds (customer data inside the product) |
| `pt-product-development-1` | bss:subdomain/records-management-retention | pt:subdomain/sre | The retention schedule and legal hold notices for AI agent logs (the action trail) |
| `pt-product-development-1` | pt:subdomain/product-engineering | bss:subdomain/records-management-retention | Evidence of disposal of records the product holds |
| `pt-product-development-1` | pt:subdomain/sre | bss:subdomain/records-management-retention | Evidence of disposal of AI agent log entries |
| `pt-product-development-1` | bss:subdomain/security-operations-incident-response | pt:subdomain/product-engineering | Notice to the team of which vulnerabilities to fix |
| `pt-product-development-1` | pt:subdomain/sre | pt:subdomain/catalog-stewardship-change-control | The catalog rule an AI agent acted on, for correction (between Product Development and Product Ontology) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-shared-operations-1` | Rules on removing data from workplace equipment before disposal (beyond 16 CFR 682 for consumer report information, already in the RAG) | US federal and the states involved (not listed); then Canada federal and provincial | regulation; regulator guidance; standards body guidance on media sanitization |
| `mgmt-shared-operations-1` | Electronic-waste disposal rules | US states involved (not listed); Canada provincial | state and provincial regulation |
| `pt-product-development-1` | How customer data inside a product must be deleted or destroyed, and whether deletion must be evidenced | US federal and the states where customers and data are (not listed); then Canada federal and provincial | Regulator guidance or statute (FTC; state privacy and data-disposal laws; PIPEDA and OPC guidance) |
| `pt-product-development-1` | Whether any law requires AI agent logs or action trails to be kept, for how long, or deleted | US federal and states (not listed); Canada federal | Statute or regulator guidance on AI systems and automated decision-making |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-shared-operations-1` | What follows when company data cannot be removed, or the role holder does not accept the removal | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | What follows when an outside disposal vendor fails | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Which asset state the register shows after disposal (no list of states recorded) | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Workplace mail and chat disposal has no capability in Workplace technology & support (retention journey stage 5 gap) | ontologies/management/domain-models/domain-map.md |
| `pt-product-development-1` | No context-map row carries the retention schedule, legal hold notices or the disposal method from Records management & retention to the Product Team beyond the off-boarding data rules; no row carries evidence of disposal back. | ontologies/business-support/domain-models/domain-map.md |
| `pt-product-development-1` | Which wrong actions halt the product's AI agent automatically, with no approval; the AI standards are not written. | ontologies/technical/domain-models/domain-map.md |
| `pt-product-development-1` | Content, frequency and sending role of a Product Team's AI agent risk report to Enterprise risk. | ontologies/management/domain-models/domain-map.md |
| `pt-product-development-1` | No context-map row carries a vulnerability notice from Security operations & incident response into Product engineering (the incident row lands in SRE). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | The standards rows ('approved standards', 'technical standards') land in Product engineering; Production AI agent oversight sits in SRE and the graph relates it to both standards subdomains. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | Whether the AI agent's action trail holds personal data, and which privacy requirement applies to it. | ontologies/business-support/domain-models/domain-map.md |
| `pt-product-development-1` | No capability covers defect triage and prioritization against planned work (gap, pt:journey/defect-resolution stage 2). | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
