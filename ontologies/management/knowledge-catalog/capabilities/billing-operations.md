---
id: mgmt:catalog/capability/billing-operations
status: accepted
steward: mgmt:role/billing-operations-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/billing-operations]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Revenue collection & billing operations; Tax & statutory filings; Decisions from review, "Who decides customer credit and what happens on non-payment?", "Is the standard billing service part of the finance system?"; Responsibilities confirmed in review)
  - ontologies/management/domain-models/context-map.md (section 3, Customers, Billing service provider, Product Teams and Revenue collection & billing operations, Technical Team)
  - ontologies/product-team/domain-models/domain-map.md (Go-to-Market, Pricing & subscriptions)
  - ontologies/product-team/domain-models/journey-map.md (pt:journey/self-service-subscription)
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/subscription-billing-to-cash; mgmt:journey/non-payment-stop-and-resume; mgmt:journey/sanctions-screening; mgmt:journey/service-credit-or-refund-issuance)
  - ontologies/management/knowledge-catalog/glossary.md (Standard billing service; Billing data; Collected payment)
  - pt:catalog/contract/pricing-subscriptions-to-revenue-collection-billing-operations-billing-data
  - pt:catalog/contract/subscription-order-handling
  - pt:catalog/contract/payment-terms-and-service-suspension
  - mgmt:catalog/contract/central-revenue-collection
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 5)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 15)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 3)
---

# Billing operations

Runs invoicing and payment collection for every product through the one standard billing service.

## Where it sits

Revenue collection & billing operations subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Prices, plans and the taking of an order are the Product Team's (Pricing & subscriptions). Other capabilities of this subdomain take what billing leaves: [central revenue collection](central-revenue-collection.md) attributes what is collected to the team that earned it; failed payment follow-up and the non-payment service stop deal with a payment that is not collected; refund and credit issuance issues what a team has decided; [billing service configuration](billing-service-configuration.md) changes what the service is set up to do.

## Roles

- Accountable: Billing operations specialist (`mgmt:role/billing-operations-specialist`).
- Contributing: none named in the graph.
- In `pt:journey/self-service-subscription`, stage 3, the Product Team's Pricing steward and Delivery engineer are named beside the Billing operations specialist.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: invoicing and charging cards or prepayments run on the billing service's rules with no judgement per case. The billing service itself is run through a billing service provider, an external party (context map: "Invoicing, card payments, sales tax").

## Starts when

- A subscription billing date arrives, or a customer buys or tops up a prepayment (trigger of `mgmt:journey/subscription-billing-to-cash`; stage 2, "Billing run and card charge or prepayment draw-down").
- In `pt:journey/self-service-subscription`, stage 3 ("Taking of the order and payment method"): a customer has chosen a published plan and signed up through the product, and the subscription's billing data reaches central billing. What billing operations itself does at this stage is not stated (Open questions 1).

## Ends when

The fee due is invoiced and collected by card on file or drawn from the prepayment, or the payment is found to have failed and is with failed payment follow-up (`mgmt:journey/non-payment-stop-and-resume`, stage 1, "Detection of the failed payment"). The journey's outcome is "the customer has an active subscription on a published plan, paid by card on file or prepayment"; it leads to billing operations and central revenue collection.

## Exceptions

Settled by a map, a decision or a catalog entry:

- Every product is billed through the one standard billing service; a Product Team does not invoice or collect ([policy](../policies/billing-and-collection-through-the-standard-billing-service.md), points 1 and 2).
- There is no customer credit: a fee is paid by card on file or by prepayment, and non-payment stops service (same policy, point 4). The stop itself is another capability.
- Billing sets no price, changes no plan or agreed term and refuses no order (Product Team's cross-domain contract for billing data, Permitted interactions).
- Sales tax on a billed fee is handled by the billing provider (same policy, point 5).
- A first fee the paying customer starts, within the approved offering, by card on file or prepayment, is collected with no person present (Go-to-Market 4 and 5, confirmed by conflict 15). Shared Operations 15 (AI acts with a person where an effect is irreversible or outward) is named here: a person confirms any irreversible or outward effect beyond that first fee, such as a discretionary credit, a refund outside the rule or a write-off. Those sit in other capabilities (refund and credit issuance, supplier payment). The approved offering bounds the first fee, and a start outside the approved offering goes to a person (point 3, confirmed 9 December 2026). The cap on an unattended first fee is the highest first-period price in the approved offering, with no fixed dollar figure; above it a person decides (The Board, P-30, third open register item mgmt3-074, draft; it replaces the optional cap of point 3). The cap is an exception threshold held in billing service configuration, not a second pricing limit.

Not settled; each is an open question:

- What billing operations does when a self-service order and payment method are taken, beside the team's two capabilities (Open questions 1).
- Whether a subscription is active before its first fee is collected (Open questions 2).
- A sign-up that trade screening has not cleared reaches billing (Open questions 3).
- No billing data has arrived for a subscription, or it names a plan the billing service does not hold.
- The billing service provider cannot be reached, or does not complete a run.
- When fees fall due, what an invoice contains, and fees for part of a period (Open questions 5).
- A fee in a currency other than the US dollar (Open questions 7).

## Rules it depends on

- [Billing runs through the one standard billing service and revenue is collected centrally](../policies/billing-and-collection-through-the-standard-billing-service.md) (Management Team, draft; written with this entry).
- [Subscription fees by card on file or prepayment](../../../product-team/knowledge-catalog/policies/subscription-fees-by-card-on-file-or-prepayment.md) (Product Team, draft).
- [Prices and plans within the team pricing limit](../../../product-team/knowledge-catalog/policies/prices-and-plans-within-the-team-pricing-limit.md) (Product Team, draft): prices and plans are the team's; billing applies them.
- [The trade-compliance programme and screening sit in Compliance](../policies/trade-compliance-programme-and-screening-sit-in-compliance.md) (Management Team, draft): the Management journey for screening names billing operations at its stage 2; what billing does there is not recorded.
- Business Support's security and privacy policy for billing data (graph edge to Data Management & Security). No catalog entry; nothing here states what it requires.

## Used by

- `pt:journey/self-service-subscription`, stage 3, "Taking of the order and payment method".
- `mgmt:journey/subscription-billing-to-cash`, stage 2; `mgmt:journey/non-payment-stop-and-resume`, stage 1; `mgmt:journey/service-credit-or-refund-issuance`, stage 3; `mgmt:journey/sanctions-screening`, stage 2.
- `pt:journey/subscription-change`, stage 3; `pt:journey/customer-off-boarding`, stage 4; `pt:journey/billing-integration-change`, stage 5 ("Deployment and check with central billing"); `tech:journey/billing-service-sourcing-and-integration`, stage 1 ("Setting of the billing requirements"). Not examined for this entry.

## Specification

[`../specifications/billing-operations.feature`](../specifications/billing-operations.feature)

## Contract

[`../contracts/billing-operations.md`](../contracts/billing-operations.md) (draft). No cross-domain contract was written: on the row "Product Teams, Revenue collection & billing operations: Billing data from each product's embedded billing" the Product Team owns what is exposed and [its contract exists](../../../product-team/knowledge-catalog/contracts/pricing-subscriptions-to-revenue-collection-billing-operations-billing-data.md); the customer and the billing service provider are external parties.

## Personal data

Yes where a customer is a person, flagged. An invoice and a payment identify the customer who pays. Billing data is held in the standard billing service, in Revenue collection & billing operations. Where a customer's payment details are held (by the billing provider only, or also by Durion) is not recorded anywhere; nothing here assumes Durion holds them.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states a legal, tax or card-scheme rule. See the run notes, evidence needed.

## Open questions

1. What billing operations does in stage 3 of the self-service journey. **Partly settled** (Finance & Investor Relations 5, 7 December 2026): Durion runs billing itself on a bought service (provider stays in-house; the billing service provider is an external party, not a provider hand-over), and Pricing & subscriptions in the Product Team activates subscriptions; this capability runs the invoicing and collection. Whether the first charge is part of taking the order, and which capability confirms that a payment method can be used, is still not stated (the Product Team's contracts still stop on `pt.undecided.payment-terms-split-with-central-billing`).
2. Whether a subscription counts as active before its first fee is collected. The journey's outcome says "active ... paid by card on file or prepayment"; the order-handling contract activates on a payment method being given, not on a payment collected.
3. Whether billing waits for the result of trade screening for a self-service sign-up (gap at stage 2: whether screening is automated in the billing or sign-up flow is not decided; `mgmt:journey/sanctions-screening`, stage 2, names billing operations).
4. How the team's plan set-up and central billing's configuration divide (journey gaps in both teams' maps; the billing service configuration entries of both teams record it).
5. When fees fall due, what an invoice must contain, and how a fee for part of a period is worked out. No source; the plan's rules are the team's.
6. Whether the Product Team sees invoices and collections for its customers from here. The only row out to the team carries the status of service stopped or resumed.
7. Billing in Canadian dollars and Canadian sales taxes, if customers are taken on in Canada: not modelled.
8. Outside rules on invoicing, stored payment methods, renewals and sales tax (US federal and the states involved, which are not listed; then Canada) have no source in the RAG.
