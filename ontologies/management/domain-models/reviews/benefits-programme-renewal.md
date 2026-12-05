---
id: mgmt:domain-model/review/benefits-programme-renewal
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Choosing and renewing the benefits programme

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/benefits-programme-renewal` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-human-resources-1`, `mgmt-shared-operations-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-human-resources-1` | How is engagement measured while individual data stays inside Human Resources: what is asked or observed, of whom, and are answers tied to a person at all? (Recorded gap in mgmt:journey/engagement-and-retention-review stage 1; the 'set privacy limits' of the capability's mode are the same gap.) | The specification's outcome: no scenario covers the gathering itself, and two of the four operations stay open, until it is decided |
| `mgmt-human-resources-1` | May Talent retention, inside Human Resources, receive engagement signals that are not aggregate, or aggregates only? | The specification's outcome (a scenario for what retention receives) and guarantee 1 of the contract |
| `mgmt-human-resources-1` | In the benefits programme renewal, is take-up of the benefit plans an engagement signal gathered here, or a separate input from benefits administration to benefits programme design? | The journey's stage 1 (whether benefits administration is used there) and benefits administration's outputs |
| `mgmt-shared-operations-1` | In the benefits journey, who chooses the benefits provider: the Corporate buyer in vendor sourcing and selection, or the role that approves the programme in benefits programme design (one choice or two)? | Stage 3 of mgmt:journey/benefits-programme-renewal, the outcome of the vendor sourcing specification's benefits scenario, and precondition 1 of the benefits programme design contract. |
| `mgmt-shared-operations-1` | Is the relationship with a benefits provider held in Procurement (corporate vendor management) or in Organizational well-being, to which the context map connects benefits and wellness providers directly? | The capability's owner at stage 4 of mgmt:journey/benefits-programme-renewal and whether corporate vendor management belongs in that stage. |
| `mgmt-shared-operations-1` | Is screening under the trade-compliance programme a condition of every choice of supplier? | The stages of every journey that uses vendor sourcing and selection (a screening stage before the choice) and guarantee 1 of its contract. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-human-resources-1` | mgmt:subdomain/organizational-well-being | tech:subdomain (talent development; tech:journey/talent-practice-review stage 2) | Engagement signals or member feedback about a team's own members; the Technical Team's journey uses this capability and no context-map row carries anything from Organizational well-being to a team |
| `mgmt-human-resources-1` | mgmt:subdomain/payroll-benefits | mgmt:subdomain/organizational-well-being | Take-up of the benefit plans on offer, in aggregate, for the review in stage 1 (same domain, but no context-map row names it and benefits administration's contract has no such output) |
| `mgmt-shared-operations-1` | mgmt:subdomain/organizational-well-being | mgmt:subdomain/procurement | The need for benefits providers to be sourced and contracted |
| `mgmt-shared-operations-1` | mgmt:subdomain/procurement | mgmt:subdomain/compliance | A proposed supplier for screening under the trade-compliance programme, and the result back (graph edge and journey trigger only) |
| `mgmt-shared-operations-1` | mgmt:subdomain/procurement | mgmt:subdomain/disputes-claims | The vendor relationship and performance record for a claim against a vendor (graph edge only) |
| `mgmt-shared-operations-1` | bss:subdomain/contract-support | mgmt:subdomain/procurement | Support for the corporation's own vendor contracts (the only row carries drafting for vendors every product depends on) |
| `mgmt-shared-operations-1` | mgmt:subdomain/procurement | mgmt:subdomain/payroll-benefits | That the benefits providers are contracted, so that plans can be configured and administered |
| `mgmt-shared-operations-1` | bss:subdomain/security-policy-risk | mgmt:subdomain/procurement | Vendor security requirements for a supplier the corporation sources (the journeys use them; no row to Procurement) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-human-resources-1` | Whether anything limits an employer surveying employees about engagement, observing signals about them, or keeping the answers, and whether employees' statements about working conditions gathered this way are protected | US federal, and the US states where people work (not listed) | Regulator guidance (www.nlrb.gov, www.eeoc.gov, www.dol.gov); state privacy and employee-monitoring law once the states are known |
| `mgmt-human-resources-1` | Whether health-related or other sensitive answers in an engagement or well-being survey are subject to confidentiality rules | US federal | www.eeoc.gov guidance on disability-related inquiries and confidentiality of medical information |
| `mgmt-human-resources-1` | What applies to collecting and using employees' survey answers | Canada, federal and the provinces involved (not known) | www.canada.ca and the federal privacy regulator (not on the allow-list: a candidate) |
| `mgmt-shared-operations-1` | Whether choosing and monitoring a benefits provider carries legal duties of its own for the employer, beyond the federal frame already in the RAG. | US federal first, then the states where people work (not listed); Canada federal and provincial | Regulator guidance or statute; the RAG note on the federal frame for benefit programmes does not cover provider selection |
| `mgmt-shared-operations-1` | The law behind screening a supplier against sanctions and export restrictions before choosing it. | US federal first; Canada federal | Regulator; nothing is in the RAG |
| `mgmt-shared-operations-1` | What a contract with a vendor that will hold employees' personal data (a benefits provider) must require, and what must happen to the data at exit. | US federal and the states involved (not listed); Canada federal and provincial | Regulator or statute; Business Support's privacy and vendor security requirements |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-human-resources-1` | tech:journey/talent-practice-review (Technical journey map, stage 2) uses mgmt:capability/engagement-measurement to collect members' feedback on their development, with the Reward and retention specialist as a role; the Management maps carry no link from Organizational well-being to the Technical Team and record that personal data stays inside Human Resources. Not a contradiction of rules, but the Technical journey relies on a hand-over the Management side does not offer. Its answer would change that journey's stage 2 (which capability is used); it changes nothing in mgmt:journey/benefits-programme-renewal. |
| `mgmt-shared-operations-1` | The Management context map connects 'Benefits & wellness providers' to Organizational well-being directly (two-way), and mgmt:catalog/contract/benefits-programme-design has a role holder there choose the programme from an adviser's options; the journey mgmt:journey/benefits-programme-renewal has Procurement select (stage 3) and manage (stage 4) the providers. Its answer would change a capability's owner and the journey's stages 3 and 4; for the steward now (see for_steward). |
| `mgmt-shared-operations-1` | tech:journey/build-or-buy-decision uses mgmt:capability/vendor-sourcing-and-selection at stage 4, while the Management domain map's decision gives selection of vendors every product depends on to the Technical Team. Not a contradiction if the component is the corporation's own, but nothing says so. Changes nothing in this journey; park in the Technical domain map's open questions. |
| `mgmt-shared-operations-1` | bss:catalog/contract/contract-support-to-procurement-contract-drafting-for-shared-vendors (open question 2) asks whether its row also covers Procurement's other corporate purchases; mgmt:catalog/contract/corporate-vendor-management relies on Contract support for the corporation's own vendor contracts (graph edge) with no row. Changes no stage, owner or outcome now; park in the Management domain map's open questions. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-human-resources-1` | The level of aggregation and what happens for a small group (same gap as well-being take-up, exit feedback and health and safety trends) | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | What a team learns about itself from engagement signals, and how the Technical Team's talent practice review gets member feedback; needs agreement from tech-talent-development, tech-team-management, pt-management, bss-team-management and mgmt-team-management | ontologies/management/domain-models/domain-map.md (and the Technical domain map, gap in tech:journey/talent-practice-review stage 2) |
| `mgmt-human-resources-1` | Whether a person may decline to take part or is asked again | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | What happens when a signal holds a complaint or a health and safety report | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | How long gathered answers and signals are kept; needs agreement from bss-data-management-security | ontologies/business-support/domain-models/domain-map.md |
| `mgmt-human-resources-1` | What Talent retention sends back the other way of the 'Engagement signals' row, besides exit feedback | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | Whether aggregate people-risk reporting draws on engagement signals (it has no catalog entry yet) | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | The domain map's Organizational well-being row does not name engagement measurement; the placement is the graph's proposal | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | Whether measuring also runs on a schedule of its own, and how long a signal stays current | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Whether every outside expert service another Management domain uses is sourced in Procurement (policy open question). | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Whether the approval of a supplier choice and the approval of the order are one approval or two; whether a confirmed budget is needed before sourcing. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Selection criteria, number of quotes, vendor performance measures and review frequency: nothing recorded. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | When a vendor relationship starts and ends; what corporate vendor management does in the stage 'Contracting with the providers'. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Division of work on a shared vendor between corporate vendor management and shared vendor contract ownership. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | A benefits claim the provider has not settled is a matter about one person; how vendor management helps without personal data entering Procurement. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Where a bought technical component that is not shared is sourced (tech:journey/build-or-buy-decision uses vendor sourcing and selection at stage 4). | ontologies/technical/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Whether a supplier's or vendor's contact person makes quotes and vendor records personal data. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | 'Supplier' and 'vendor' used for the same parties. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: passed
- `generate_catalog_index --check`: passed
- `validate_tools`: passed
- `generate_tools --check`: passed
