---
id: mgmt:domain-model/review/customer-data-loss-risk-report
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Receiving a report of customer data loss without a security breach

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/customer-data-loss-risk-report` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-product-development-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-product-development-1` | What does the report of actions taken after a customer data loss contain, and is it sent once after the data is recovered or as soon as the loss is known (and again at the end)? | The order of stages 1 and 2 of mgmt:journey/customer-data-loss-risk-report, and the outcome of the scenario 'The actions taken are reported to Enterprise risk in the team's own terms' |
| `pt-product-development-1` | When a security cause is found while customer data loss is being handled, does this capability stop (the case becoming a security incident handled jointly with Security operations), and does a report still go to Enterprise risk? | The stages of mgmt:journey/customer-data-loss-risk-report and pt:journey/customer-data-loss (whether they end or pass to a security incident journey) |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-product-development-1` | pt:subdomain/sre | pt:subdomain/customer-support | The affected customers to inform, and updates for them, during a loss of customer data (graph edge 'keeping affected customers informed') |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-product-development-1` | Whether customers must be notified of a loss or corruption of their data without a security breach, and on what terms (contractual and statutory) | US: the states where affected customers and data subjects are located (not listed); federal sector rules if any apply. Canada: federal private-sector privacy law and provinces if Canadian customers are served | State and federal statutes and regulator guidance on data loss and notification; Office of the Privacy Commissioner of Canada guidance |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `pt-product-development-1` | bss:catalog/contract/data-loss-recovery-support (open question 2) leaves open whether Data governance & stewardship also sends the account of actions to Enterprise risk; the context maps and the decisions make the report the Product Team's from SRE. Reported, not resolved; no stage, owner or outcome changes if the report stays the team's. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-product-development-1` | No context-map row carries affected customers or updates from SRE to Customer support | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | Whether notice to affected customers is owed for a loss without a breach; depends on contracts and on the US states (and Canadian provinces) involved | ontologies/management/domain-models/domain-map.md |
| `pt-product-development-1` | What the record of what was affected and the report may hold about customers and people; personal-data flags not reviewed by Data Management & Security | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | The two rows for Business Support's help into SRE have no cross-domain contract (Business Support owns what they expose) | ontologies/business-support/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
