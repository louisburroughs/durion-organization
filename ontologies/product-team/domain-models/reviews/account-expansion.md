---
id: pt:domain-model/review/account-expansion
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Expanding an existing customer account

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/account-expansion` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-customer-experience-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-customer-experience-1` | What does a customer's acceptance of its setup require, and what follows when the customer does not accept? | The specification of pt:capability/customer-onboarding (a scenario for acceptance and for non-acceptance) and stage 6 of pt:journey/customer-onboarding |
| `pt-customer-experience-1` | Does every expansion pass through stage 5 of pt:journey/account-expansion, or only one that calls for additional setup, and does the Customer success partner or the Onboarding specialist decide that it does? The domain-map decision on customer-specific setup is worded for a new customer. | The stages of pt:journey/account-expansion and the outcome of the customer-onboarding specification |
| `pt-customer-experience-1` | When does onboarding end and the relationship pass to Customer success & accounts (and what does that mean for an existing customer, whose relationship never left it)? | The specification of pt:capability/customer-onboarding and stage 8 of pt:journey/customer-onboarding |
| `pt-customer-experience-1` | In stage 5 of pt:journey/account-expansion, does training follow the customer's acceptance of the additional setup, as in pt:journey/customer-onboarding (stages 6 and 7), or run alongside it? | The stages of pt:journey/account-expansion (one stage or two) and the edge between Customer onboarding and Customer training delivery |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-customer-experience-1` | pt:subdomain/pricing-subscriptions | pt:subdomain/customer-onboarding-education | That a customer's subscription was changed on expanded terms that call for additional setup (pt:journey/account-expansion, stage 4 to stage 5) |
| `pt-customer-experience-1` | pt:subdomain/sales-customer-contracts | pt:subdomain/customer-onboarding-education | The new account or the expanded agreed terms the setup is for (already raised by New account handover as pt.undecided.handover-to-onboarding-not-agreed) |
| `pt-customer-experience-1` | pt:subdomain/customer-onboarding-education | external party: customers | The setup put for acceptance, and training delivered to the customer's users |
| `pt-customer-experience-1` | external party: customers | pt:subdomain/customer-onboarding-education | What the customer needs set up, its data to migrate, its acceptance answer and who attends training |
| `pt-customer-experience-1` | pt:subdomain/marketing | pt:subdomain/customer-onboarding-education | A request for training before a launch or major release (pt:journey/release-education-readiness, stage 2) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-customer-experience-1` | Whether customer training and setup material given to customers' users must meet a digital accessibility standard, and which | US federal and the US states involved (not listed); then Canada, federal and provincial | regulator guidance on digital accessibility (for example ADA.gov, on the allow-list) and Canadian federal and provincial accessibility regulators |
| `pt-customer-experience-1` | What privacy rules govern a customer's data, including personal data, passed from the customer for migration into its environment | US federal and the customers' US states (not listed); then Canada, federal and provincial | privacy regulator guidance; Business Support's published privacy requirements |
| `pt-customer-experience-1` | Whether and how long a record of the customer's users who attended training may be kept | US federal and the US states involved (not listed); then Canada, federal and provincial | privacy regulator guidance; the retention schedule from Records management & retention |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-customer-experience-1` | How the agreed terms (new account or expanded subscription) reach Customer onboarding & education: no context-map row from Sales & customer contracts or Pricing & subscriptions; through Customer success & accounts (shared kernel) is possible but not recorded. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Which side owns what the rows 'Customer onboarding & education / DevOps' and '/ Product engineering' carry; the two new cross-domain contracts take the From side, as existing contracts do (customer-environment-and-data-migration contract, open question 6). Needs agreement from pt-product-development. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | The context map's section 2 names no between-domains pattern for Customer Experience and Product Development; the two new contracts treat the rows as agreed messages. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether the context-map rows to DevOps and Product engineering, worded for 'a new customer's setup', also carry the additional setup of an expanded account. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | How a customer's data reaches DevOps for migration and which classification and privacy rules govern it. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether an integration is approved in Product engineering before it is handed back, and by which role; Customer integration building has no catalog contract. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Who grants a customer's users access to its environment (Identity & access management or the Product Team alone). | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Who checks the accessibility of customer training, and against what. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether, where and how long the customer's users who attend training are recorded. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | How training reaches customers; no context-map row from Customer onboarding & education to Customers. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether course material handed to customers publishes catalog content outside the team (guidelines rule 15) and whether it passes Governance's disclosure gate. Needs agreement from mgmt-strategy-governance on the gate. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether training must be covered by the customer's plan or contract. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Boundary with Help content currency for revising training (help-content-currency contract, open question 9). | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | The Customer success partner and Support specialist are named at stage 3 of pt:journey/at-risk-account-recovery beside Customer training delivery with no graph edge to it. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | A new policy entry was written from the domain map's Decisions from review row on customer-specific setup (pt:catalog/policy/customer-specific-setup-led-in-customer-onboarding-education); the steward may confirm it. | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
