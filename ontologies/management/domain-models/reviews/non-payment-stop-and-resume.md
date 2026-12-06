---
id: mgmt:domain-model/review/non-payment-stop-and-resume
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Stopping and resuming service for non-payment

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/non-payment-stop-and-resume` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-finance-investor-relations-1`, `pt-customer-experience-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | How many times, and when, is a failed payment retried before service stops? | The outcome of the follow-up specification (when follow-up ends unpaid) and stage 2 of mgmt:journey/non-payment-stop-and-resume, whose gap it is |
| `mgmt-finance-investor-relations-1` | When does a subscription that stays stopped for non-payment end and pass to customer off-boarding, and on whose call (Revenue collection & billing operations or the Product Team, which does not act on non-payment)? | Stage 5 of mgmt:journey/non-payment-stop-and-resume and the outcome of the stop specification; may change which capability starts off-boarding |
| `mgmt-finance-investor-relations-1` | How do mgmt:capability/non-payment-service-stop and pt:capability/payment-terms-and-service-suspension divide the work, given the decision that the stop sits wholly in Revenue collection & billing operations? | Stage 3 of the journey and possibly the owner of the stop (whether the Product Team capability keeps 'service suspension' in its scope) |
| `pt-customer-experience-1` | Where does a customer's dispute of a stop for non-payment, or of the charge, go after the Support specialist takes it: back to Revenue collection & billing operations, into the chargeback journey, or to Customer dispute referral? | A specification's outcome (scenario 'A disputed stop is taken by a person' ends at the Support specialist) and possibly the stages of mgmt:journey/non-payment-stop-and-resume and pt:journey/stopped-service-enquiry. |
| `pt-customer-experience-1` | When does an unpaid stopped subscription end and pass to customer off-boarding, and does customer success act on a stopped account? | Stage 5 of mgmt:journey/non-payment-stop-and-resume and stage 3 of pt:journey/stopped-service-enquiry (already raised by earlier runs; repeated because this capability's notice feeds it). |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/revenue-collection-billing-operations | pt:subdomain/devops | The stop and the resumption of a customer's service, applied through the product's embedded billing integration, and the confirmation that they took effect (graph relates_to only) |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/revenue-collection-billing-operations | pt:subdomain/customer-success-accounts | The stopped-service status, which the graph and the Product Team's account health contract place in Customer success & accounts while both context maps land it in Customer support |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/revenue-collection-billing-operations | pt:subdomain/customer-success-accounts | A subscription that stays stopped and passes to customer off-boarding (journey stage 5); already reported in product-succession-or-retirement review notes |
| `pt-customer-experience-1` | pt:subdomain/pricing-subscriptions | pt:subdomain/customer-support | The customer's plan and subscription state (graph edge 'source of the customer's plan and subscription state') |
| `pt-customer-experience-1` | pt:subdomain/customer-support | open (mgmt:subdomain/revenue-collection-billing-operations, the chargeback journey, or Customer dispute referral) | A customer's dispute of a stop for non-payment or of the charge, after the Support specialist takes it |
| `pt-customer-experience-1` | mgmt:subdomain/revenue-collection-billing-operations | pt:subdomain/customer-support | The steps a customer takes to restore service (row exists for the status only, not for restoration steps) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Rules on stopping a subscribed online service for non-payment and on notice to the customer before or when it stops | US federal (FTC) and the customers' states, which are not listed; then Canada (provincial consumer protection) | Regulator guidance and statute (ftc.gov is not on the allow-list; candidate) |
| `mgmt-finance-investor-relations-1` | Rules on retrying a stored card payment (number and spacing of retries) | Card scheme rules, applying in the US and Canada | Card scheme or billing provider documentation (docs.stripe.com on the allow-list) |
| `mgmt-finance-investor-relations-1` | Whether a customer must keep access to its own data while service is stopped | US federal and the customers' states; Canada (PIPEDA); EU would differ if customers go there | Regulator guidance; Business Support Data Management & Security policy |
| `mgmt-finance-investor-relations-1` | Rules on automatic renewal and payment reminders for subscriptions | US states (automatic-renewal laws), which are not listed; Canada provincial | State statutes; regulator guidance |
| `pt-customer-experience-1` | What a customer must be told, and when, before or after a paid subscription service is stopped for non-payment, and what may be said to a customer about an unpaid amount | US federal and the customers' states (not listed); then Canada federal and provinces | regulator guidance and statute text on consumer protection and collection communications |
| `pt-customer-experience-1` | How long a record of a customer's enquiry and the answer may or must be kept | US federal and the states involved (not listed); Canada federal and provincial | privacy and records statutes; Business Support retention schedule |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-finance-investor-relations-1` | The stopped-service status lands in Customer support in both context maps (ontologies/management/domain-models/context-map.md; ontologies/product-team/domain-models/context-map.md), but the Management graph relates mgmt:capability/non-payment-service-stop to pt:subdomain/customer-success-accounts for visibility, and pt:catalog/contract/account-health-monitoring reads the status there. Would change no journey stage or owner; park in the Product Team domain map's open questions. |
| `mgmt-finance-investor-relations-1` | The graph's secondary mode for mgmt:capability/overdue-payment-follow-up has AI answering customers' payment questions, while pt:capability/stopped-service-customer-handling (pt-customer-experience) answers customers who ask about a stop. Where answering a customer about an unpaid fee sits, before and after a stop, is not drawn. Would change no stage; park in the Management domain map's open questions. Needs agreement from pt-customer-experience. |
| `mgmt-finance-investor-relations-1` | pt:capability/payment-terms-and-service-suspension carries 'service suspension' in its slug while the Management and Product Team domain maps (Decisions from review) put stopping and resuming wholly in Revenue collection & billing operations; that capability's own contract says it never stops or resumes service. Raised under for_steward because it may change stage 3. |
| `pt-customer-experience-1` | The graph relates Stopped-service customer handling to Pricing & subscriptions for the plan and subscription state, but neither the Product Team context map nor a decision carries it into Customer support (Go-to-Market to Customer Experience); needs agreement from pt-go-to-market. Would change none of a journey's stages, an owner or a specification's outcome; park in ontologies/product-team/domain-models/domain-map.md. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | What a stop withholds from the customer, including access to its own data while stopped | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Content of the non-payment notice and the channels beside in-app | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether customers are reminded during follow-up, and how | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | What 'resolved' means beside 'paid' for a failed payment | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Limits on AI answers to customers' payment questions and their after-the-fact review | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Which part of the stop is not automated ('mostly automated') | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | What the stopped-service status carries (why, since when, what restores it) and how long it is kept | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | How Customer support reads the stopped-service status (directly or through the embedded billing integration); no cross-domain contract carries the Management row yet. Needs agreement from mgmt-finance-investor-relations. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether a service credit or refund may be considered for an account stopped for non-payment. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | The Support specialist as reviewer of AI answers after the fact is proposed; the graph's mode reason names no reviewer. | ontologies/management/domain-models/domain-map.md (role questions) |
| `pt-customer-experience-1` | Whether the stopped-service status is personal data where the customer is a person: this tool design marks it so, while Account health monitoring's contract marks it 'no'. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | What is kept of a stopped-service enquiry and answer, who may read it and for how long. | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
