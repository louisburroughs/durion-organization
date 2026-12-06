---
id: mgmt:domain-model/review/suspected-financial-fraud
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Investigating suspected financial fraud

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/suspected-financial-fraud` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-risk-compliance-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-risk-compliance-1` | Who agrees the fraud-prevention strategy: the Compliance officer alone, or the Management Team by consensus? | The specification's outcome for setting the strategy (who commits the corporation to it), and possibly a consensus stage in the fraud-prevention strategy cycle |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-risk-compliance-1` | mgmt:subdomain/accounting-financial-reporting | mgmt:subdomain/compliance | The findings of a fraud investigation, and the operation of the fraud controls, for revision of the strategy (suspected-financial-fraud stages 5 to 6; fraud-prevention-strategy-cycle stage 4) |
| `mgmt-risk-compliance-1` | mgmt:subdomain/compliance | mgmt:subdomain/payables | Application of the fraud-prevention strategy to expenses and company cards (graph edge only) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-risk-compliance-1` | Whether any law, regulator or auditing standard requires an anti-fraud programme or fraud risk assessment of a given form for a private company like Durion | US federal (and Delaware for the entity; the states involved are not listed); Canada federal and provincial | statute or regulator guidance; COSO fraud risk guidance from coso.org |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-risk-compliance-1` | What the fraud-prevention strategy contains, which areas it covers (including payroll) and how often it is reviewed | ontologies/management/domain-models/domain-map.md (Open questions) |
| `mgmt-risk-compliance-1` | Whether the strategy reaches Payables directly: the graph edge names Payables, while the policy places the controls for expenses and cards in Accounting & financial reporting | ontologies/management/domain-models/domain-map.md (Open questions) |
| `mgmt-risk-compliance-1` | Whether the fraud-prevention strategy is an obligation in the obligations register or a document of its own | ontologies/management/domain-models/domain-map.md (Open questions) |
| `mgmt-risk-compliance-1` | The plan for this journey lists mgmt:capability/supplier-claim-pursuit under this run, but this run's block lists only mgmt:capability/fraud-prevention-strategy; supplier-claim-pursuit was not written here | run plan (main session) |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
