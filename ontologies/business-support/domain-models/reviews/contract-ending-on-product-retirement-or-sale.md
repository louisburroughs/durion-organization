---
id: bss:domain-model/review/contract-ending-on-product-retirement-or-sale
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Ending and transfer of contracts on product retirement, sale or spin-off

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/contract-ending-on-product-retirement-or-sale` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-legal-1`, `pt-product-evolution-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-legal-1` | In the journey 'Ending and transfer of contracts on product retirement, sale or spin-off', stage 3 uses both Contract obligation advice and Contract ending and transfer support for 'Analysis of notice, termination and assignment terms'. Which one does the analysis, or does the advice feed the preparation? | The journey's stage 3 (one capability or two, and their order) and the outcome of the specification's fourth scenario; possibly a requires edge between the two capabilities. |
| `bss-legal-1` | When a question about what a contract obliges turns into a dispute, does the advice continue in Contract support (Legal advises and supports the case) or does the matter pass whole to Disputes & claims? | A specification outcome (no scenario is written) and the stages of bss:journey/contract-obligation-question and the two Management claim journeys that use this capability. |
| `pt-product-evolution-1` | Does Product retirement execution do the steps of a retirement (notice, data return or deletion, ending contracts and subscriptions, switch-off), or does it plan them, have them done in Customer success & accounts, DevOps and Pricing & subscriptions as the off-boarding decision says, and record them? | The specification's outcome (who gives notice and deletes data), the operations in the tool design, and the stages of pt:journey/product-retirement, which already uses separate capabilities for off-boarding, environment closure and switch-off. |
| `pt-product-evolution-1` | What shows that a retirement is complete, and who confirms it: the Retirement coordinator alone, the team by consensus, or the Portfolio steward? | Precondition 4 and a scenario for completion; stage 6 of mgmt:journey/product-succession-or-retirement. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-legal-1` | pt:subdomain/sales-customer-contracts | bss:subdomain/contract-support | The signed customer contract and its history, and the list of affected customer contracts, for advice on what they oblige |
| `bss-legal-1` | pt:subdomain/purchasing-outside-services | bss:subdomain/contract-support | The signed vendor contract, the question on what it requires, and the list of affected vendor contracts |
| `bss-legal-1` | pt:subdomain/customer-success-accounts | bss:subdomain/contract-support | The team's question when a service credit or refund is considered (the row is one-way, out to the team) |
| `bss-legal-1` | bss:subdomain/contract-support | pt:subdomain/product-succession-continuity | Advice on the notice, termination and assignment terms of the contracts a product's retirement, sale or spin-off affects |
| `bss-legal-1` | bss:subdomain/contract-support | pt:subdomain/purchasing-outside-services | Advice on what a signed vendor contract obliges |
| `bss-legal-1` | bss:subdomain/vendor-management-advice | bss:subdomain/contract-support | Vendor contract questions routed to Contract support (the graph's contributing role; the only row for vendor contracts is with Sourcing & purchasing advice) |
| `bss-legal-1` | bss:subdomain/contract-support | mgmt:subdomain/disputes-claims | Advice on what a contract obliges in a customer, supplier or third-party claim (the row for case support names Regulatory & compliance advisory) |
| `pt-product-evolution-1` | mgmt:subdomain/product-portfolio-management | pt:subdomain/product-succession-continuity | The decision to retire the product (the existing row ends in New product & ontology proposals) |
| `pt-product-evolution-1` | pt:subdomain/product-succession-continuity | mgmt:subdomain/product-portfolio-management | That the Product Team has completed the retirement |
| `pt-product-evolution-1` | bss:subdomain/contract-support | pt:subdomain/product-succession-continuity | The prepared and signed notices and terminations to be carried out |
| `pt-product-evolution-1` | bss:subdomain/records-management-retention | pt:subdomain/product-succession-continuity | The data rules for returning, keeping or deleting customer data in a retirement (the existing row ends in Customer success & accounts) |
| `pt-product-evolution-1` | pt:subdomain/sales-customer-contracts | pt:subdomain/product-succession-continuity | The signed customer contracts to be ended |
| `pt-product-evolution-1` | pt:subdomain/product-succession-continuity | pt:subdomain/customer-success-accounts | Notice to customers and the off-boarding of each customer in a retirement |
| `pt-product-evolution-1` | pt:subdomain/product-succession-continuity | pt:subdomain/devops | Return or deletion of production data and switch-off of the product |
| `pt-product-evolution-1` | pt:subdomain/product-succession-continuity | pt:subdomain/pricing-subscriptions | Ending of the product's plans and subscriptions |
| `pt-product-evolution-1` | pt:subdomain/product-succession-continuity | open | The end of billing for a retired product (mgmt:journey/product-financial-wind-down, stage 2; Revenue collection & billing operations) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-legal-1` | How a customer or vendor contract is read and which law governs it (notice, termination, assignment, service-credit, refund and liability terms) | US: Delaware, federal law and the states involved (not listed); then Canada (provinces not listed) | Cornell LII (UCC, state contract law) or a bar association source; a research note in the Business Support RAG |
| `bss-legal-1` | Whether outside law restricts who may give legal advice on a contract, and whether advice passed on by a role that is not a lawyer is protected from disclosure | US states (not listed); then Canada | American Bar Association or state bar rules; a research note |
| `bss-legal-1` | Whether the other party's consent is needed to assign a contract when a product is sold or spun off | US states (not listed); then Canada | Cornell LII; a research note |
| `pt-product-evolution-1` | What notice a provider must give customers before ending a subscription service, and what it must hold, for business customers and for consumers | US federal and each customer's state (states not listed); Canada federal and provincial | Regulator guidance or statute text (for example a consumer-protection regulator), plus the customer contract terms |
| `pt-product-evolution-1` | What must be done with a customer's personal data when a service ends: return, deletion, the time allowed and the evidence kept | US federal and state privacy law (states not listed); Canada federal and provincial privacy law | Privacy regulator guidance or statute text |
| `pt-product-evolution-1` | The data rules for customer off-boarding and retirement (what is returned, kept or deleted) and the retention schedule itself | Durion internal; rests on US and Canadian record-keeping law | The Business Support retention schedule, not yet in the repository |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-legal-1` | The Business Support context map carries advice and case support on disputes to the Management Team from Regulatory & compliance advisory only, while mgmt:journey/customer-dispute-claim and mgmt:journey/supplier-or-third-party-claim use bss:capability/contract-obligation-advice (Contract support) at stage 2. Files: ontologies/business-support/domain-models/context-map.md and ontologies/management/knowledge-graph/graph.yaml. Changes no journey stage, owner or specification outcome; park in the Business Support domain map (needs agreement from mgmt-risk-compliance). |
| `pt-product-evolution-1` | The graph description of pt:capability/product-retirement-execution says it gives customers notice, returns or deletes their data, ends contracts and switches the product off; the Product Team domain map's decision on off-boarding puts each customer's off-boarding in Customer success & accounts, environment closure in DevOps and the ending of the subscription in Pricing & subscriptions. Both are in the Product Team; needs agreement from pt-customer-experience, pt-product-development and pt-go-to-market. Would change a specification's outcome and the retirement journey's stages. |
| `pt-product-evolution-1` | The Business Support and Product Team context maps carry the off-boarding data rules to Customer success & accounts only; the Product Team graph relates Product retirement execution directly to bss:subdomain/records-management-retention. Needs agreement from bss-data-management-security. Changes no stage; park in the Product Team domain map. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-legal-1` | The only context-map row for contract obligation advice is to Customer success & accounts for a service credit or refund; 22 journeys use the capability for vendor contracts, contract endings, claims, data-loss and breach questions and IP recording, with no row. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | What the Contract counsel's approval of advice covers, and what happens when the outside service cannot deliver or the result is not accepted. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Personal data in a signed contract: which subdomain holds it and what may go to the third-party expert service. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Whether 'advice, never approval' for the Legal domain should be a catalog policy, as 'Financial advice is advisory' is. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Whether written advice is kept, where and for how long. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Whether contract advice and financial-effect advice on the same credit or refund reach the team as one joint answer or two (bss:journey/contract-obligation-question, stage 4). | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | The Product Team capability on the other side of the new cross-domain contract (pt:capability/service-credit-and-refund-decisions) was not checked and no consuming side mirrors the event. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | No context-map row carries a retirement into or out of Product succession & continuity (decision, prepared documents, data rules, completion, end of billing). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Content, timing and channel of a customer notice of retirement. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | What happens to the team, its members, its records and its profit participation after a retirement. | ontologies/management/domain-models/domain-map.md |
| `pt-product-evolution-1` | A retirement decision changed or withdrawn after execution has begun. | ontologies/management/domain-models/domain-map.md |
| `pt-product-evolution-1` | Who holds the Retirement coordinator role, and whether it exists outside a retirement. | ontologies/management/domain-models/domain-map.md |
| `pt-product-evolution-1` | No step tells the shared model registry when a product is retired (gap on stage 1 of tech:journey/shared-model-governance-handover). | ontologies/technical/domain-models/domain-map.md |
| `pt-product-evolution-1` | Stage 6 of bss:journey/contract-ending-on-product-retirement-or-sale names Product retirement execution and Product handover together; they are alternatives, not parallel, so no edge between them was reported. | ontologies/business-support/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
