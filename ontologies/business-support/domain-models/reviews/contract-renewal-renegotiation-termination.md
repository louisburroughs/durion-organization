---
id: bss:domain-model/review/contract-renewal-renegotiation-termination
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Renewal, renegotiation or termination of a contract

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/contract-renewal-renegotiation-termination` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-procurement-vendors-1`, `pt-customer-experience-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-procurement-vendors-1` | A customer contract that comes up for decision has no Business Support advice capability (journey stage 2, gap). Does Renewal and exit advice widen to customer contracts, is another capability added, or does a customer renewal have no advice stage? | The capabilities of stage 2 of bss:journey/contract-renewal-renegotiation-termination, possibly a capability's owner (Vendor management advice or a Product Team or Financial Advisory subdomain), and the specification's scenarios |
| `bss-procurement-vendors-1` | Must a re-check of the vendor against current security requirements come before the advice or the renewal, or is it information the team may ask for? | A stage or precondition in the journey and a scenario in the specification |
| `bss-procurement-vendors-1` | At stage 2, does renewal and exit advice wait for contract obligation advice, or do the two run side by side? | The order within stage 2 (parallel_with would become requires or precedes) and a precondition |
| `pt-customer-experience-1` | Does a subscription that renews under the plan's rules, with no conversation, pass through Renewal management, or only renewals that need a conversation? | The specification's outcome (whether every renewal ends in a recorded outcome) and stage 1 of bss:journey/contract-renewal-renegotiation-termination for self-service customers |
| `pt-customer-experience-1` | Who decides, for the team, not to renew a customer (the Customer success partner, the Account executive or the team by consensus)? | A specification outcome: a non-renewal the team wants has no scenario, and off-boarding could start on it |
| `pt-customer-experience-1` | Stage 2 of bss:journey/contract-renewal-renegotiation-termination has no Business Support capability advising on customer renewals (renewal advice is framed for vendors). Is advice on a customer renewal wanted, and where would it sit? | The journey's stage 2 and possibly a capability's owner in Business Support (needs agreement from bss-legal and bss-procurement-vendors) |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-procurement-vendors-1` | pt:subdomain/purchasing-outside-services | bss:subdomain/vendor-management | The team's request and the vendor relationship's performance, spend and contract terms (the only row, 'sourcing and vendor advice', is one-way out to the team and names Sourcing & purchasing advice) |
| `bss-procurement-vendors-1` | bss:subdomain/vendor-management | pt:subdomain/purchasing-outside-services | The approved renewal and exit advice (travels on 'sourcing and vendor advice', which names Sourcing & purchasing advice on the Business Support side) |
| `bss-procurement-vendors-1` | bss:subdomain/vendor-management | bss:subdomain/contract-support | The advice or the team's decision as the start of drafting and negotiating renewal or termination terms (graph relates_to; the row 'vendor contracts' names Sourcing & purchasing advice) |
| `bss-procurement-vendors-1` | bss:subdomain/contract-support | bss:subdomain/vendor-management | Contract obligation advice on the vendor contract, as an input to renewal and exit advice |
| `pt-customer-experience-1` | pt:subdomain/customer-success-accounts | pt:subdomain/sales-customer-contracts | A renewal the customer wants, brought to be agreed (graph edge 'agreement of the terms and contract of a renewal') |
| `pt-customer-experience-1` | pt:subdomain/pricing-subscriptions | pt:subdomain/customer-success-accounts | The subscription's renewal date and the plans and prices a renewal is made on (graph edge) |
| `pt-customer-experience-1` | pt:subdomain/sales-customer-contracts | pt:subdomain/customer-success-accounts | The current terms and promised service levels read from the customer contract register for a renewal |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-procurement-vendors-1` | Rules on automatic renewal of a commercial contract and on notice of non-renewal or termination, as they bear on advice about renewing or ending a vendor relationship | United States: federal and the states involved (not listed); Delaware for the entity | State statutes and regulator guidance; a research note in the Business Support RAG |
| `bss-procurement-vendors-1` | Where Canadian law differs on renewal and termination of a commercial supply or service contract | Canada: federal and the provinces involved (not listed) | Federal and provincial statutes; a research note in the Business Support RAG |
| `pt-customer-experience-1` | What notice of a renewal, or of an automatic renewal, a subscription customer is owed, and what consent or cancellation right applies | US federal and the customers' states (not listed); Canada federal and provincial | Regulator guidance and statute text on automatic renewal and subscription cancellation (US federal consumer-protection regulator; state consumer law; Canadian provincial consumer-protection law), and whether it reaches business customers |
| `pt-customer-experience-1` | Privacy requirements for holding contact persons at a customer in the account relationship | US federal and the states involved (not listed); Canada federal and provincial | Business Support's published privacy requirements (none published to Customer success & accounts) and the privacy law behind them |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-procurement-vendors-1` | The journey bss:journey/contract-renewal-renegotiation-termination covers customer and vendor contracts, while bss:capability/renewal-and-exit-advice and the Business Support domain map frame renewal advice for vendors only (the journey's own stage 2 gap). pt:capability/renewal-management (pt-customer-experience) sits at stage 1 with no advising capability at stage 2. Would change a journey's stages or a capability's owner; put to the steward. |
| `bss-procurement-vendors-1` | The graph relates renewal-and-exit-advice (Vendor management advice) to Contract support, but the Business Support context map's row 'vendor contracts' joins Sourcing & purchasing advice and Contract support. Graph and context map name different subdomains; changes no stage, owner or outcome; park in the Business Support domain map. |
| `pt-customer-experience-1` | Stage 1 of bss:journey/contract-renewal-renegotiation-termination groups Renewal management (customer contracts) with Renewal and licence tracking (Management Team, corporate contracts) and Team vendor management (team vendors) as one 'Notice of the upcoming decision'; stage 2's advice (bss:capability/renewal-and-exit-advice) is framed for vendors only. The journey reads as one flow but the customer branch has no advice capability. Would change the journey's stage 2 only; reported, not resolved. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-procurement-vendors-1` | What renewal and exit advice is prepared from, and how the team's vendor performance, spend and contract terms reach Vendor management advice | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | No context-map row from Vendor management advice to a Product Team, nor between Vendor management advice and Contract support | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | What the Vendor relationship advisor's approval covers and what follows a refusal | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | Which teams may ask for the advice (the Management Team for vendors it holds, Business Support's own vendors) | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | Whether a vendor can be an individual, which would make inputs and outputs personal data | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | Whether the advice is recorded, where and for how long; the service level | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | Who decides a renewal or exit inside the team (the accountable role or consensus); does not change this capability | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | No context-map row from Customer success & accounts to Sales & customer contracts for renewals and expansions, nor from Pricing & subscriptions or the contract register into Customer success & accounts. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | How far ahead a renewal 'approaches', and the notice a customer is owed; no period and no legal source recorded. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether a price change at renewal is a pricing decision (Price setting) or a negotiated term. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | What follows when a customer changes its mind after the renewal outcome is recorded. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | The Customer success partner reads agreed terms and proposes register changes in other capabilities' tool designs; the graph gives the role no edge to those capabilities. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
