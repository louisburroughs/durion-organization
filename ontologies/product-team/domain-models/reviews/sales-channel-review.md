---
id: pt:domain-model/review/sales-channel-review
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Choosing and reviewing sales channels

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/sales-channel-review` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-go-to-market-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-go-to-market-1` | What does a channel proposal rest on for a new product, when the journey is triggered by 'A new product' and no channel findings can exist? Is stage 1 skipped, or does it produce something else (baselines, market evidence)? | The journey's stages (whether stage 1 applies to a new product) and the outcome of the scenario 'Sales channels are proposed for the team to agree' |
| `pt-go-to-market-1` | When the team drops a sales channel, what happens to existing customers who bought through it, and does that add a stage (Customer success & accounts, the customer contract register)? | The journey's stages and a specification's outcome (publishing agreed channels) |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-go-to-market-1` | pt:subdomain/sales-customer-contracts | pt:subdomain/consensus-decisions-escalation | The channel proposal, for the team's consensus decision (journey stage 3); the consensus contract takes a matter from any domain, but no context-map row carries a Go-to-Market matter to the Management domain |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-go-to-market-1` | Whether any rule binds the choice of a sales channel, for example selling by online self-service sign-up (disclosures, consent, automatic renewal) as against direct sales. | US federal and the states involved (not listed); Canada federal and provincial | Regulator guidance (FTC; state attorneys general; Competition Bureau Canada) and statute text |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-go-to-market-1` | What counts as a sales channel beyond direct sales and self-service sign-up, and how a channel is described. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | How often sales channels are reviewed (the journey says periodically and in the planning cycle). | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | Whether the agreed channels go to Pricing & subscriptions (self-service sign-up runs on its plans and the billing service) and are entered in the team decision record. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | Whether Marketing's view of the channels is a condition of a proposal; the graph only makes the Product marketer a contributor. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | Which role publishes the agreed channels (the tool design gives it to the Account executive, the accountable candidate role); roles are not agreed. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
