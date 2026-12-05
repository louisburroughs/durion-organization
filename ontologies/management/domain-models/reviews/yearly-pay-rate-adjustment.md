---
id: mgmt:domain-model/review/yearly-pay-rate-adjustment
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Adjusting published pay for inflation

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/yearly-pay-rate-adjustment` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-financial-advisory-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-financial-advisory-1` | Stage 2 of mgmt:journey/yearly-pay-rate-adjustment uses Cost allocation on the cost of an adjustment not yet agreed, which is a planned cost and not in the books; the domain map ties Product economics to the books the Management Team keeps. Does the cost allocation method apply to planned costs, or should stage 2 use another capability (a forecast or budget advice)? | Stage 2 of the journey (which capability it uses) and the specification of bss:capability/cost-allocation (a scenario for the adjustment's costing). |
| `bss-financial-advisory-1` | Who agrees the cost allocation method: Financial Advisory, or the Management Team as part of its profit rules (gap in bss:journey/cost-allocation-method-upkeep, stage 4)? No method is agreed, so the capability cannot run in any journey. | The owner of the method (possibly a capability's owner) and whether precondition 1 of the cost allocation contract can hold; today every run ends in bss.undecided.cost-allocation-method-not-defined. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-financial-advisory-1` | mgmt:subdomain/talent-retention or mgmt:subdomain/talent-acquisition (open which) | bss:subdomain/product-economics-profit-participation | The proposed adjusted published pay rates, or the cost of the yearly inflation adjustment, to be costed (journey stage 2). |
| `bss-financial-advisory-1` | bss:subdomain/product-economics-profit-participation | mgmt:subdomain/capital-planning and the Management subdomain where the adjusted rates are agreed (open which) | The cost of the adjustment as it would fall on each product, for the costing against budgets and envelopes and the agreement in stage 3. |
| `bss-financial-advisory-1` | bss:subdomain/product-economics-profit-participation | Each team's budget subdomain (Product Team: Team budget & P&L; Technical, Business Support and Management: Team budget & profit-share allocation) | The effect of the adjusted rates on the team's budget and P&L; the journey gap says how it reaches them is not decided. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-financial-advisory-1` | Whether any accounting standard bears on how shared and direct costs are assigned to products for internal product results and profit participation, or only on external reporting. | US (US GAAP); Canada where a Canadian entity reports | Standard setter: www.fasb.org for the US; www.ifrs.org or the Canadian standard setter for Canada (the latter is not on the allow-list) |
| `bss-financial-advisory-1` | Which employer costs beyond base pay follow a rise in pay rates (employer payroll taxes and contributions), needed before the cost of a yearly adjustment can be stated. | US federal and the states where employees work (states not listed); Canada federal and provincial | Tax authority guidance: www.irs.gov for US federal; state and Canadian authorities are not on this agent's allow-list |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-financial-advisory-1` | Business Support domain map (Product economics & profit participation: numbers 'built from the books the Management Team keeps') against the Management graph's journey mgmt:journey/yearly-pay-rate-adjustment, stage 2, which uses bss:capability/cost-allocation to cost an adjustment that is not yet agreed and so not in the books. Not resolved; would change the journey's stage 2 (see for_steward). |
| `bss-financial-advisory-1` | The Management journey names a Business Support capability and role in stage 2, yet neither team's context map has a row between Product economics & profit participation and Talent retention, Talent acquisition or Capital planning. Reported under handovers_without_row; no link was invented. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-financial-advisory-1` | How the yearly adjustment reaches each team's budget and P&L (journey gap, stage 2; Pay and reward decisions entry, open question 4). Needs agreement from mgmt-finance-investor-relations, mgmt-human-resources and pt-finance. | ontologies/management/domain-models/domain-map.md |
| `bss-financial-advisory-1` | Which costs are shared and which direct, and which employment costs beyond base pay enter a team's books. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | Whether the costs handed to Cost allocation show one person's pay (payroll is recorded in each team's books); if so the input is personal data. Needs agreement from mgmt-finance-investor-relations, mgmt-human-resources and bss-data-management-security. | ontologies/management/domain-models/domain-map.md |
| `bss-financial-advisory-1` | Who may read allocated costs outside Financial Advisory (the Treasurer in this journey; a team for its own product); retention of allocations. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | Whether costs of a period that is not closed may be allocated (the same question as for the product-level P&L view). | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | errors.md: the existing codes bss.undecided.cost-allocation-method-not-defined and bss.not-ready.team-books-and-actuals-not-received are now also raised by bss:catalog/contract/cost-allocation; their 'raised by' column should name it. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | The Product P&L reporting entry and contract still say Cost allocation has no catalog entry; they were not edited in this run (another capability's files). | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | No policy or invariant was written for 'one consistent cost allocation method': the method has no content. Whether it should be an invariant is already with the steward (Product P&L reporting entry, open question 2). | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | The capability's other journeys (period close, payroll run, product P&L explanation, expense advice, method upkeep and others) were not examined; the secondary mode (AI-assisted) belongs to the method's revision and has no operation here. | ontologies/business-support/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
