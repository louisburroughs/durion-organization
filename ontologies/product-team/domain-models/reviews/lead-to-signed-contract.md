---
id: pt:domain-model/review/lead-to-signed-contract
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Winning a customer

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/lead-to-signed-contract` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-risk-compliance-1`, `pt-go-to-market-1`, `pt-go-to-market-2`, `pt-product-development-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-risk-compliance-1` | Does a screening result of blocked bind the referring team (a legal obligation it must accept as it is), and may a team go on negotiating while a match awaits a decision? | The specification's outcome for a blocked party and a pending match, and whether customer terms negotiation requires the screening result (stage order 2 to 3 of pt:journey/lead-to-signed-contract). |
| `mgmt-risk-compliance-1` | Which Product Team subdomain is the other end of the trade-compliance row for screening a customer: Product engineering (Product Team context map) or Sales & customer contracts (both graphs)? | The cross-domain contract's other end and who receives the screening result; possibly a second context-map row. |
| `pt-go-to-market-1` | Is a trade-screening result a condition of agreeing terms, of signing, or of activating a subscription? The graph's mode reason says terms are blocked until cleared; no decision says so. | The specification outcomes of Customer screening referral, Customer terms negotiation and Subscription order handling, and the order of stages 2, 3 and 7 of Winning a customer. |
| `pt-go-to-market-1` | What does the team do on an adverse screening result, and who decides: the Account executive, the team by consensus, or Compliance? | A specification outcome of Customer screening referral, and possibly a new stage or capability. |
| `pt-go-to-market-1` | Does Subscription payment terms keep any part in stopped service, or is it only the setting-up of card on file or prepayment (with the status read elsewhere)? The Management journey map records the gap. | The capability's scope and possibly its owner; stage 3 of the Management non-payment journey. |
| `pt-go-to-market-1` | What starts the new account handover: a won opportunity, a signed contract, a confirmed register entry or an active subscription? | The preconditions and first scenario of New account handover, and the order of stages 6 to 8. |
| `pt-go-to-market-2` | Does telling existing subscribers of a price or plan change, and moving them between plans, belong to Subscription order handling, to Customer success & accounts, or to a new capability? The journey map records that no capability covers it. | Stage 7 of Introducing or changing prices and plans (its capabilities and owner) and a specification outcome of Subscription order handling. |
| `pt-go-to-market-2` | Must a signed contract be in the register, and a screening result back, before a subscription is activated, or is the order of stages 2, 6 and 7 only the usual one? | The preconditions and first scenario of Subscription order handling. |
| `pt-product-development-1` | In stage 7 of Winning a customer, does Billing integration operation put the subscription in place in the standard billing service on an order from Subscription order handling, or does Subscription order handling do that itself while this capability only keeps the integration running? | The specification's first scenario and contract guarantee 1 (they would move to Subscription order handling), and the requires edge between the two capabilities. |
| `pt-product-development-1` | What happens when a subscription cannot be put in place because the standard billing service cannot be reached or does not confirm it: is the customer served meanwhile, and where is the failure reported? | Adds a scenario to the specification and changes guarantee 1 and the provider-unavailable error row. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-risk-compliance-1` | mgmt:subdomain/procurement | mgmt:subdomain/compliance | A vendor proposed for the corporation, to be screened; the screening result back (graph edge only) |
| `mgmt-risk-compliance-1` | mgmt:subdomain/revenue-collection-billing-operations | mgmt:subdomain/compliance | Customer billing records screening may draw on (graph edge only) |
| `mgmt-risk-compliance-1` | bss:subdomain/regulatory-compliance-advisory | mgmt:subdomain/compliance | Trade-compliance advice on a match (also reported by Business Support's trade compliance advice contract) |
| `mgmt-risk-compliance-1` | pt:subdomain/sales-customer-contracts | mgmt:subdomain/compliance | A prospective customer referred for screening, and the result back: the Product Team context map places the trade-compliance row in Product engineering, not Sales & customer contracts |
| `mgmt-risk-compliance-1` | pt:subdomain/purchasing-outside-services | mgmt:subdomain/compliance | A team's own vendor to be screened (gap in bss:journey/vendor-selection-advice stage 5) |
| `pt-go-to-market-1` | pt:subdomain/sales-customer-contracts | mgmt:subdomain/compliance | A prospective customer's details for trade screening, and the screening result back. The Product Team context map lands 'Trade-compliance programme and screening' in Product engineering. |
| `pt-go-to-market-1` | pt:subdomain/sales-customer-contracts | pt:subdomain/customer-onboarding-education | The new account and its agreed terms, for onboarding (graph relation and journey stage 8 only). |
| `pt-go-to-market-1` | mgmt:subdomain/revenue-collection-billing-operations | pt:subdomain/customer-success-accounts | Status of service stopped or resumed for non-payment (the row lands in Customer support only; the graph also relates Customer success & accounts). |
| `pt-go-to-market-1` | mgmt:subdomain/revenue-collection-billing-operations | pt:subdomain/pricing-subscriptions | Status of service stopped or resumed for non-payment, which Subscription payment terms shows to the team. |
| `pt-go-to-market-2` | pt:subdomain/customer-success-accounts | pt:subdomain/pricing-subscriptions | Renewal and expansion changes to a subscription, and the off-boarding in which the subscription is ended (graph relation only). |
| `pt-go-to-market-2` | pt:subdomain/product-succession-continuity | pt:subdomain/pricing-subscriptions | Ending of subscriptions on product retirement (the Retirement coordinator's contributing role only). |
| `pt-go-to-market-2` | pt:subdomain/pricing-subscriptions | pt:subdomain/customer-success-accounts | The state of a customer's subscription, for account work. |
| `pt-product-development-1` | pt:subdomain/pricing-subscriptions | pt:subdomain/devops | Plans, prices and the subscription order to be put in place in the standard billing service (graph edge only; crosses Go-to-Market to Product Development) |
| `pt-product-development-1` | pt:subdomain/devops | mgmt:subdomain/revenue-collection-billing-operations | Billing data from the product's embedded billing (the context-map row 'billing data' starts in Pricing & subscriptions, not DevOps) |
| `pt-product-development-1` | tech:subdomain/reusable-frameworks-components | pt:subdomain/devops | The standard billing integration (the context-map row 'frameworks, standard billing integration' ends in Product engineering; same domain as DevOps) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-risk-compliance-1` | Which sanctions programmes and lists bind a Delaware corporation and its dealings with customers and vendors, and what must be done on a true match (blocking, rejecting, reporting, licences) | US federal | Regulator: ofac.treasury.gov; www.law.cornell.edu (CFR) |
| `mgmt-risk-compliance-1` | Export controls on software (including encryption) and the restricted-party lists to be screened against | US federal | Regulator: www.bis.gov; www.law.cornell.edu (CFR) |
| `mgmt-risk-compliance-1` | Sanctions and export-control rules that would apply to selling to customers in Canada, and where they differ from the US rules | Canada federal | Government of Canada sources; not on the research allow-list, so a candidate for it |
| `mgmt-risk-compliance-1` | Record-keeping periods for screening records and decisions on a match | US federal; Canada federal | Regulator guidance (ofac.treasury.gov, www.bis.gov) |
| `mgmt-risk-compliance-1` | Privacy rules that cover personal data in a screening record | US states involved (not listed); Canada federal | Regulator: www.ftc.gov, cppa.ca.gov, www.priv.gc.ca; Business Support's privacy policy once written |
| `pt-go-to-market-1` | What a seller may keep about a prospect and its contact person, and how a prospect may be contacted for marketing (consent, opt-out, commercial messages) | US federal and the states involved (not listed); then Canada federal and provinces | regulator guidance and statute text (for example from www.ftc.gov for the US) |
| `pt-go-to-market-1` | What sanctions and export-control law requires a seller to check about a customer before dealing with it, and which details must be collected | US federal; then Canada federal | regulator publications (ofac.treasury.gov for US sanctions; the Canadian sanctions regulator, a candidate for the allow-list) |
| `pt-go-to-market-1` | Rules on taking and keeping a customer's payment card, on automatically renewing subscriptions and on stopping a paid service for non-payment | US federal and the customers' states (not listed); then Canada federal and provinces | regulator guidance and statute text; the card industry's security standard (a standard, not law; candidate for the allow-list) |
| `pt-go-to-market-2` | Rules on cancelling a subscription, on automatic renewal and on changing the price or plan of an existing subscriber, including any notice a customer must be given | US federal and the customers' states (not listed); then Canada federal and provinces | regulator guidance and statute text (for example from www.ftc.gov for the US) |
| `pt-go-to-market-2` | Sales tax or other tax facts a subscription order must carry | US states (not listed); then Canada federal and provinces | tax authority publications |
| `pt-product-development-1` | What rules apply to facts about a customer's means of payment (card on file) that pass through or are held by a product's embedded billing integration. | US federal and the states involved (not listed); Canada federal and provincial | Regulator guidance on payment and consumer data; the payment-card industry's own security standard (a candidate source, not on the allow-list) |
| `pt-product-development-1` | What privacy rules apply to billing data about an individual customer or payer that crosses from a product to central billing. | US federal and the states involved (not listed); Canada federal and provincial | Privacy regulator sources; Business Support's published privacy requirements once written |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-risk-compliance-1` | ontologies/product-team/domain-models/context-map.md places the row 'Trade-compliance programme and screening from the Management Team; the product's classification back' in Product engineering; ontologies/management/knowledge-graph/graph.yaml and ontologies/product-team/knowledge-graph/graph.yaml place the customers to be screened and the action on the result in Sales & customer contracts. Its answer changes the cross-domain contract's other end (a specification's outcome recipient), not a capability's owner. |
| `mgmt-risk-compliance-1` | The Product Team journey map (Winning a customer, stage 2) lists Trade compliance advice in the screening stage; Business Support's contract says advice screens nobody and decides nothing. Consistent with this contract (guarantee 5); no change needed, noted so that the stage is not read as advice deciding the result. |
| `pt-go-to-market-1` | Trade screening link: ontologies/management/domain-models/context-map.md has 'Product Teams / Compliance / Trade-compliance programme and screening out; each product's classification back'; ontologies/product-team/domain-models/context-map.md lands that row in Product engineering. The graph puts the customer referral in Sales & customer contracts. Would change: nothing in the journey's stages; it decides whether a cross-domain contract can be written for the referral. |
| `pt-go-to-market-1` | Stopped-service status: the Product Team context map lands the Management row in Customer support; the graph relates pt:capability/payment-terms-and-service-suspension (Pricing & subscriptions) to Customer support and Customer success & accounts for the same visibility, and the Management journey map records the capability as misplaced. Would change: the capability's owner or scope. |
| `pt-go-to-market-2` | Billing data link: ontologies/product-team/domain-models/context-map.md reads 'Pricing & subscriptions / billing data / Out to the Management Team'; ontologies/management/domain-models/context-map.md reads 'Product Teams / Revenue collection & billing operations / Billing data from each product's embedded billing / Into the Management Team'. Wording differs and no Product Team subdomain is named on the Management side. Would change: none of the journey's stages; park in the Management domain map. |
| `pt-product-development-1` | The context maps put the Product Team end of 'billing data' in Pricing & subscriptions (ontologies/product-team/domain-models/context-map.md) and word it 'Billing data from each product's embedded billing' (ontologies/management/domain-models/context-map.md), while the domain map puts the embedded billing integration in DevOps and the graph relates this DevOps capability to Revenue collection & billing operations. Not resolved here. Its answer would change which subdomain writes the cross-domain contract, not a journey's stages or this specification's outcome. |
| `pt-product-development-1` | The Technical Team's row 'frameworks, standard billing integration' ends in Product engineering (both teams' context maps), while the graph has DevOps's Billing integration operation take the integration from Reusable frameworks & components. Same domain on the Product Team side, so it changes none of stages, owner or outcome; park in the Product Team domain map. |

## Found while applying the notes

- edge clash (pt-product-development-1): pt:capability/billing-integration-operation requires pt:capability/subscription-order-handling, but the graph holds the reverse as requires, which gives the other order; not added
- edge clash (pt-product-development-1): pt:capability/billing-integration-operation parallel_with pt:capability/payment-terms-and-service-suspension, but the graph holds the reverse as requires, which gives the other order; not added

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-risk-compliance-1` | What the trade-compliance programme covers (restrictions, lists, parties, transactions) is not recorded; the programme capability has no entry. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | What must follow a true match, rescreening on a list change and a live subscription on a match are not modelled. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Whether self-service sign-ups are screened automatically in the sign-up or billing flow. | ontologies/product-team/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Where a screening record is held, for how long and under which privacy rules; needs agreement from bss-data-management-security. | ontologies/business-support/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | The new policy mgmt:catalog/policy/trade-compliance-programme-and-screening-sit-in-compliance restates a Decisions from review row; it needs a Rule node and governed_by edges if adopted. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | The events name pt:subdomain/product-engineering as counterpart, following the Product Team context map; no consuming side exists yet. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | Lead scoring rules and what makes interest a lead are not recorded. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | No privacy requirement is published to Marketing or Sales & customer contracts; the only privacy row into the Product Team lands in Knowledge acquisition & practitioner research. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | Whether the new account handover also goes to Customer onboarding & education (needs agreement from pt-customer-experience). | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | The approver after the effect for New account handover is the Customer success partner (graph mode reason), not the accountable Account executive. | ontologies/management/domain-models/domain-map.md |
| `pt-go-to-market-1` | The capability id payment-terms-and-service-suspension no longer matches its label 'Subscription payment terms'; ids are stable. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | pt.provider-unavailable.billing-service-not-reachable is also used by the contracts of Subscription order handling (run pt-go-to-market-2 of this journey) and Billing service configuration (journey price-and-plan-change); it is one code and is listed in those notes too so each batch can stand alone. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | The policy subscription-fees-by-card-on-file-or-prepayment was written from two Decisions from review rows; it is the Product Team's side, and the Management Team may want the mirror for Revenue collection & billing operations. | ontologies/management/domain-models/domain-map.md |
| `pt-go-to-market-2` | The two context maps word the billing-data link differently and the Management map names no Product Team subdomain; the cross-domain contract quotes both. | ontologies/management/domain-models/domain-map.md |
| `pt-go-to-market-2` | What billing data holds is not defined, and whether it crosses from the team at all depends on the undrawn split between the team's and central billing's configuration of the billing service. | ontologies/management/domain-models/domain-map.md |
| `pt-go-to-market-2` | The codes pt.not-ready.payment-method-not-given and pt.provider-unavailable.billing-service-not-reachable used by this contract are defined in the notes of run pt-go-to-market-1 of this journey. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-2` | The edge 'subscription-order-handling requires billing-service-configuration' is reported with pt:journey/price-and-plan-change (run pt-go-to-market-1 there); this capability's second plan block (b7/12, pt-go-to-market-2) lists only Usage analysis, so the capability was written once, in this run. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-2` | The plan's rules for changes and cancellations are not recorded anywhere. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | The split between the team's and central billing's configuration of the billing service (gaps on pt:journey/billing-integration-change stage 3, pt:journey/price-and-plan-change stage 6, mgmt:journey/product-billing-setup stage 2). Needs agreement from pt-go-to-market and mgmt-finance-investor-relations. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | Which changes to the integration need the Delivery engineer's approval; in particular a new release of the standard billing integration taken in unchanged. The tool design carries approval blocks although the primary mode is deterministic. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | Which facts about a customer and its means of payment pass through the integration, whether any is held in the product, and which security and privacy policy applies. Needs agreement from bss-data-management-security. | ontologies/business-support/domain-models/domain-map.md |
| `pt-product-development-1` | How the Product Team's view of service stopped or resumed for non-payment reaches the team (the context-map row ends in Customer support); whether it comes through the integration is not recorded. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | The journey map labels the stage 7 capability 'Subscription payment terms'; the plan and graph id is pt:capability/payment-terms-and-service-suspension. The decision that Revenue collection & billing operations stops and resumes service may bear on that capability's name and scope (pt-go-to-market's side). | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
