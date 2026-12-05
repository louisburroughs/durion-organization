---
id: bss:domain-model/review/new-product-economics
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Setting up the economics of a new product

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/new-product-economics` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-financial-advisory-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-financial-advisory-1` | How do the profit participation rules treat a product still running on a funding envelope, before any profit: no figure, a figure of nothing, or a rule of its own? (The journey's own gap on stage 5.) | What stage 5 of bss:journey/new-product-economics produces, the first scenario of profit-participation-calculation for a new product, and whether the stage belongs in this journey or only once the product is profitable. |
| `bss-financial-advisory-1` | Does the Management Team (Accounting & financial reporting) confirm the calculated figures before they are issued to a team? | Adds a Management Team stage between calculation and issue, splits the approve operation into two, and fixes the order in guarantee 2 of the profit-participation-calculation contract. |
| `bss-financial-advisory-1` | Does a team pricing limit apply to a proposed product (which has no product and possibly no team of its own), and what is pricing advice grounded in when there are no product results? | The first scenario of pricing-advice for stage 1 of the journey; today both points stop with an undecided error, so stage 1 cannot deliver pricing advice for a proposal. |
| `bss-financial-advisory-1` | Is pricing advice required before a proposal goes to the investment decision, or optional? | The edge from pricing-advice to mgmt:capability/investment-case-management (precedes or requires) and a not-ready outcome in the investment case. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-financial-advisory-1` | bss:subdomain/pricing-budgeting-expense-advisory | pt:subdomain/pricing-subscriptions | Pricing advice to where prices are decided; the graph relates the capability to that subdomain, the only context-map row ends in Team budget & P&L |
| `bss-financial-advisory-1` | bss:subdomain/pricing-budgeting-expense-advisory | pt:subdomain/new-product-ontology-proposals | Pricing advice (and the request for it) for a proposed product, to and from the Venture proposer at stage 1 of bss:journey/new-product-economics; subdomain taken from the venture-authorization policy's graph nodes |
| `bss-financial-advisory-1` | bss:subdomain/service-catalog-service-levels | bss:subdomain/pricing-budgeting-expense-advisory | The published team pricing limit the advice must stay within (graph: 'publication of the pricing limits') |
| `bss-financial-advisory-1` | bss:subdomain/product-economics-profit-participation | bss:subdomain/team-budget-profit-share-allocation | The Business Support Team's own profit participation (graph: 'destination of the amount allocated there') |
| `bss-financial-advisory-1` | bss:subdomain/product-economics-profit-participation | Management Team, Team budget & profit-share allocation | The Management Team's own profit participation; bss:journey/profit-participation-calculation says every team receives its figure, and neither the graph nor a context-map row carries it |
| `bss-financial-advisory-1` | bss:subdomain/pricing-budgeting-expense-advisory | bss:subdomain/product-economics-profit-participation | The effect of service credits and refunds on the participation amount (graph role edge of the Service credit financial advisor); the only row between the two runs the other way ('product results') |
| `bss-financial-advisory-1` | Management Team, capital planning or Accounting & financial reporting | bss:subdomain/product-economics-profit-participation | The funding envelope of a new product, if the profit rules turn on it; the existing row carries 'team books & actuals' and does not name envelopes (already reported in the review notes of new-venture-to-running-team) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-financial-advisory-1` | Legal constraints on how a product's prices may be set or advised on (competition law, consumer protection, price advertising). | US federal and the states involved (not listed); Canada federal and provincial | Regulator guidance (for example the US Federal Trade Commission; Canada's Competition Bureau); neither host is on the allow-list, so both are candidates for it |
| `bss-financial-advisory-1` | How long the record of a profit participation calculation that feeds pay must be kept. | US federal and the states involved; Canada | Regulator rule or guidance on payroll and accounting record retention (www.irs.gov; US Department of Labor, already used in the Management RAG notes) |
| `bss-financial-advisory-1` | Accounting and tax treatment of profit participation paid to teams (when it is recognised and how it is reported). | US federal (US GAAP; federal tax); Canada | www.fasb.org and www.irs.gov; for Canada a candidate source not yet on the allow-list |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-financial-advisory-1` | No contradiction between teams' files was met. Two wording differences, already reported by the Management cross-domain contract for the rules: the Business Support context map says 'profit rules ⇄ allocations' and the Management context map 'Profit participation rules out; calculated allocations back'. Changes no stage, owner or outcome; park in ontologies/management/domain-models/domain-map.md. |
| `bss-financial-advisory-1` | bss:journey/profit-participation-calculation says every team, the Management Team included, receives a figure; the graph relates the capability to the Product, Technical and Business Support destinations only, and the Business Support context map has rows only for Product Teams and the Technical Team. Not a contradiction of rules, a gap between the journey and the maps; would change which teams the capability issues to. Needs agreement from mgmt-team-management, bss-team-management and tech-team-management. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-financial-advisory-1` | The team pricing limit has no value; what happens when a preferred price falls outside it has no route (gap on stage 5 of bss:journey/pricing-advice). | ontologies/management/domain-models/domain-map.md |
| `bss-financial-advisory-1` | Where pricing advice arrives in a Product Team: the context-map row ends in Team budget & P&L, prices are set in Pricing & subscriptions, and a Venture proposer's work sits in New product & ontology proposals. | ontologies/product-team/domain-models/domain-map.md |
| `bss-financial-advisory-1` | Whether the business model outline is what is handed over as the pricing question at stage 1. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | What a pricing option and its effect contain; whether pricing advice and a profit participation result are recorded and for how long; service levels for both. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | Which teams other than Product Teams may ask for pricing advice (two Management journeys use it). | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | The profit participation rules, and the definitions they turn on, are in no catalog; when and how often the calculation is made, when a new product enters it, and whether it may rest on a period that is not closed. | ontologies/management/domain-models/domain-map.md |
| `bss-financial-advisory-1` | The profit participation statement is listed in the context map's next steps as a message to define and has no content. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | Whether a calculated allocation can ever name a member; if so the outputs of profit-participation-calculation are personal data and three permissions need the personal-data flag. | ontologies/management/domain-models/domain-map.md |
| `bss-financial-advisory-1` | Teams without a product: what the calculation starts from for the Technical, Business Support and Management Teams, and the missing rows to Business Support's and the Management Team's own profit-share allocation. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | How service credits and refunds enter the participation amount. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | The cross-domain contract pricing-budgeting-expense-advisory-to-team-budget-pl-advice still marks its Pricing advice rows Open; it can now be filled from the pricing-advice contract. Not edited in this run. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | The new cross-domain contract fills only the profit participation half of the row 'team P&L explained, profit participation'; the other half waits for Product results explanation. The Technical Team's row 'profit participation' has no contract. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | The second event of profit-participation-calculation.yaml (calculated-allocation-returned) refers to the Management Team's cross-domain contract, which the Management Team owns; the validators were not run in this run (no shell), so whether the tools check accepts an emitting event on another team's contract is unverified. The Management contract itself asks who governs the returning half (its open question 2). | ontologies/management/domain-models/domain-map.md |
| `bss-financial-advisory-1` | The two capabilities' modes (and secondary modes) and all role names are candidates. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
