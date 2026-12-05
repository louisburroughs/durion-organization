---
id: mgmt:domain-model/review/shared-vendor-contracting
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Contracting a vendor every product depends on

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/shared-vendor-contracting` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-finance-investor-relations-1`, `mgmt-shared-operations-1`, `tech-architecture-standards-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | When a day-to-day matter with the billing provider becomes a matter of the vendor's performance under the contract, where does it go and who decides that it has? (Procurement holds the contract by decision; no context-map row links it to Revenue collection & billing operations.) | The specification's outcome for a performance matter (no scenario is written) and whether a context-map row and a cross-domain contract are added. |
| `mgmt-shared-operations-1` | Is an accepted supplier risk assessment a condition of drafting or signing the contract with a newly selected shared vendor? | The specification's outcome (a scenario that stops contracting) and the edge to contract drafting (precedes would become requires). |
| `mgmt-shared-operations-1` | Who decides to exit a vendor every product depends on (recorded gap, 'Exiting or replacing a critical vendor', stage 4)? | That journey's stage 4 and whether this capability gains a decision outcome; today an exit plan is preparation only. |
| `mgmt-shared-operations-1` | Does the Corporate buyer alone accept an assessment and plan for a vendor every product depends on, or does the Chief technology officer's judgement bind? | The specification's outcome (who accepts) and the approver in the tool design. |
| `tech-architecture-standards-1` | For the billing service, is the provider decided in Billing service sourcing or in Shared vendor selection? The two capabilities share stage 1 here and stage 3 of the Technical journey; the files propose that sourcing compares against the billing requirements and hands the service back, and selection decides the provider and hands it to Procurement. | The outcome of both specifications, and the requires edge between the two capabilities; possibly whether both capabilities are needed. |
| `tech-architecture-standards-1` | Is a build-or-buy outcome a decision of the Sourcing analyst, or a recommendation that needs agreement elsewhere when money is spent (journey gap, tech:journey/build-or-buy-decision stage 3; the graph description says 'Deciding', the role description says 'recommendations')? | The first scenario and guarantee 1 of Build-or-buy evaluation; possibly the capability's accountable role. |
| `tech-architecture-standards-1` | Is 'most likely a third party' for billing a decision or an expectation: is building the billing service still an option that Build-or-buy evaluation weighs in stage 1 of this journey? | Whether Build-or-buy evaluation belongs in stage 1 of this journey when the vendor is the billing provider. |
| `tech-architecture-standards-1` | Do the checks of stage 2 (vendor security requirements, sanctions and export screening, supplier risk) come after selection, as this journey has them, or while vendors are assessed, as the Technical journeys have vendor security requirements? | The order of stages 1 and 2, and whether Vendor and licence assessment requires the security requirements. |
| `tech-architecture-standards-1` | Must the provider's contract be signed (stage 5) before the standard billing integration is drafted or released (stage 6), or may integration work start on selection? | Precondition 1 of Standard billing integration and the edge from Shared vendor contract ownership (precedes or requires). |
| `tech-architecture-standards-1` | Where is a legal doubt about a licence referred from a vendor and licence assessment (Business Support's Legal domain is the likely destination, and no context-map row exists)? | Adds a scenario and a hand-over to Vendor and licence assessment; needs a context-map row in the Technical and Business Support maps. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/revenue-collection-billing-operations | mgmt:subdomain/procurement | A matter of the billing provider's performance under the contract, and experience of the provider's service day to day (the shared vendor contract ownership contract names the same input and also finds no row) |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/procurement | mgmt:subdomain/revenue-collection-billing-operations | That the signed contract with the billing provider is held, so that day-to-day work can start |
| `mgmt-shared-operations-1` | mgmt:subdomain/procurement | mgmt:subdomain/enterprise-risk | The accepted supplier risk assessment, for the enterprise risk register and the continuity plan (graph edge only) |
| `mgmt-shared-operations-1` | mgmt:subdomain/procurement | tech:subdomain/component-sourcing-build-or-buy | A need for replacement vendors to be evaluated (graph edge only; the existing row runs the other way) |
| `mgmt-shared-operations-1` | bss:subdomain/vendor-management | mgmt:subdomain/procurement | Vendor dependency advice used beside the assessment in 'Exiting or replacing a critical vendor', stage 1 (journey map only; the Business Support context map has no row to Procurement for it) |
| `tech-architecture-standards-1` | tech:subdomain/component-sourcing-build-or-buy | bss:subdomain/contract-support | A legal doubt about a licence, referred on from a vendor and licence assessment (graph edge 'support for the contracts' and mode reason only; tech:journey/build-or-buy-decision stage 2 uses Open-source licence advice) |
| `tech-architecture-standards-1` | bss:subdomain/vendor-management | tech:subdomain/component-sourcing-build-or-buy | Vendor-management advice to a vendor and licence assessment (graph edge only) |
| `tech-architecture-standards-1` | bss:subdomain/sourcing-purchasing | tech:subdomain/component-sourcing-build-or-buy | Sourcing and purchasing advice to a build-or-buy evaluation (graph edge only) |
| `tech-architecture-standards-1` | open: Product Team and Business Support subdomains | tech:subdomain/component-sourcing-build-or-buy | Requests for a build-or-buy evaluation or a vendor and licence assessment of a team's own purchase, and the answers (four journeys use the capabilities:bss:journey/open-source-licence-clearance, bss:journey/purchase-advice, pt:journey/product-purchase-to-payment, pt:journey/team-vendor-exit) |
| `tech-architecture-standards-1` | tech:subdomain/component-sourcing-build-or-buy | pt:subdomain/pricing-subscriptions | Use of the sourced billing provider for subscriptions and invoices (graph edge only) |
| `tech-architecture-standards-1` | open: the Business Support subdomain of bss:capability/vendor-security-requirements (Data Management & Security) | tech:subdomain/component-sourcing-build-or-buy | Vendor security requirements used while billing providers and vendors are assessed (journey maps only) |
| `tech-architecture-standards-1` | mgmt:subdomain/revenue-collection-billing-operations | tech:subdomain/reusable-frameworks-components | The billing requirements, as far as the integration must meet them (graph edge only; the row ends in Component sourcing) |
| `tech-architecture-standards-1` | tech:subdomain/reusable-frameworks-components | pt:subdomain/devops | The standard billing integration to the capability that embeds and runs it (the row ends in Product engineering; pt:capability/billing-integration-operation sits in DevOps) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | What a seller remains responsible for when a billing provider calculates, collects and remits sales tax on its behalf | US states where customers are located (not listed); Canada federal and provincial (GST/HST, provincial sales taxes) | State revenue departments, Streamlined Sales Tax Governing Board, Canada Revenue Agency |
| `mgmt-finance-investor-relations-1` | What a merchant must do with cardholder data when it deals with a payment provider about a customer's payment | Not jurisdiction-specific (card industry standard); US first | PCI Security Standards Council |
| `mgmt-shared-operations-1` | Whether any law or binding standard requires a risk assessment, a continuity arrangement or an exit plan for a vendor Durion depends on, for example one that holds customers' personal data or processes payments. | US federal and the states involved (not listed); Canada federal and provincial | Regulator guidance or statute; recognised standards (for example NIST, ISO) for what a supplier risk assessment covers |
| `tech-architecture-standards-1` | What a card-data security standard requires of a company that uses a third-party billing provider, and of an integration that products embed (the recorded reason for a third party is 'PCI compliance'; no requirement is stated anywhere in the catalog). | Contractual standard applying in the US and Canada; not a statute | The standards body's own published standard and scoping guidance (candidate for the research allow-list: the PCI Security Standards Council's site) |
| `tech-architecture-standards-1` | Sales-tax and equivalent obligations a billing provider would handle, and which of them depend on where customers are. | US: the states involved (not listed), no federal sales tax; Canada: federal GST/HST and provincial sales taxes | State revenue departments and the Canada Revenue Agency; a research note in the Management RAG |
| `tech-architecture-standards-1` | What open-source and commercial software licences oblige a company that embeds a component in products it sells, and when a doubt needs legal advice. | US federal copyright and contract law of the states involved (not listed); Canada federal copyright law | Regulator or court-recognised guidance; licence stewards' own texts; a research note in the Business Support RAG |
| `tech-architecture-standards-1` | Whether export controls or sanctions bear on sourcing a technology component or contracting a vendor, and what the assessment must pass to screening. | US federal (export administration and sanctions rules); Canada federal export and sanctions law | US Bureau of Industry and Security (www.bis.gov, on this agent's allow-list) and the Treasury's sanctions office; Canadian federal equivalents |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-shared-operations-1` | The Management graph relates supplier risk and exit planning to the Technical Team's Component sourcing for 'evaluation of replacement vendors', while the Management and Technical context maps carry only 'Selection of vendors every product depends on' from Component sourcing to the Management Team; no row runs from Procurement to the Technical Team. Not resolved. |
| `tech-architecture-standards-1` | Order of the security check: mgmt:journey/shared-vendor-contracting puts Vendor security requirements in stage 2, after selection; tech:journey/billing-service-sourcing-and-integration (stage 2) and tech:journey/build-or-buy-decision (stage 2) use it while vendors are assessed, before selection. Files: ontologies/management/domain-models/journey-map.md and ontologies/technical/domain-models/journey-map.md. Would change a journey's stages. |
| `tech-architecture-standards-1` | Customer subdomain for the standard billing integration: the Technical and Product Team context maps end the row 'frameworks, standard billing integration' in Product engineering; the Product Team's catalog has the capability that embeds and runs the integration in DevOps (ontologies/product-team/knowledge-catalog/contracts/billing-integration-operation.md, open question 3). Would change no stage, owner or outcome; park in the Product Team domain map. |
| `tech-architecture-standards-1` | Context-map wording of the billing row: 'billing requirements ⇄ standard billing service' (ontologies/technical/domain-models/context-map.md) and 'Billing requirements out; the standard billing service back' (ontologies/management/domain-models/context-map.md). Same two flows; would change nothing; park in the Technical domain map. |
| `tech-architecture-standards-1` | Decision or recommendation: the graph description of tech:capability/build-or-buy-evaluation says 'Deciding', the description of tech:role/sourcing-analyst says 'build-or-buy recommendations', and the journey gap leaves it open. Inside the Technical Team; would change a specification's outcome (also under for_steward). |
| `tech-architecture-standards-1` | Standard billing service is defined twice, in different words, in the Management and Product Team glossaries; the Technical glossary has no entry. No contradiction in meaning found; would change nothing; park in the Management domain map. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | How the work on sales tax divides between billing provider management and sales tax oversight (Tax & statutory filings); inside Finance & Investor Relations. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether a Product Team may deal with the billing provider directly about its own embedded billing. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The meaning of the existing code mgmt.not-permitted.console-access-outside-workplace-technology names billing service configuration only; this contract reuses it, so its meaning and raised_by should be widened to billing provider management. The same holds for mgmt.not-found.shared-vendor-contract-not-held (raised_by). | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The graph gives AI the monitoring of the provider's service; nothing records what is monitored or the contract's service levels, so no monitoring operation was designed. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | No context-map row carries supplier risk from Procurement to Enterprise risk, or a replacement-vendor request to the Technical Team. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | What makes a vendor one the corporation or every product depends on, and who determines it. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | What supplier risk is measured against, the review interval and the content of an exit plan (including return or destruction of Durion's data). | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | The decision that Procurement holds shared vendor contracts 'including supplier risk and exit planning' has no policy entry in the catalog. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Division of work between supplier risk and exit planning, shared vendor contract ownership and corporate vendor management on one vendor. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Whether Product Teams are told of a shared vendor's risk assessment or exit plan before a mandatory cross-team change. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Precondition 3 (assessment before exit plan) is a proposed order, not a recorded rule. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | The capability Vendor and licence assessment has basis 'proposal' in the graph: no domain map names it. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What a Product Team or Business Support asks of Build-or-buy evaluation and Vendor and licence assessment in their own purchase journeys, and on which link; whether it is advice on request. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Who buys a component sourced for shared use: Procurement or a team within its limits (journey gap). | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What the billing requirements hold, what 'the standard billing service back' hands over and when, and which Management capability states the one and receives the other. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether and by when a Product Team must take a new release of the standard billing integration, how teams are told, and whether a billing release can be a mandatory cross-team change. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What is checked before a change to the standard billing integration is approved; which security and privacy policies the integration must meet; what billing and payment data it handles. | ontologies/business-support/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Criteria for a build-or-buy comparison and for technical fit; how long a vendor and licence assessment stands. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether the Technical Team's and Business Support's licence-clearance records are one record or two. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | The frameworks half of the row 'frameworks, standard billing integration' has no capability contract yet; the new cross-domain contract leaves it open until Component maintenance and release is written. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whose agreement a billing sourcing result needs (the graph mode reason speaks of 'several teams' agreement'). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Role questions: who holds the Sourcing analyst and Component maintainer roles. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | For the main session: the contracts' 'Rules enforced' sections cite three rules that are graph Rule nodes (tech:policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement, tech:policy/tools-development-sandboxes-are-non-production, mgmt:policy/corporate-buying-sits-in-procurement) as links without backticks, because validate_catalog.py fails a backticked rule id with no governed_by edge. Proposed governed_by edges: billing-service-sourcing, build-or-buy-evaluation and vendor-and-licence-assessment to the shared-vendor policy; build-or-buy-evaluation to corporate-buying-sits-in-procurement; standard-billing-integration to the sandboxes policy; billing-service-sourcing and standard-billing-integration to the new policy tech:catalog/policy/one-standard-billing-service-for-every-product (no Rule node yet). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | For the main session: no check could be run in this run (no shell). The validators have not been run on the 19 files. ontologies/technical/tools/access-capabilities.yaml already held TODO bundles for the four capabilities when the notes were written (assembled by another process, not by this run); the owner bundles in these notes reuse those ids. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | The external-party rows 'Billing service providers / Component sourcing / standard billing service' and 'Technology vendors & open-source communities / Component sourcing / components, licences' have no contract; none was written because the brief's cross-domain rule covers hand-overs to another domain, not to an external party. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
