---
id: bss:domain-model/review/profit-rule-or-limit-change-impact
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Advising teams on a change in profit rules or limits

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/profit-rule-or-limit-change-impact` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-financial-advisory-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-financial-advisory-1` | Where does the explanation of a team's numbers arrive in a Product Team: Profit participation allocation (the context-map row), Team budget & P&L (the graph), or also Pricing & subscriptions (this journey's Pricing steward)? | The outputs and scenario 2 of the specification; the event's counterpart; context-map rows in both teams' maps. |
| `bss-financial-advisory-1` | When a team disputes its numbers, who steps in and where does the dispute go? | A scenario of the specification and possibly the capability's mode (a person before the team relies on the explanation). |
| `bss-financial-advisory-1` | Should an explanation of figures that feed people's pay be reviewed by a person before the team receives it, rather than after? | The capability's mode (ai-autonomous to ai-led-human-approved), guarantee 6 and the tool design's approval. |
| `bss-financial-advisory-1` | Is the effect of a changed rule or limit explained to every affected team (Technical, Business Support, Management) or to Product Teams only? | Stage 3 of the journey (its roles), added scenarios and context-map rows. |
| `bss-financial-advisory-1` | What does stage 2 (Profit participation calculation, Pricing advice, Budget planning advice) hand to the explanation, and is an effect modelled before the changed rule is applied to a real period? | Precondition 3 and whether the edges from Pricing advice and Budget planning advice are requires. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-financial-advisory-1` | bss:subdomain/product-economics-profit-participation | pt:subdomain/team-budget-pl | The explanation of a team's numbers (graph: 'destination of the explanation'). The row 'team P&L explained, profit participation' ends in Profit participation allocation in the Product Team context map. |
| `bss-financial-advisory-1` | bss:subdomain/product-economics-profit-participation | pt:subdomain/pricing-subscriptions | The explanation of what a changed team pricing limit does to the team's numbers, to the Pricing steward (journey stage 3). No row. |
| `bss-financial-advisory-1` | bss:subdomain/product-economics-profit-participation | open | The explanation of a rule change's effect to the Technical, Business Support and Management Teams ('each affected team'). The Technical Team row carries 'profit participation' only; the other two have no row. |
| `bss-financial-advisory-1` | bss:subdomain/service-catalog-service-levels | bss:subdomain/product-economics-profit-participation | The changed delegated limit as published, needed to explain its effect. No row between the two subdomains. |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-financial-advisory-1` | Destination of the explanation: the Business Support graph relates bss:capability/product-results-explanation to pt:subdomain/team-budget-pl; the Product Team context map ends the row 'team P&L explained, profit participation' in Profit participation allocation (and the existing cross-domain contract follows the row). Not resolved; would change a specification outcome and the event's counterpart. |
| `bss-financial-advisory-1` | The journey explains to 'each affected team' and the profit rules apply to every team, but the context maps carry an explanation to Product Teams only (Technical Team: 'profit participation' with nothing explained; Business Support's and Management's own shares: no row). Would change the journey's stage 3. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-financial-advisory-1` | The cross-domain contract for the row 'team P&L explained, profit participation' still has its 'Team P&L explained' row Open; it can be filled from this capability's contract (not edited in this run). | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | Whether an explanation is given unasked on every change or only on request. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | Whether an explanation can name a member of a small team (personal data). | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | Record and retention of explanations. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | What 'its numbers' are for a change to the outside-buying or signature limit; the journey's summary names the pricing and outside-buying limits. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | The profit participation rules are in no knowledge catalog and the limits have no values, so no effect of a change can be stated yet. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
