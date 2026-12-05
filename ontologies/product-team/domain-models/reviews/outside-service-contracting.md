---
id: pt:domain-model/review/outside-service-contracting
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Contracting an outside service provider

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/outside-service-contracting` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-data-management-security-1`, `bss-procurement-vendors-1`, `tech-architecture-standards-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-data-management-security-1` | Is a security risk assessment required before a Product Team negotiates or signs a contract with an outside service provider, or is it a service the team may ask for? | The specification's outcome (a scenario that stops contracting without an assessment) and the edge to pt:capability/outside-service-contracting (precedes or requires). |
| `bss-data-management-security-1` | At stage 2, does the vendor assessment under Vendor security requirements feed the security risk assessment, or are the two one piece of work? | The journey's stage 2 (order or merger of two capabilities) and the edge between them. |
| `bss-procurement-vendors-1` | Must a vendor security check, a security risk assessment or a privacy impact check come before a team's choice of vendor, or are they information the team may ask for? In pt:journey/outside-service-contracting all three share stage 2 with selection guidance; in bss:journey/recruiting-partner-engagement the check (stage 3) comes before the choice (stage 4). | The order of stage 2 of pt:journey/outside-service-contracting (one stage or two), the edges to bss:capability/security-risk-assessment (parallel_with or precedes), and a scenario in the vendor-selection-guidance specification. |
| `bss-procurement-vendors-1` | How does a team's vendor reach the Management Team's sanctions and export screening (request, list or self-check)? Neither pt:journey/outside-service-contracting nor bss:journey/recruiting-partner-engagement has a screening stage, though the graph relates vendor selection guidance to Compliance for it. | A stage added to both journeys (using mgmt:capability/sanctions-and-export-screening), and a context-map row between Vendor management advice or a Product Team and Compliance. |
| `bss-procurement-vendors-1` | Stage 1 of pt:journey/outside-service-contracting checks for an existing corporate vendor contract. Must a team consider or prefer a vendor every product already depends on before it chooses another? | Whether vendor-selection-guidance requires the stage 1 result (requires instead of precedes) and a scenario in its specification. |
| `bss-procurement-vendors-1` | No selection criteria, steps or checklist are written anywhere. Is writing the standing guidance a capability of its own (the Procurement guidance curator's), and who approves it? | A possible new capability and owner for the standing guidance; today the vendor-selection-guidance specification's first scenario has nothing agreed to tailor from. |
| `tech-architecture-standards-1` | What does stage 1 of Contracting an outside service provider (check for an existing corporate vendor contract) ask of Shared vendor selection? The contract is held in Procurement, and no context-map row carries selections from Component sourcing to a Product Team. | The journey's stages: the capability may not belong in stage 1 of pt:journey/outside-service-contracting at all, or a new row and an outcome for Product Teams are needed. |
| `tech-architecture-standards-1` | Is the Sourcing analyst's decision enough for a selection to stand, or must the Chief technology officer, the Reference architect or the Technical Team by consensus agree? | The specification's outcome (scenarios 1 and 2) and possibly the capability's accountable role. |
| `tech-architecture-standards-1` | When a selected vendor fails security requirements, screening or supplier risk, or cannot be contracted, does the selection fall and a reselection start, and who says so? | The specification's outcome: a scenario is missing; and the order of stages in mgmt:journey/shared-vendor-contracting (checks after selection) against tech:journey/billing-service-sourcing-and-integration (security requirements before). |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | pt:subdomain/purchasing-outside-services | bss:subdomain/security-policy-risk | A request for a security risk assessment of an outside service provider, with the description of the service |
| `bss-data-management-security-1` | bss:subdomain/security-policy-risk | pt:subdomain/purchasing-outside-services | The approved security risk assessment (ratings and recommended treatment) for the provider |
| `bss-data-management-security-1` | mgmt:subdomain/enterprise-risk | bss:subdomain/security-policy-risk | The enterprise risk method the security risk rating scale should align with |
| `bss-procurement-vendors-1` | bss:subdomain/vendor-management | pt:subdomain/purchasing-outside-services | Vendor selection guidance to the team, and the team's request, what it is buying and the vendors under consideration back. The only row, 'sourcing and vendor advice', names Sourcing & purchasing advice on the Business Support side and is one-way. |
| `bss-procurement-vendors-1` | bss:subdomain/vendor-management | mgmt:subdomain/compliance | A team's vendor passed for sanctions and export screening (graph relates_to edge on the capability; no context-map row in either team's map). |
| `bss-procurement-vendors-1` | bss:subdomain/sourcing-purchasing | bss:subdomain/vendor-management | Compared quotes with the shortlisted vendors (graph, Sourcing advisor's contribution). Same domain, shared kernel; the row 'vendors chosen' names vendors only. |
| `tech-architecture-standards-1` | tech:subdomain/component-sourcing-build-or-buy | bss:subdomain/contract-support | The selected vendor, for drafting of the vendor contract (graph edge of the capability; the only drafting row runs from Contract support to Procurement) |
| `tech-architecture-standards-1` | tech:subdomain/component-sourcing-build-or-buy | pt:subdomain/purchasing-outside-services | Which vendors have been selected for every product, when a Product Team checks for an existing corporate vendor contract (pt:journey/outside-service-contracting stage 1 uses the capability) |
| `tech-architecture-standards-1` | bss:subdomain/security-policy-risk | tech:subdomain/component-sourcing-build-or-buy | Vendor security requirements a candidate vendor must meet before selection (tech:journey/billing-service-sourcing-and-integration stage 2) |
| `tech-architecture-standards-1` | mgmt:subdomain/procurement | tech:subdomain/component-sourcing-build-or-buy | That a shared vendor must be replaced: supplier risk findings, failed screening or a decision to exit, as the reason for a reselection (the selection row is one-way) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | Whether any law, industry standard or customer commitment obliges Durion to assess security risk, or the risk an outside service provider brings, before contracting. | United States federal and the states involved (not listed); then Canada federal and provincial | Regulator or standards-body text (for example NIST, CISA, PCI SSC, state privacy regulators, the Office of the Privacy Commissioner of Canada) |
| `bss-procurement-vendors-1` | Whether Durion must screen its vendors against sanctions lists before dealing with them, and what a team must do before it engages a vendor. | United States (federal); Canada (federal) | Regulator guidance on sanctions compliance (US Treasury, OFAC; Global Affairs Canada) |
| `bss-procurement-vendors-1` | Whether any law or standard obliges Durion to apply security or privacy criteria when it chooses a vendor that will handle Durion or customer data. | United States (federal and the states involved, which are not listed); Canada (federal and provincial) | Regulator guidance; standards body text |
| `tech-architecture-standards-1` | What card-data security rules (PCI DSS) require of a company that hands card handling to a billing provider, and what stays with the company; the domain map gives keeping PCI compliance out of Durion as the reason for a third-party billing service. | Industry standard applied by contract, not a law; applies in the US and Canada alike | The standard body's own publication (PCI Security Standards Council; not on the research allow-list, a candidate for it) |
| `tech-architecture-standards-1` | Sales-tax collection duties for a software subscription seller, and what a billing provider can take on; which states matter is not listed. | US: state law (states not listed); no federal sales tax. Canada: federal GST/HST and provincial sales taxes differ | State revenue departments and the Canada Revenue Agency; a research note in the Management RAG |
| `tech-architecture-standards-1` | Whether trade and sanctions screening must be done before a vendor is selected or may follow selection (mgmt:journey/shared-vendor-contracting stage 2 has it after). | US federal (export control and sanctions); Canada differs | Regulator guidance (US Bureau of Industry and Security; Treasury sanctions office); a research note in the Management RAG |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-procurement-vendors-1` | Two capabilities are described as assessing a vendor: bss:capability/vendor-security-requirements (Security policy & risk, 'helps assess vendors against them') and bss:capability/vendor-security-requirements-guidance (Vendor management advice, 'helping a team check a vendor against them'). pt:journey/outside-service-contracting stage 2 uses the first and names the Vendor security liaison, who is accountable for the second. Already raised by bss-data-management-security (bss:catalog/capability/vendor-security-requirements, open question 6). Its answer would change a capability's owner; not resolved here. |
| `bss-procurement-vendors-1` | The graph relates bss:capability/vendor-selection-guidance to mgmt:subdomain/compliance for sanctions and export screening of vendors, while the domain map's decision gives Compliance the programme and the screening and gives Business Support's Legal domain, not Procurement Advisory, the advising. No context-map row links Vendor management advice and Compliance. Its answer would change a journey's stages (a screening stage); needs agreement from mgmt-risk-compliance and bss-legal. |
| `tech-architecture-standards-1` | The graph relates tech:capability/shared-vendor-selection to bss:subdomain/contract-support ('drafting of the vendor contract'); neither the Technical nor the Business Support context map has a row between Component sourcing and Contract support (Business Support's row runs to Procurement). Changes nothing in a journey's stages, owner or specification; park in the Technical domain map. |
| `tech-architecture-standards-1` | mgmt:journey/shared-vendor-contracting puts screening, security and supplier risk after selection (stage 2); tech:journey/billing-service-sourcing-and-integration uses vendor security requirements before selection (stage 2 of 7). The two journeys order the same checks differently around the selection. Would change a specification's outcome (see for_steward). |
| `tech-architecture-standards-1` | mgmt:journey/shared-vendor-contracting stage 1 names tech:role/reference-architect beside the Sourcing analyst; the Technical graph gives the capability one accountable role and the Component maintainer as contributor, not the Reference architect. Role question; park in the Management domain map. |

## Found while applying the notes

- shared term not in a glossary (bss-data-management-security-1): Security risk (bss)

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-data-management-security-1` | The security risk rating scale is not defined and should align with the Management Team's enterprise risk method (needs agreement from mgmt-risk-compliance). | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Who accepts a security risk left untreated, and what a team must do with a recommended treatment. | ontologies/management/domain-models/domain-map.md |
| `bss-data-management-security-1` | Whether every rated security risk, including one about a single provider, goes to the enterprise risk register. | ontologies/management/domain-models/domain-map.md |
| `bss-data-management-security-1` | Whether a provider's description holds personal data; assumed none. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | The two context maps name different ends of the 'security risk' link (a team on one side, a subdomain on the other). | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | The entry's Used by list covers Business Support journeys and the outside-service journey only; other teams' journeys that use the capability were not read. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | Vendor management advice has no context-map row of its own to a Product Team; 'sourcing and vendor advice' names Sourcing & purchasing advice only. Whether vendor guidance crosses on that row or needs its own. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | The context-map row from Sourcing & purchasing advice to Vendor management advice carries 'vendors chosen'; the graph hands over 'vendors under consideration', before any choice. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | Which teams may ask for vendor selection guidance: Business Support's own buying, the Technical Team and the Management Team appear as users of guidance the domain map scopes to Product Teams. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | What the Vendor relationship advisor's periodic review covers, how often, and what follows when guidance is found wrong. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | Whether the guidance is recorded, where and for how long; its service level; where the standing guidance is published. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | Whether a vendor under consideration can be an individual, which would make inputs and outputs personal data. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | Stage 2 of pt:journey/outside-service-contracting names only Business Support roles, although the choice is the team's; role question. | ontologies/management/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | 'Vendor' is shared-kernel vocabulary of Procurement Advisory and has no definition in any glossary. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | Two existing error codes are reused by bss:catalog/contract/vendor-selection-guidance and need it added to their 'Raised by' column in errors.md: bss.not-found.no-vendor-security-requirement-published and bss.undecided.advice-for-other-teams. | ontologies/business-support/knowledge-catalog/contracts/errors.md (main session) |
| `tech-architecture-standards-1` | What makes a vendor one 'every product depends on'; only the billing provider is given as an example. The Management side has the same open point. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Who decides that a shared vendor must be replaced (gap, mgmt:journey/supplier-exit stage 4). | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What a selection holds beyond the vendor chosen (requirements, alternatives, licence basis, exit route), and what Procurement needs of it. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Who holds the Sourcing analyst role (role question). | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | A new policy entry was written from two Decisions from review rows (tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement); its point 3 restates 'Business Support's Legal drafts' and its point 4 the mandatory-change split. To confirm that the selecting side's entry belongs in the Technical catalog. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Realization is left not_decided; the sourcing proposal for this capability's own tooling was not made in this run. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
