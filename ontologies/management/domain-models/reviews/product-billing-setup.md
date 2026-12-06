---
id: mgmt:domain-model/review/product-billing-setup
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Setting up a product or plan in central billing

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/product-billing-setup` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-finance-investor-relations-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | What does sales tax oversight do at the set-up of a plan (stage 5 of this journey), when no sales tax has yet been handled for the plan and there are no figures to compare with the books? | The journey's stage 5 (whether the capability belongs there at all, or only in the filing cycle) and the specification's outcome: no scenario could be written for set-up. |
| `mgmt-finance-investor-relations-1` | What follows a flagged sales tax difference: where is it put right (the books, the billing service configuration, or with the provider) and who decides? | The specification's outcome (a scenario for the resolution of a difference) and possibly a stage in the filing cycle. |

## Hand-overs with no context-map row

None reported.

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Whether and where sales tax is due on Durion's subscription fees, and who is liable to collect, report and remit it when a billing provider handles it | US states where customers are located (not listed); no federal sales tax source is in the RAG either | State revenue department guidance; Streamlined Sales Tax Governing Board |
| `mgmt-finance-investor-relations-1` | What records of sales tax collected through a provider the seller must keep and reconcile | US states involved (not listed) | State revenue department guidance |
| `mgmt-finance-investor-relations-1` | Whether federal and provincial sales taxes apply to subscriptions sold to customers in Canada, and the registration and reporting duties | Canada (federal and the provinces involved) | Canada Revenue Agency and provincial revenue authority guidance |
| `mgmt-finance-investor-relations-1` | How sales tax collected and owed is shown in the books | US (accounting standards) | FASB |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | The rule of the check is not recorded: which figures are compared, for which period, how often and what counts as a difference. The graph calls the reconciliation 'a rule'. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | How the work on sales tax divides between sales tax oversight (Tax & statutory filings) and billing provider management (Revenue collection & billing operations); the same question is open in that capability's entry. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | What 'the corporation's tax position' holds for sales tax, and whether sales tax the provider handles appears in any return prepared in Tax & statutory filings. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether the provider's sales tax reports show individual customers; the personal-data flags are false on that assumption and Data Management & Security has not reviewed them. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The limits the AI works within and the period of the Financial controller's review ('periodic review' in the graph). | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The capability is 'basis: proposal' in the graph: no domain-map line names it. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The tool design's query takes 'The period asked about', a Proposed input that is not in the contract's Inputs table. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
