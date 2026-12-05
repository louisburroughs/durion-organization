---
id: bss:domain-model/review/pricing-advice
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Advising a team on pricing

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/pricing-advice` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-financial-advisory-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-financial-advisory-1` | Is the cost driver analysis built from the team books and actuals alone (the graph's edge), or from the product-level P&L view and its allocated costs (the journeys place it beside or after the view)? | Whether Cost driver analysis requires Product P&L reporting, and so the order inside stage 3 of bss:journey/pricing-advice; guarantee 1 of the contract. |
| `bss-financial-advisory-1` | Does the cost driver analysis reach the team itself (graph: destination Team budget & P&L), and over which message? | A guarantee and a scenario of the specification; a new context-map row in the Business Support and Product Team maps (needs agreement from pt-finance). |
| `bss-financial-advisory-1` | Is the analysis made for each closed period, on each request, or both, and may it rest on a period that is not closed? | The first scenario's outcome and whether Service request intake is required before it. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-financial-advisory-1` | bss:subdomain/product-economics-profit-participation | pt:subdomain/team-budget-pl | The cost driver analysis, for the team's own budget decisions (graph edge of bss:capability/cost-driver-analysis). The only row out to Product Teams from this subdomain is 'team P&L explained, profit participation', which the Product Team map ends in Profit participation allocation. |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-financial-advisory-1` | The graph gives bss:capability/cost-driver-analysis the destination pt:subdomain/team-budget-pl; neither the Business Support nor the Product Team context map has a row carrying a cost driver analysis to a team. Graph against context maps; not resolved. Would change a specification outcome (whether the team receives the analysis). |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-financial-advisory-1` | What a cost driver is and how one is measured is in no glossary, domain map or rule. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | Cost driver analysis is a proposed capability (basis: proposal); the domain map's subdomain text does not name cost drivers. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | Whether the team books and actuals, and so a cost driver, can show one person's pay; if so the inputs and outputs are personal data. | ontologies/management/domain-models/domain-map.md |
| `bss-financial-advisory-1` | Record and retention of the analysis. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | No cross-domain contract exists for the row 'team books & actuals'; the Management Team owns what is exposed. | ontologies/management/domain-models/domain-map.md |
| `bss-financial-advisory-1` | Whether the analysis is made for teams without a product. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | The realization is left not_decided; the sibling capabilities' proposals are for the Technical Team's Component sourcing agent. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
