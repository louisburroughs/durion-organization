---
id: pt:domain-model/review/at-risk-account-recovery
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Recovering an at-risk account

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/at-risk-account-recovery` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-customer-experience-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-customer-experience-1` | Where are recovery actions for an at-risk account agreed: in Customer account reviews (as follow-up actions are in the review cycle), or in a new recovery-plan capability in Customer success & accounts? | The stages of pt:journey/at-risk-account-recovery (stage 3 gap) and which capability owns the recovery plan |
| `pt-customer-experience-1` | What follows when a customer declines a review or a diagnosis of an at-risk account: is the risk accepted and recorded (the journey's alternative outcome), and by whom? | The outcome of the specification for pt:capability/customer-account-reviews and the end of pt:journey/at-risk-account-recovery |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-customer-experience-1` | pt:subdomain/business-analytics | pt:subdomain/customer-success-accounts | Usage insights and customer findings used to prepare an account review or detect an at-risk account |
| `pt-customer-experience-1` | pt:subdomain/sales-customer-contracts | pt:subdomain/customer-success-accounts | What a customer's contract obliges, from the customer contract register, for an account review |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-customer-experience-1` | What law governs using a business customer's contacts' personal data and usage data to prepare an account review, and recording what they say | US federal and the US states involved (not listed); Canada federal and provincial | Regulator guidance (FTC; Office of the Privacy Commissioner of Canada) or Business Support's published privacy requirements |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-customer-experience-1` | How often a regular account review falls due, and who may request one | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether the Support specialist and the Business analyst need graph edges to pt:capability/customer-account-reviews (both act on it in journeys) | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether the diagnosed cause travels to Customer feedback & discovery on the row 'renewal & expansion signals' or a link of its own inside the domain | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Run block lists only pt:capability/customer-account-reviews; the plan lists pt:capability/customer-training-delivery under this same run, but it was not in the block, so it was not written here and still lacks entry, specification, contract and tool design | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
