---
id: pt:catalog/capability/billing-integration-operation
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/billing-integration-operation]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 20)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 5)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 15)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 5)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-30)
---

# Billing integration operation

Embedding the standard billing service in the product and keeping the integration running. Billing is Durion's own work with the one standard billing service the Technical Team sources, a bought product, embedded here, with revenue collected centrally (Product Evolution 20; Coaching & Advice 15). Revenue collection & billing operations carries out a non-payment stop in the billing service; this capability applies it in the product. In the journey "Winning a customer" (stage 7) it only keeps the integration running: Subscription order handling, in Pricing & subscriptions, activates the subscription and puts it in place in the standard billing service (Go-to-Market 3). When Revenue collection & billing operations sets a stop or a resumption of a customer's service, the integration applies it automatically and reports back (Finance & Investor Relations 5).

This is a candidate capability (`props.status: candidate`, `basis: map` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **DevOps**, in the Product Team's **Product Development** domain (`pt:subdomain/devops`). The domain map gives the subdomain "Deploying and running the product in production, including its pipelines and embedded billing integration".

The graph relates the capability to three other subdomains:

- **Pricing & subscriptions** (Product Team, Go-to-Market): source of plans, prices and subscriptions. The domain map says there: "Billing runs through the standard billing service embedded in the product; the Management Team collects revenue centrally." No context-map row carries plans, prices or subscriptions to DevOps (open question 5).
- **Reusable frameworks & components** (Technical Team): source of the standard billing integration. The context-map row "frameworks, standard billing integration" ends in Product engineering, not DevOps; the two are in one domain, which shares a model ("Release, environment, incident").
- **Revenue collection & billing operations** (Management Team): collection of revenue from billing data; stopping and resuming of service on non-payment. The context-map row "billing data" (out to the Management Team) starts in Pricing & subscriptions, not DevOps; the Management context map words it "Billing data from each product's embedded billing" (open question 5).

The **Billing service provider** is an external party the context map connects to Pricing & subscriptions ("subscriptions, invoices", two-way) and, in the Management context map, to Revenue collection & billing operations. No row connects it to DevOps.

## Roles

All roles are candidates from the graph. None is agreed.

- **Accountable:** Delivery engineer (`pt:role/delivery-engineer`).
- **Contributing:** Product engineer (`pt:role/product-engineer`): embedding of the standard billing integration in the product code.
- **Named on the journey stage, without a graph edge to the capability:** Pricing steward (`pt:role/pricing-steward`), "Winning a customer", stage 7.

## How it is done

Candidate, from the graph:

- **Mode:** deterministic, with AI-led and human-approved as the secondary mode.
- **Provider:** in-house.
- **Reason given in the graph:** "The integration runs as code once embedded; changes touch customers' money, so a role approves each one."

## Starts when

Drawn from the journeys that use the capability (candidates):

- A subscription is to be activated for a customer whose contract is signed and recorded (`pt:journey/lead-to-signed-contract`, stage 7): the integration must be running for Subscription order handling to put the subscription in place.
- Revenue collection & billing operations sets a stop or a resumption of a customer's service (Finance & Investor Relations 5).
- A product is about to serve its first customers and the standard billing service is to be embedded (`pt:journey/production-environment-establishment`, stage 5).
- Pricing & subscriptions changes plans or prices, or the standard billing integration has a new release (`pt:journey/billing-integration-change`).
- A subscription is to change or end (`pt:journey/subscription-change`, stage 3), or billing is set up for a new customer's environment (`pt:journey/customer-environment-setup`, stage 5).

## Ends when

- In "Winning a customer": the integration is running, so that Subscription order handling can put the customer's subscription in place in the standard billing service (`mgmt:journey/subscription-billing-to-cash`, stage 1, "Subscription in place in the billing service").
- For a stop or a resumption: the integration has applied it and reported back to Revenue collection & billing operations.
- For a change to the integration: the change the Delivery engineer approved is carried by the integration (outcome of `pt:journey/billing-integration-change`: "The product's billing integration carries the change and central billing receives correct data").

Keeping the integration running has no end while the product is sold.

## Exceptions

Settled by a recorded decision or a domain map:

- **Collecting revenue is not part of it.** "The Management Team collects revenue centrally" (domain map, Pricing & subscriptions).
- **Deciding to stop or resume service for non-payment is not part of it.** Revenue collection & billing operations sets the stop or the resumption and tells the customer; the product's billing integration applies it automatically and reports back, and no Product Team role decides it (Finance & Investor Relations 5; Decisions from review).
- **Activating a subscription and putting it in place in the billing service are not part of it.** Subscription order handling does both, once a payment method is usable (Go-to-Market 3).
- **Service credits and refunds are not issued here.** Customer success & accounts decides them; Revenue collection & billing operations issues them through central billing (Decisions from review).
- **Prices and plans are not configured here.** The team agrees and publishes them in Pricing & subscriptions and hands them over; Revenue collection & billing operations configures them in the billing service as a service, without re-checking the price (Go-to-Market 5). This capability changes only how the product is connected to the billing service.
- **A resumption still pending 4 hours after payment is confirmed is not timed here.** The resumption is applied at once and reported back; Revenue collection & billing operations counts P-33's 4 hours (draft, needs evidence) and raises the incident if the cause is on the product side, and the team then handles it in Incident response like any other incident (fourth open register, pt4-058 (b); contract guarantee 6).
- **No payment card data is held in the product.** Card data stays with the third-party billing provider; at most a provider token, the last four digits and the card type, only where a report needs them (P-19, fourth open register; contract guarantee 7).

Not settled; each is an open question:

- A change to the integration is not approved (rests on the candidate mode only).

## Rules it depends on

No catalog rule entry covers this capability yet. Recorded statements it rests on, which this entry does not turn into rules:

- "Billing runs through the standard billing service embedded in the product; the Management Team collects revenue centrally" (Product Team domain map, Pricing & subscriptions).
- "Customers pay subscription fees by card on file or prepayment, so there is no customer credit, and non-payment stops service" (Decisions from review).
- The decision that Revenue collection & billing operations stops and resumes service on non-payment (Decisions from review).
- "The Technical Team runs nothing for the team" (Product Team context map, section 4): the standard billing integration is supplied; the team embeds and runs it.
- Business Support's security and privacy policies are constraints the team accepts as they are (context-map design principle 3). P-19 (The Board, 11 December 2026: Durion holds no payment card data) is draft rule text for those policies; no catalog policy entry holds it yet (open question 4).

## Used by

Product Team journeys:

| Journey | Stage |
| --- | --- |
| `pt:journey/lead-to-signed-contract`, Winning a customer | 7, Activation of the subscription |
| `pt:journey/subscription-change`, Changing or ending a subscription | 3, Change in the billing service |
| `pt:journey/customer-environment-setup`, Preparing a new customer's environment | 5, Billing set-up for the customer |
| `pt:journey/billing-integration-change`, Changing the embedded billing integration | 3, Configuration and change of the integration |
| `pt:journey/production-environment-establishment`, Establishing the product's production environment | 5, Embedding of the standard billing service |

Other teams' journeys (from their graphs; not examined for this draft):

| Journey | Stage |
| --- | --- |
| `mgmt:journey/subscription-billing-to-cash`, Billing subscriptions and collecting revenue | 1, Subscription in place in the billing service |
| `mgmt:journey/product-billing-setup`, Setting up a product or plan in central billing | 3, Integration of billing in the product |
| `mgmt:journey/shared-vendor-contracting`, Contracting a vendor every product depends on | 6, Operational set-up |
| `tech:journey/billing-service-sourcing-and-integration` | 7 |

## Specification

[`../specifications/billing-integration-operation.feature`](../specifications/billing-integration-operation.feature)

## Contract

[`../contracts/billing-integration-operation.md`](../contracts/billing-integration-operation.md) (draft)

## Open questions

1. **What the three capabilities of stage 7 each do.** Settled (Go-to-Market 3): Subscription order handling activates the subscription and puts it in place; this capability only keeps the integration running. The graph's `requires` edge from this capability to Subscription order handling no longer matches and is listed for the graph.
2. **What happens when a subscription cannot be put in place** is now Subscription order handling's: a failed activation leaves the order taken and not active (Go-to-Market 3).
3. **The split between the team's and central billing's configuration of the billing service.** Settled by Go-to-Market 5 (open register 2, confirmation 16): prices and plans are configured by Revenue collection & billing operations from the team's hand-over; this capability keeps the product's connection. Stage 6 of `pt:journey/price-and-plan-change` no longer uses this capability (Q-138; The Board, 10 December 2026, C-30 item 2); `pt-go-to-market`'s Proposal to drop the Delivery engineer from that stage and rename it stays open.
4. **Billing and payment data.** Which facts about a customer and its means of payment pass through the integration, whether any is held in the product, and which security and privacy policy applies, are not recorded. No legal or standards point is stated here: no source is in the RAG for US federal or state law (states not listed), for Canada, or for the payment-card industry's own standards. Needs agreement from `bss-data-management-security`.
5. **Hand-overs with no context-map row ending in DevOps:** plans, prices and subscriptions from Pricing & subscriptions; billing data to Revenue collection & billing operations (the row starts in Pricing & subscriptions); the standard billing integration from the Technical Team (the row ends in Product engineering). No link is invented here.
6. **Which changes to the integration need the role's approval.** The graph's reason has a role approve "each one". Whether taking in a new release of the standard billing integration unchanged counts as a change is not recorded.
7. **Whether the Product Team's view of service stopped for non-payment comes through the integration.** The integration applies the stop and reports back to Revenue collection & billing operations (Finance & Investor Relations 5); whether the same report reaches the team's Customer support is not recorded.
