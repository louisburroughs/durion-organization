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
---

# Billing integration operation

Embedding the standard billing service in the product and keeping the integration running. In the journey "Winning a customer" it is what carries a new customer's subscription from the product to the standard billing service when the subscription is activated (stage 7).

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

- A subscription is to be activated for a customer whose contract is signed and recorded (`pt:journey/lead-to-signed-contract`, stage 7).
- A product is about to serve its first customers and the standard billing service is to be embedded (`pt:journey/production-environment-establishment`, stage 5).
- Pricing & subscriptions changes plans or prices, or the standard billing integration has a new release (`pt:journey/billing-integration-change`).
- A subscription is to change or end (`pt:journey/subscription-change`, stage 3), or billing is set up for a new customer's environment (`pt:journey/customer-environment-setup`, stage 5).

## Ends when

- In "Winning a customer": the customer's subscription is in place in the standard billing service through the embedded integration (`mgmt:journey/subscription-billing-to-cash`, stage 1, "Subscription in place in the billing service").
- For a change to the integration: the change the Delivery engineer approved is carried by the integration (outcome of `pt:journey/billing-integration-change`: "The product's billing integration carries the change and central billing receives correct data").

Keeping the integration running has no end while the product is sold.

## Exceptions

Settled by a recorded decision or a domain map:

- **Collecting revenue is not part of it.** "The Management Team collects revenue centrally" (domain map, Pricing & subscriptions).
- **Stopping and resuming service for non-payment is not part of it.** Revenue collection & billing operations "does all of it, including telling the customer"; "The Product Team does not act but can see what has happened to its customers" (Decisions from review).
- **Service credits and refunds are not issued here.** Customer success & accounts decides them; Revenue collection & billing operations issues them through central billing (Decisions from review).

Not settled; each is an open question:

- The standard billing service cannot be reached when a subscription is to be put in place.
- A change to the integration is not approved (rests on the candidate mode only).
- The configuration a change needs sits partly with central billing (gap on stage 3 of `pt:journey/billing-integration-change`).

## Rules it depends on

No catalog rule entry covers this capability yet. Recorded statements it rests on, which this entry does not turn into rules:

- "Billing runs through the standard billing service embedded in the product; the Management Team collects revenue centrally" (Product Team domain map, Pricing & subscriptions).
- "Customers pay subscription fees by card on file or prepayment, so there is no customer credit, and non-payment stops service" (Decisions from review).
- The decision that Revenue collection & billing operations stops and resumes service on non-payment (Decisions from review).
- "The Technical Team runs nothing for the team" (Product Team context map, section 4): the standard billing integration is supplied; the team embeds and runs it.
- Business Support's security and privacy policies are constraints the team accepts as they are (context-map design principle 3). No policy on billing or payment data is written in a catalog (open question 4).

## Used by

Product Team journeys:

| Journey | Stage |
| --- | --- |
| `pt:journey/lead-to-signed-contract`, Winning a customer | 7, Activation of the subscription |
| `pt:journey/price-and-plan-change`, Introducing or changing prices and plans | 6, Configuration in the billing service |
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

1. **What the three capabilities of stage 7 each do.** Subscription order handling, the payment terms capability and this one share "Activation of the subscription". This entry takes the subscription order as coming from Subscription order handling and the integration as carrying it to the standard billing service; no source states the split. For the steward.
2. **What happens when a subscription cannot be put in place** because the standard billing service cannot be reached or refuses the order: whether the customer is served meanwhile, and where the failure is reported. Not recorded.
3. **The split between the team's and central billing's configuration of the billing service** (gap on stage 3 of `pt:journey/billing-integration-change`, stage 6 of `pt:journey/price-and-plan-change` and stage 2 of `mgmt:journey/product-billing-setup`). Needs agreement from `pt-go-to-market` and `mgmt-finance-investor-relations`.
4. **Billing and payment data.** Which facts about a customer and its means of payment pass through the integration, whether any is held in the product, and which security and privacy policy applies, are not recorded. No legal or standards point is stated here: no source is in the RAG for US federal or state law (states not listed), for Canada, or for the payment-card industry's own standards. Needs agreement from `bss-data-management-security`.
5. **Hand-overs with no context-map row ending in DevOps:** plans, prices and subscriptions from Pricing & subscriptions; billing data to Revenue collection & billing operations (the row starts in Pricing & subscriptions); the standard billing integration from the Technical Team (the row ends in Product engineering). No link is invented here.
6. **Which changes to the integration need the role's approval.** The graph's reason has a role approve "each one". Whether taking in a new release of the standard billing integration unchanged counts as a change is not recorded.
7. **Whether the Product Team's view of service stopped for non-payment comes through the integration.** The context map carries that status into Customer support; how it reaches the team is not recorded.
