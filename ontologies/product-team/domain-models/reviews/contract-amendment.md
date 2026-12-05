---
id: pt:domain-model/review/contract-amendment
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Amending a customer contract for renewal or expansion

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/contract-amendment` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-customer-experience-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-customer-experience-1` | Does an upgrade a customer makes by itself under the plan's rules pass through Account expansion, or go straight to Subscription order handling? | Stage 1 of pt:journey/contract-amendment and pt:journey/account-expansion for self-service customers, and whether every expansion has a recorded opportunity (a specification outcome) |
| `pt-customer-experience-1` | When an expansion falls at a renewal, is one request brought to Sales & customer contracts or two (Renewal management and Account expansion share stage 1)? | Stage 1 of pt:journey/contract-amendment and the typed edge between the two capabilities (none reported: treated as alternatives) |
| `pt-customer-experience-1` | Does pursuing an expansion that commits the team's capacity (extra setup and training) need the team's consensus, or is it the Customer success partner's decision alone? | The specification's first scenario (who decides to pursue) |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-customer-experience-1` | pt:subdomain/customer-success-accounts | pt:subdomain/sales-customer-contracts | An expansion the customer has accepted, brought to be agreed (graph edge 'agreement of the terms of an expanded contract') |
| `pt-customer-experience-1` | pt:subdomain/business-analytics | pt:subdomain/customer-success-accounts | Usage and customer analysis that shows an expansion opportunity (Expanding an existing customer account, stage 1) |
| `pt-customer-experience-1` | pt:subdomain/pricing-subscriptions | pt:subdomain/customer-success-accounts | The plans and prices an expansion is proposed on |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-customer-experience-1` | What use of a customer's product usage data to propose more of the product is permitted, and what the customer must be told or may refuse | US federal and the customers' states (not listed); Canada federal and provincial | Privacy and commercial-message law and regulator guidance (US federal and state privacy statutes; Canada's federal private-sector privacy and anti-spam law), and Business Support's published privacy requirements |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-customer-experience-1` | No context-map row from Customer success & accounts to Sales & customer contracts for expansions, nor from Business analytics or Pricing & subscriptions into Customer success & accounts. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | What follows when an opportunity needs something no set plan offers (Plan and subscription design, a non-standard term, or closed). | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | The Business analyst contributes to identifying expansion opportunities in the journey; the graph gives the role no edge to pt:capability/account-expansion. | ontologies/management/domain-models/domain-map.md |
| `pt-customer-experience-1` | What follows when a customer accepts an expansion proposal and then withdraws. | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: FAILED
- `validate_tools`: FAILED
- `generate_tools --check`: FAILED
