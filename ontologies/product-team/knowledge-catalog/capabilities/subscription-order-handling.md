---
id: pt:catalog/capability/subscription-order-handling
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/subscription-order-handling]
sources:
  - ontologies/product-team/domain-models/domain-map.md (Go-to-Market; Decisions from review, off-boarding, customer credit, credits and refunds)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment
  - pt:catalog/contract/customer-terms-negotiation
---

# Subscription order handling

Takes and activates subscription orders and carries out changes to them, including upgrades, downgrades and cancellations, and ends the subscription when a customer is off-boarded. (Graph description; candidate capability, `props.basis: proposal`.)

## Where it sits

Pricing & subscriptions subdomain, Go-to-Market domain, Product Team. (A subdomain says where the responsibility lives; it does not act.) The agreed order and terms come from Sales & customer contracts; renewal and expansion changes and off-boarding start in Customer success & accounts; the order passes through the embedded billing integration run in DevOps; billing and collection on the active subscription sit in Revenue collection & billing operations (Management Team). By decision, in customer off-boarding "Pricing & subscriptions [is] ending the subscription" (Product Team domain map, Decisions from review, "Which subdomains hold customer off-boarding in each team?").

## Roles

Candidates from the graph; none is agreed.

- Accountable: Pricing steward (`pt:role/pricing-steward`).
- Contributing: Customer success partner (`pt:role/customer-success-partner`): "Renewal and expansion changes and the ending of subscriptions at off-boarding"; Delivery engineer (`pt:role/delivery-engineer`): "Passage of orders through the embedded billing integration"; Retirement coordinator (`pt:role/retirement-coordinator`): "Ending of subscriptions on product retirement".

## How it is done

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: orders, upgrades, downgrades and cancellations follow fixed plan rules in the embedded billing service, with no judgement per case. The plan rules are whatever the team's agreed plans say; none is recorded here.

## Starts when

An order is agreed: a customer contract is signed and recorded (*Winning a customer*, stage 7), or a customer signs up on standard terms (*Self-service sign-up to an active subscription*, stage 3). Later, when a change to a subscription is asked for (an upgrade, a downgrade, a cancellation, a renewal or expansion), or a customer is off-boarded or the product retired.

## Ends when

The subscription is active on the plan and price agreed; or the change asked for has been carried out; or the subscription is ended.

## Exceptions

Settled by a recorded rule or decision:

- No subscription is activated without card on file or prepayment ([policy](../policies/subscription-fees-by-card-on-file-or-prepayment.md)).
- Order handling agrees no terms and sets no price: terms are agreed in [Customer terms negotiation](customer-terms-negotiation.md) and prices and plans are the team's ([Price setting](price-setting.md), [Plan and subscription design](plan-and-subscription-design.md)).
- A service credit or refund on a change or a cancellation is not decided here: Customer success & accounts decides it under the team pricing limit, and Revenue collection & billing operations issues it (Product Team domain map, Decisions from review).

Not settled; each is an open question:

- Telling existing subscribers of a price or plan change and moving them between plans (gap in *Introducing or changing prices and plans*, stage 7).
- A change the plan's rules do not cover.
- An order for a prospect that trade screening has not cleared.

## Rules it depends on

- [Subscription fees are paid by card on file or prepayment](../policies/subscription-fees-by-card-on-file-or-prepayment.md) (Product Team, draft).
- [Prices and plans are set by the team within the team pricing limit](../policies/prices-and-plans-within-the-team-pricing-limit.md) (Product Team, draft): order handling applies the prices and plans, it does not set them.
- Product Team domain map, Decisions from review: off-boarding; service credits and refunds. Recorded; no catalog entry of their own yet.
- No law on cancelling, renewing or changing a subscription is stated here: none is in the RAG (open question 4).

## Used by

- `pt:journey/lead-to-signed-contract` (*Winning a customer*), stage 7, "Activation of the subscription".
- `pt:journey/price-and-plan-change` (*Introducing or changing prices and plans*), stage 7, "Notice and migration of existing subscribers".
- Product Team journey map: self-service sign-up (stage 3); contract amendment (stage 4, "Update of the register and the subscription"); the subscription change journey (stages 1 and 3); renewal (stage 4); account expansion (stage 4); customer off-boarding ("Ending of the subscription"; "Ending of the subscription and billing"); customer-specific setup (stage 5, "Billing set-up for the customer").
- Management journey map: the non-payment journey, stage 1, "Subscription in place in the billing service".

## Specification

[`../specifications/subscription-order-handling.feature`](../specifications/subscription-order-handling.feature)

## Contract

[`../contracts/subscription-order-handling.md`](../contracts/subscription-order-handling.md) (draft)

## Open questions

1. No capability covers telling existing customers about a price or plan change and moving them between plans; what a customer must be told, and when, depends on each contract and on the customer's state or province (journey gap). Whether that work belongs here is undecided.
2. What an "agreed order" is for a self-service customer: how acceptance of standard terms is captured is not set out (journey gap, self-service sign-up, stage 1).
3. No context-map row carries a change or an ending from Customer success & accounts, or a retirement from Product succession & continuity, to Pricing & subscriptions; the graph alone relates them.
4. What law applies to subscription cancellation, automatic renewal and changes of price for existing subscribers (US federal and the customers' states, which are not listed; then Canada and its provinces) is not in the RAG. No rule is stated.
5. Whether an order may be activated before a trade-screening result (Customer screening referral, open question 1).
6. What the team does when a downgrade or cancellation would call for money back: the decision is Customer success & accounts'; how order handling learns of it is not recorded.
7. A subscription names a customer and, for a person, is personal data. No privacy requirement is published to this subdomain.
