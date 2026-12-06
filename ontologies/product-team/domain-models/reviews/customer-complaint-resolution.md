---
id: pt:domain-model/review/customer-complaint-resolution
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Resolving a customer complaint

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/customer-complaint-resolution` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-customer-experience-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-customer-experience-1` | Is a complaint recorded apart from an ordinary customer support request (journey gap at stage 1 of Resolving a customer complaint)? | The specification's outcome for Support performance measurement (whether complaint handling is measured on its own) and possibly stage 1 of pt:journey/customer-complaint-resolution |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-customer-experience-1` | pt:subdomain/customer-support | pt:subdomain/business-analytics | Support data for the team's analysis (graph relation 'source of the team's analysis of support data') |
| `pt-customer-experience-1` | pt:subdomain/business-analytics | pt:subdomain/customer-support | The team's analysis of support data, back for improving support |
| `pt-customer-experience-1` | pt:subdomain/sales-customer-contracts | pt:subdomain/customer-support | Service levels promised to a customer, if support handling is measured against them (only SRE and Pricing & subscriptions read the register) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-customer-experience-1` | Rules on asking customers for satisfaction feedback (for example by email or text message) and on holding the responses tied to a customer contact. | US federal and the US states involved (not listed); Canada federal and provincial | Regulator guidance on commercial electronic messages and consumer privacy |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-customer-experience-1` | Which measures of support handling and satisfaction the team takes, and by which rules. | ontologies/product-team/domain-models/domain-map.md (Customer Experience open questions) |
| `pt-customer-experience-1` | How customers' satisfaction is gathered and whether a response may name a customer contact; needs Data Management & Security's privacy requirements. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether the row 'questions & complaints' carries satisfaction results or the domain's shared model is enough. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | How long support performance results and satisfaction responses are kept. | ontologies/business-support/domain-models/domain-map.md (retention schedule) |
| `pt-customer-experience-1` | The Business analyst is named at stage 1 of Designing and reviewing the support service with no edge to this capability. | ontologies/management/domain-models/domain-map.md (role questions) |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: passed
- `generate_catalog_index --check`: passed
- `validate_tools`: passed
- `generate_tools --check`: passed
