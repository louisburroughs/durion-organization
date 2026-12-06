---
id: pt:domain-model/review/support-service-review
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Designing and reviewing the support service

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/support-service-review` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-customer-experience-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-customer-experience-1` | Does Support service design set the limits within which AI answers support requests, and what makes a case escalated, disputed or sensitive (pt:catalog/contract/support-request-handling, open question 4)? | A specification's outcome: Support request handling's scenario on AI answering within set limits, and whether Support service design gets a scenario for setting them. |
| `pt-customer-experience-1` | Must the support service be designed against the service levels promised to customers in the contract register, and if so, should a context-map row run from Sales & customer contracts to Customer support? | A specification's outcome (Support service design and Support demand planning would gain scenarios against promised levels) and the journey's stage 3 inputs. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-customer-experience-1` | pt:subdomain/customer-support | pt:subdomain/project-management | Support effort needed (graph relation of pt:capability/support-demand-planning; journey hands_to 'Management: project management (support effort)') |
| `pt-customer-experience-1` | pt:subdomain/business-analytics | pt:subdomain/customer-support | Usage and customer analysis for the support demand forecast (graph relation) |
| `pt-customer-experience-1` | pt:subdomain/customer-support | pt:subdomain/consensus-decisions-escalation | Proposed support service design for the team's agreement, and the team's decision back (journey stages 3 and 5) |
| `pt-customer-experience-1` | pt:subdomain/customer-support | pt:subdomain/sre | Alignment of support escalation procedures with incident handling, beyond reported incidents (graph relation of pt:capability/support-service-design) |
| `pt-customer-experience-1` | pt:subdomain/sales-customer-contracts | pt:subdomain/customer-support | Service levels promised to each customer (contract register), for designing and planning support |
| `pt-customer-experience-1` | pt:subdomain/customer-support | pt:subdomain/purchasing-outside-services | Need for a support tool the agreed design names |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-customer-experience-1` | Accessibility requirements for customer support channels (for example whether and how a product's support channels must be accessible to customers with disabilities) | US federal (ADA) and the US states involved (not listed); Canada federal and provincial | Regulator guidance (ada.gov; Canadian accessibility regulators) |
| `pt-customer-experience-1` | Rules on calling, texting or recording customers through a support channel | US federal and the US states involved (not listed); Canada federal and provincial | Regulator rules or statutes (not on the research allow-list; candidate sources to be named) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-customer-experience-1` | Which periods a support demand forecast covers and how often it is made. | ontologies/product-team/domain-models/domain-map.md (Open questions) |
| `pt-customer-experience-1` | How support request volume is turned into support effort. | ontologies/product-team/domain-models/domain-map.md (Open questions) |
| `pt-customer-experience-1` | Which role reviews the support effort estimate after the effect (graph says 'the team reviews'); the Support specialist is a Proposed reviewer. | ontologies/management/domain-models/domain-map.md (Open questions; role questions) |
| `pt-customer-experience-1` | The Work coordinator reads the support effort needed at stage 4 with no graph edge to Support demand planning. | ontologies/management/domain-models/domain-map.md (Open questions; role questions) |
| `pt-customer-experience-1` | How support hours relate to on-call cover in SRE. | ontologies/product-team/domain-models/domain-map.md (Open questions) |
| `pt-customer-experience-1` | What a support service design must contain and how often it is reviewed. | ontologies/product-team/domain-models/domain-map.md (Open questions) |
| `pt-customer-experience-1` | How long support demand forecasts, comparisons and designs are kept. | ontologies/business-support/domain-models/domain-map.md (Open questions; Records management & retention) |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: passed
- `generate_catalog_index --check`: passed
- `validate_tools`: passed
- `generate_tools --check`: passed
