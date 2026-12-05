---
id: pt:domain-model/review/self-service-subscription
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Self-service sign-up to an active subscription

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/self-service-subscription` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-finance-investor-relations-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | In self-service sign-up, is the subscription active when a payment method is given, or only when the first fee has been collected by central billing? | The specification outcomes of billing operations and of the Product Team's subscription order handling, and the order of the capabilities in stage 3 of pt:journey/self-service-subscription (a two-way dependency if activation waits on collection) |
| `mgmt-finance-investor-relations-1` | Does central billing wait for the result of trade screening before it bills a self-service sign-up? | Whether billing operations requires sanctions and export screening (stages 2 and 3), and a specification outcome of billing operations |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/compliance | mgmt:subdomain/revenue-collection-billing-operations | The result of trade screening for a customer who signs up by self-service, before the customer is billed (mgmt:journey/sanctions-screening stage 2 names billing operations; the only screening row runs to Product Teams) |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/revenue-collection-billing-operations | pt:subdomain/pricing-subscriptions | Whether a subscription can be billed, and what has been invoiced and collected for a team's customers (the only row out to the team carries the stopped or resumed status) |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/revenue-collection-billing-operations | pt:subdomain/devops | The check with central billing after a change to the product's billing integration (pt:journey/billing-integration-change stage 5) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Rules on storing and charging a customer's card on file and on automatically renewing subscriptions (consent, notice, cancellation) | US federal and the states involved (not listed); then Canada (federal and provincial) | Federal and state consumer-protection regulators (not on the allow-list: candidates); PCI Security Standards Council for card data |
| `mgmt-finance-investor-relations-1` | What 'sales tax is handled by the billing provider' leaves with the seller (registration, liability, filing) and which states' rules apply | US states (not listed); then Canada (GST/HST and provincial sales taxes) | Streamlined Sales Tax Governing Board; state revenue departments (not on the allow-list); canada.ca (CRA); billing provider documentation |
| `mgmt-finance-investor-relations-1` | What a customer invoice or receipt must contain for a subscription sold to consumers and to businesses | US federal and the states involved; then Canada | Regulator or tax-authority guidance |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-finance-investor-relations-1` | Taking the payment method in stage 3 of pt:journey/self-service-subscription: the Product Team's contracts (pt:catalog/contract/payment-terms-and-service-suspension, pt:catalog/contract/subscription-order-handling) set the subscription up for card on file or prepayment and activate it, while the Management domain map puts running billing and collection in Revenue collection & billing operations. Neither says which side confirms the payment method can be used or takes the first charge. Files: ontologies/product-team/knowledge-catalog/contracts/payment-terms-and-service-suspension.md and ontologies/management/domain-models/domain-map.md. Would change a specification's outcome and the stage's order; put to the steward above. |
| `mgmt-finance-investor-relations-1` | Billing data: the Product Team's cross-domain contract treats it as a message out of the team; its own open question 3 asks whether the data crosses at all or sits from the start in the billing service central billing configures (Management domain map: 'its configuration and data sit here'). Would change none of the stages; parked in the Management domain map's open questions. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | How the team's plan set-up and central billing's configuration of the billing service divide (already recorded by both teams' billing service configuration entries). | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Where customers' payment details are held and which security and privacy policy binds billing data; for Business Support's Data Management & Security. | ontologies/business-support/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether a Product Team may read invoices and collections for its own customers from central billing. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Billing in Canadian dollars and Canadian sales taxes if customers are taken on in Canada. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The Product Team's cross-domain contract for billing data says 'Management side: none known to this contract'; mgmt:catalog/contract/billing-operations is now that contract, and central revenue collection also reads the data. | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
