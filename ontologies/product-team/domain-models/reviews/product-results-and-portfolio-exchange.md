---
id: pt:domain-model/review/product-results-and-portfolio-exchange
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Reporting product results and receiving portfolio decisions

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/product-results-and-portfolio-exchange` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-finance-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-finance-1` | Does a Product Team read its own team books, or only the product P&L Business Support reports and explains? The graph says the P&L is read 'from the books the Management Team keeps' and pt:journey/product-p-l-review stage 1 uses Team and consolidated bookkeeping, but no context-map row carries the books to a Product Team. | A journey's stages (stage 1 of pt:journey/product-p-l-review) and the inputs of pt:catalog/contract/product-p-l-review. |
| `pt-finance-1` | How does the reading of the product P&L reach Product results reporting at stage 2 of pt:journey/product-results-and-portfolio-exchange, given no row between Team budget & P&L and Product roadmap & improvement? | A journey's stages: the hand-over between stages 1 and 2 (and the same gap in pt:catalog/contract/product-results-reporting, open question 3). |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-finance-1` | pt:subdomain/team-budget-pl | pt:subdomain/product-roadmap-improvement | The reading of the product P&L, for the assembly of product results (pt:journey/product-results-and-portfolio-exchange, stage 1 to stage 2). |
| `pt-finance-1` | mgmt:subdomain/accounting-financial-reporting | pt:subdomain/team-budget-pl | The team books the P&L is drawn from (graph relation of pt:capability/product-p-l-review; pt:journey/product-p-l-review stage 1 uses Team and consolidated bookkeeping). |
| `pt-finance-1` | bss:subdomain/product-economics-profit-participation | pt:subdomain/team-budget-pl | Team P&L explained: the row ends in Profit participation allocation, the graph ends it in Team budget & P&L; used here through the Finance domain's shared kernel. |
| `pt-finance-1` | pt:subdomain/pricing-subscriptions | pt:subdomain/team-budget-pl | The Pricing steward's interpretation of subscription revenue lines in the P&L (the row between them carries only 'revenue expectations'). |
| `pt-finance-1` | pt:subdomain/team-budget-pl | pt:subdomain/consensus-decisions-escalation | The reading of the product P&L for the team's agreement of follow-up actions (pt:journey/product-p-l-review stage 3 to 4). |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `pt-finance-1` | The Product Team graph relates pt:capability/product-p-l-review (and Business Support's explanation) to Team budget & P&L, while the Product Team context map (ontologies/product-team/domain-models/context-map.md, Business Support Team table) ends the row 'team P&L explained, profit participation' in Profit participation allocation; already recorded in bss:catalog/capability/product-p-l-reporting open question 8 and bss:catalog/contract/product-results-explanation open question 2. Both subdomains are in the Finance domain (shared kernel), so it changes no journey stage, owner or specification outcome; park in ontologies/product-team/domain-models/domain-map.md open questions. Needs agreement from bss-financial-advisory. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-finance-1` | What a reading of the product P&L must contain and for which period (no report definitions, reporting standards or budget period recorded). | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | What follows a reading found wrong at review, when the team may already have used it. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | Whether the product P&L can show one person's pay (payroll costs are in each team's books). Needs agreement from mgmt-finance-investor-relations and bss-data-management-security. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | The order of Product P&L review and Commercial results reporting differs between pt:journey/product-results-and-portfolio-exchange (review first) and pt:journey/commercial-results-reporting (report first); both are mere order. | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
