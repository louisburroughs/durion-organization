---
id: mgmt:domain-model/review/cash-and-payment-run-cycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Managing cash and releasing payment runs

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/cash-and-payment-run-cycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-finance-investor-relations-1`, `mgmt-risk-compliance-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | In 'Managing cash and releasing payment runs', stage 2 uses supplier payment to assemble the payments due, while the payment itself happens after the run is released (stage 4) and no later stage names it. Does supplier payment both supply the payments due and pay, or does supplier invoice processing supply the payments due? | The journey's stages (supplier payment would move to or repeat after stage 4, and supplier invoice processing would join stage 2) and the first guarantee and scenario of supplier payment. |
| `mgmt-finance-investor-relations-1` | What happens to a collected payment that cannot be attributed to a team? | A specification outcome of central revenue collection (no scenario is written; the contract stops on an undecided code). |
| `mgmt-risk-compliance-1` | In mgmt:journey/cash-and-payment-run-cycle stage 6, does a forecast shortfall start a risk report to Governance outside the reporting period, or is it only reflected in the next report? | The journey's stage 6 (whether risk appetite reporting belongs there) and the edge from cash flow and treasury management (precedes or triggers). |
| `mgmt-risk-compliance-1` | Where is the risk appetite set, and what follows when the reported position is above it (who accepts the residual risk)? | The specification's outcome: no scenario covers a position above appetite, and precondition 1 cannot hold until a setting capability exists in Governance. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/revenue-collection-billing-operations | Product Team, Team budget & P&L | The revenue collected for a team's product, for the team to see; only 'status of service stopped or resumed' goes out to the team from this subdomain. |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/payables | mgmt:subdomain/procurement | That a supplier of the corporation has been paid (what became of the invoice); the row Procurement to Payables runs one way. |
| `mgmt-finance-investor-relations-1` | bss subdomains that engage outside services (outside counsel, IP registration) | mgmt:subdomain/payables | A purchase for payment from the Business Support Team: Business Support journeys use supplier payment, and the only row into Payables for the corporation's purchases comes from Procurement. |
| `mgmt-risk-compliance-1` | mgmt:subdomain/governance | mgmt:subdomain/enterprise-risk | The risk appetite Governance sets: the context-map row runs from Enterprise risk to Governance only |
| `mgmt-risk-compliance-1` | mgmt:subdomain/capital-planning | mgmt:subdomain/enterprise-risk | An escalation of a forecast shortfall outside the reporting period (journey stage 6): the row 'Financial exposure' carries the exposure, not an escalation |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Revenue recognition for subscription fees and prepayments (when collected revenue counts as earned) | US (US GAAP); Canada where it differs | accounting standard (FASB ASC 606; the Canadian framework that would apply) |
| `mgmt-finance-investor-relations-1` | Security requirements for handling card payment data, and what stays with the billing service provider | industry standard, applies in the US and Canada | PCI Security Standards Council |
| `mgmt-finance-investor-relations-1` | Whether sales tax collected by the billing provider is held apart from revenue, and who remits it | US states (not listed); Canada GST/HST and provincial sales tax | state revenue departments, Streamlined Sales Tax Governing Board; Canada Revenue Agency |
| `mgmt-finance-investor-relations-1` | Information returns and withholding for payments to suppliers who are individuals or are outside the US | US federal (IRS); Canada (CRA) | regulator guidance |
| `mgmt-finance-investor-relations-1` | Unclaimed or unattributable customer payments and prepayment balances (escheat) | US states (Delaware for the entity; customers' states not listed) | state unclaimed-property law |
| `mgmt-risk-compliance-1` | What a board's oversight of risk requires of a Delaware corporation's risk reporting (no rule is stated in the files) | US, Delaware | Delaware statute and case law via www.law.cornell.edu; COSO ERM framework (www.coso.org) as a method, not a rule |
| `mgmt-risk-compliance-1` | A recognised way to state a risk appetite and report against it | none (framework) | www.coso.org (ERM); www.iso.org (ISO 31000) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-finance-investor-relations-1` | The procurement-to-payables cross-domain contract names supplier invoice processing as the capability that receives the purchase for payment; the journey 'Managing cash and releasing payment runs' and the graph description give supplier payment the paying of 'matched invoices'. Not a contradiction of rules, but the two Payables capabilities' boundary is not drawn. Answer would change supplier payment's inputs; parked unless the steward takes the first question above. |
| `mgmt-finance-investor-relations-1` | Business Support journeys (outside counsel engagement, IP registration) use mgmt supplier payment, described as paying 'the corporation's own purchases', while the Business Support domain map separates advising from buying; whether Business Support's outside services are purchases of the corporation through Procurement is not recorded in either map. Would change a capability's inputs, not its owner; park in the Business Support domain map. |
| `mgmt-risk-compliance-1` | mgmt:catalog/contract/board-reporting takes 'The risk appetite reporting' as an input from Enterprise risk and says the row's contract is Enterprise risk's to write; it is now written (enterprise-risk-to-governance-risk-appetite-reporting). No contradiction; board reporting's Links can cite it. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | No policy entry was written for 'all revenue is collected centrally' or 'payments are made within the cash plan'; both are cited from the domain and context maps. Whether each should become a catalog policy is for a consolidation. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | What revenue by team and cash receipts contain, when they count (collected or settled) and how often they are supplied. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The interface between the billing service and the finance system has no capability (journey map gap, Billing subscriptions and collecting revenue, stage 5). | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | How central revenue collection and billing operations (no contract yet) divide the charge and the collection. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Payment run planning and supplier payment depend on each other both ways (payments due before the run, paying after its approval); one requires edge is reported, in the journey's order. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Which accounts a corporate purchase is charged to, including outside services bought for another team's matter. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Who releases a payment under the bank mandate (already an open question of payment run planning); the tool design has no release operation. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Both deterministic tool designs keep a person in the session (ai_agent with_person), as team purchase payment does; whether a rule may run unattended is the Technical Team's method question. | ontologies/technical/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | What the aggregate risk position contains and how it is measured; the enterprise risk taxonomy is not defined. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | The reporting period; whether the position may be reported with a domain's report missing; what the approval tests. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Whether the board receives the report only through Governance's board reporting. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | The financial exposure contract's open question 4 (which Enterprise risk capability receives the exposure): proposed that the enterprise risk register receives it and risk appetite reporting reads it from there. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
