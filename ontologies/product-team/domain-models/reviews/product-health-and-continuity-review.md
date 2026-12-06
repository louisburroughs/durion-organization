---
id: pt:domain-model/review/product-health-and-continuity-review
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Reviewing product health and continuity

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/product-health-and-continuity-review` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-customer-experience-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-customer-experience-1` | Does account health reach the product health review at all (a context-map row from Customer success & accounts to Product succession & continuity), or is stage 1's collection of it to be dropped? | The capabilities of Reviewing product health and continuity, stage 1, and whether account health is an input of Product health assessment. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-customer-experience-1` | pt:subdomain/business-analytics | pt:subdomain/customer-success-accounts | Usage insights and customer findings for each account (graph: 'source of the team's usage and customer analysis') |
| `pt-customer-experience-1` | pt:subdomain/customer-success-accounts | pt:subdomain/product-succession-continuity | Account health as a signal for the product health and continuity review (journey stage 1) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-customer-experience-1` | Whether and how customer and usage data, including customer contacts' personal data, may be used to score customer accounts and flag them at risk | US federal and the states where customers are (not listed); then Canada, federal and provincial | privacy statutes and regulator guidance on profiling and automated assessment; Business Support's published privacy requirements |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-customer-experience-1` | What makes an account at risk, which signals are scored and how often health is read. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether customer success acts on an account stopped for non-payment, and where it reads the stopped-service status. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether monitoring starts at the hand-over from sales or at the end of onboarding, and whether it ends with off-boarding. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | No context-map row carries Business analytics' usage and customer analysis to Customer success & accounts. | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
