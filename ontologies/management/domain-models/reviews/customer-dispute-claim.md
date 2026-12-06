---
id: mgmt:domain-model/review/customer-dispute-claim
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Resolving a customer dispute that has become a claim

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/customer-dispute-claim` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-go-to-market-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-go-to-market-1` | What makes a customer disagreement a dispute or claim to refer to Disputes & claims (the gap at stage 1 of both mgmt:journey/customer-dispute-claim and pt:journey/customer-dispute-referral)? | The specification's outcome: no scenario can state when a referral is made, and pt.undecided.dispute-recognition-criteria stops every flag from becoming a decision by rule. |
| `pt-go-to-market-1` | Is a context-map row to be added for Sales & customer contracts (Product Team) to Disputes & claims (Management Team), carrying the referral with the contract and facts and the outcome back, or does the referral go through Customer success & accounts? | The journey's stage 1 hand-over and possibly the capability's owner (the graph's mgmt journey stage 1 also names the Customer success partner); no cross-domain contract can be written until it exists. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-go-to-market-1` | pt:subdomain/sales-customer-contracts | mgmt:subdomain/disputes-claims | The referral of a customer dispute or claim with the register entry of the contract and the facts |
| `pt-go-to-market-1` | mgmt:subdomain/disputes-claims | pt:subdomain/sales-customer-contracts | The progress and outcome of a referred customer dispute, for the team's relationship with the customer (mgmt:journey/customer-dispute-claim outcome) |
| `pt-go-to-market-1` | pt:subdomain/sales-customer-contracts | open (Disputes & claims, Legal or Compliance) | The team's need for a legal hold on records it holds |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-go-to-market-1` | What a party must preserve, or whom it must notify, once a customer dispute is foreseeable (duty to preserve evidence; contract or insurance notice duties) | US federal and the states involved (not listed); then Canada (federal and provinces) | Court rules and regulator or bar guidance on preservation; statute |
| `pt-go-to-market-1` | Which personal data about a customer or contact person may be passed internally for a dispute | US (state privacy laws of the states involved, not listed); Canada (PIPEDA) | Regulator guidance (FTC, state attorneys general; Office of the Privacy Commissioner of Canada) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `pt-go-to-market-1` | pt:journey/customer-dispute-referral places the referral (stage 3) after the separation of card chargebacks (stage 2) and Business Support's contract advice at stage 1, while mgmt:journey/customer-dispute-claim puts the referral at stage 1 and contract advice at stage 2 after intake. Reported, not resolved; changes no stage of mgmt:journey/customer-dispute-claim. Park in ontologies/product-team/domain-models/domain-map.md. |
| `pt-go-to-market-1` | mgmt:catalog/contract/lawsuit-and-claim-intake names Sales & customer contracts as a source of referred claims (graph), while neither team's context map has a row for it; consistent with this contract's open question, not a contradiction of meaning. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-go-to-market-1` | A dispute over something not in the register (self-service standard terms, or a legal demand naming no contract): what the referral supplies. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | How a Product Team's own need for a legal hold reaches one of the three requesters. | ontologies/business-support/domain-models/domain-map.md |
| `pt-go-to-market-1` | Whether Business Support's advice on what the contract obliges is asked before a referral: the Product Team context map lands it in Customer success & accounts, not Sales & customer contracts. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | Which facts of a dispute are passed and what privacy safeguards apply to referrals naming a person. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | Realization of the tool design was left not_decided; the sourcing proposal is for the second pass. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
