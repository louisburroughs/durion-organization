---
id: mgmt:domain-model/review/tax-and-statutory-filing-cycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Filing tax returns and statutory financial filings

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/tax-and-statutory-filing-cycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-finance-investor-relations-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Is an outside tax adviser used for tax planning, and is it the same outside tax firm that prepares returns? The graph says provider third-party; the filing cycle's stage 4 says the use of an outside preparer is not decided. | the capability's provider (and so the tool design's provider hand-over) and the outcome of the specification scenario on who decides the plan |
| `mgmt-finance-investor-relations-1` | Is registration with a tax authority a capability, and where does it sit (Tax planning, Statutory financial filing, or a new one)? The new-jurisdiction journey's stage 3 has no capability naming it. | the stages of mgmt:journey/tax-obligation-in-new-jurisdiction and a capability's owner |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/payroll-benefits | mgmt:subdomain/tax-statutory-filings | Where employees work and are paid (places only), for tax planning; the graph has the link (relates_to), no context-map row carries it. |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/tax-statutory-filings | mgmt:subdomain/compliance | A jurisdiction where people, customers or revenue are located and nothing is published in the obligations register, put to Compliance to be identified. |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/tax-statutory-filings | external party: outside tax adviser | Requests for tax planning advice and the advice handed back; context map section 3 lists only Tax authorities for this subdomain, and every external party needs an anti-corruption layer. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Which federal taxes and returns a Delaware corporation owes and files (corporate income tax and related returns). | US federal | IRS guidance (www.irs.gov) |
| `mgmt-finance-investor-relations-1` | Which Delaware entity-level taxes and reports apply (for example franchise tax and annual report). | US, Delaware | Delaware Division of Corporations or Division of Revenue (not on the allow-list; candidate) |
| `mgmt-finance-investor-relations-1` | What creates a state tax obligation or registration (income or franchise tax nexus, employer registration, sales tax) when employees work remotely in a state or customers are in a state. | US, each state involved (states not listed) | State revenue departments; Streamlined Sales Tax Governing Board (www.streamlinedsalestax.org) for sales tax |
| `mgmt-finance-investor-relations-1` | What creates a Canadian tax obligation or registration for a US corporation with Canadian customers or revenue (corporate income tax, GST/HST registration). | Canada, federal (provinces as needed) | Canada Revenue Agency (www.canada.ca) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | What a tax plan holds and how often it is made; 'tax position' is undefined. | ontologies/management/domain-models/domain-map.md (Finance & Investor Relations open questions) |
| `mgmt-finance-investor-relations-1` | What expected tax payments are passed to Capital planning and when; which capital-planning capability receives them (likely cash-flow-and-treasury-management). | ontologies/management/domain-models/domain-map.md (Finance & Investor Relations open questions) |
| `mgmt-finance-investor-relations-1` | Whether a tax plan goes beyond the Financial controller (CEO or board) when it changes the cash plan or tax exposure. | ontologies/management/domain-models/domain-map.md (Finance & Investor Relations open questions) |
| `mgmt-finance-investor-relations-1` | Whether the outside adviser needs facts about individual employees, and which safeguards apply; flags not reviewed by Data Management & Security. | ontologies/management/domain-models/domain-map.md (Finance & Investor Relations open questions) |
| `mgmt-finance-investor-relations-1` | The US states and Canadian provinces where people and customers are located are not listed. | ontologies/management/domain-models/domain-map.md (open questions; CLAUDE.md known gaps) |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: passed
- `generate_catalog_index --check`: passed
- `validate_tools`: passed
- `generate_tools --check`: passed
