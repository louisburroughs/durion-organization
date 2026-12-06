---
id: pt:domain-model/review/marketing-campaign
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Running a marketing campaign

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/marketing-campaign` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-finance-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-finance-1` | How is a campaign funded when there is no profit share yet (journey gap, stage 1 of pt:journey/marketing-campaign; Product Team domain map open question 4)? May the operating budget fund it? | The stages of pt:journey/marketing-campaign (stage 1 is not always Marketing fund allocation) and the outcome of Campaign management's and this capability's specifications |
| `pt-finance-1` | Is committing the marketing fund to named work a consensus decision of its own, or settled when the team agrees the split of the profit share? | The outcome of scenarios 1 and 3 of pt:catalog/specification/marketing-fund-allocation (and the matching R&D fund allocation scenarios) |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-finance-1` | pt:subdomain/marketing (Product marketer) | pt:subdomain/profit-participation-allocation | Proposals for the use of the marketing fund and the named marketing work (graph contribution edge; no context-map row carries them into Profit participation allocation) |
| `pt-finance-1` | pt:subdomain/profit-participation-allocation | pt:subdomain/consensus-decisions-escalation | The proposed marketing fund commitment for the team's consensus, and the agreed commitment back (same gap as R&D fund allocation) |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-finance-1` | Whether unspent marketing funds carry over to a later period | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | Whether a marketing commitment may exceed the agreed marketing portion or be combined with operating budget | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | What 'named marketing work' is (campaign, goal, channel) and whether marketing goals must be agreed before the fund is committed (Marketing goal setting open question 5) | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | Changing or withdrawing a marketing fund commitment once made (pt.undecided.decision-revisiting) | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | Context map section 2 has no Finance -> Go-to-Market funding row; only 'Finance -> Product Evolution / Funding / ... (and marketing)', although section 1 has 'Profit participation allocation / Marketing / marketing fund' | ontologies/product-team/domain-models/context-map.md |
| `pt-finance-1` | Who holds the Profit participation steward and Product marketer roles | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
