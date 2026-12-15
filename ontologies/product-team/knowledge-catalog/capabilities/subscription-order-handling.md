---
id: pt:catalog/capability/subscription-order-handling
status: accepted
steward: pt:role/pricing-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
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
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 4)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 5)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 14)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 15)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 15)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 3)
---

# Subscription order handling

Takes and activates subscription orders and carries out changes to them, including upgrades, downgrades and cancellations, and ends the subscription when a customer is off-boarded. (Graph description; candidate capability, `props.basis: proposal`.)

## Where it sits

Pricing & subscriptions subdomain, Go-to-Market domain, Product Team. (A subdomain says where the responsibility lives; it does not act.) The signed contract comes from Sales & customer contracts' register; renewal and expansion changes and off-boarding start in Customer success & accounts; billing and collection on the active subscription sit in Revenue collection & billing operations (Management Team). By decision, this capability activates the subscription and puts it in place in the billing service; Billing integration operation (DevOps) only keeps the embedded integration running (steward survey, Go-to-Market 3). Billing and collection are Durion's own work on a bought billing service (Go-to-Market 4). By decision, in customer off-boarding "Pricing & subscriptions [is] ending the subscription" (Product Team domain map, Decisions from review, "Which subdomains hold customer off-boarding in each team?").

## Roles

- Accountable: Pricing steward (`pt:role/pricing-steward`).
- Contributing: Customer success partner (`pt:role/customer-success-partner`): "Renewal and expansion changes and the ending of subscriptions at off-boarding"; Delivery engineer (`pt:role/delivery-engineer`): "Passage of orders through the embedded billing integration"; Retirement coordinator (`pt:role/retirement-coordinator`): "Ending of subscriptions on product retirement".
- A self-service order, and its first fee by card or prepayment, run with no person from Durion present (steward survey, Go-to-Market 4), within the approved offering (price, plan and self-service first fee) and under Management decision SO 15 (conflict 15): a person confirms any irreversible or outward effect beyond it, such as a refund, a write-off or a charge outside the plan. No separate cap is required: the approved offering bounds the first fee, and a start outside the approved offering goes to a person. If the owner of billing sets a cap (one optional value in `mgmt:capability/billing-service-configuration`), a person confirms any charge above it; it is an exception threshold, not a second pricing limit. No figure is recorded (open points, point 3). Policy content set by The Board (third open register P-30, mgmt3-074, draft): there is no fixed dollar cap; the cap is the highest first-period price in the approved offering, and above that a person decides.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic. Provider: in-house, on a bought billing service (steward survey, Go-to-Market 4). Reason given in the graph: orders, upgrades, downgrades and cancellations follow fixed plan rules in the embedded billing service, with no judgement per case. The plan rules are whatever the team's agreed plans say; none is recorded here.

## Starts when

An order is taken on a signed contract with a confirmed entry in the customer contract register (*Winning a customer*, stage 7; steward survey, Go-to-Market 3), or a customer signs up on standard terms (*Self-service sign-up to an active subscription*, stage 3). Later, when a change to a subscription is asked for (a self-service upgrade within the plan's rules, a downgrade, a cancellation, a renewal or a negotiated expansion), when Customer success & accounts moves an existing customer to a changed price or plan at renewal, or when a customer is off-boarded or the product retired.

## Ends when

The subscription is active on the plan and price agreed and in place in the billing service; or the order is taken and not active because activation failed, and Customer success & accounts has been told; or the change asked for has been carried out; or the subscription is ended.

## Exceptions

Settled by a recorded rule or decision:

- No subscription is activated without card on file or prepayment ([policy](../policies/subscription-fees-by-card-on-file-or-prepayment.md)); activation waits until the payment method is usable (steward survey, Go-to-Market 3).
- An order is taken only on a signed contract in the register; payment terms are set after the order is taken (steward survey, Go-to-Market 3).
- A failed activation leaves the order taken and not active; the customer is still won, and Customer success & accounts is told (steward survey, Go-to-Market 3).
- No subscription is activated, and no self-service sign-up is billed, until the customer's trade-screening result is clear (steward survey, Go-to-Market 2).
- Order handling agrees no terms and sets no price: terms are agreed in [Customer terms negotiation](customer-terms-negotiation.md) and prices and plans are the team's ([Price setting](price-setting.md), [Plan and subscription design](plan-and-subscription-design.md)). The plans and prices it orders on are configured in the billing service by Revenue collection & billing operations (steward survey, Go-to-Market 5).
- A changed price or plan does not move existing customers at once: they keep their terms until renewal, they are told and moved at renewal from Customer success & accounts, and this capability makes the subscription change (steward survey, Go-to-Market 14).
- A self-service upgrade within the plan's rules comes straight here; a negotiated expansion comes through Sales & customer contracts as one request with any renewal, and the subscription changes only once its setup is agreed (steward survey, Go-to-Market 15).
- A service credit or refund on a change or a cancellation is not decided here: it is decided in Customer success & accounts under the team pricing limit and issued in Revenue collection & billing operations (Product Team domain map, Decisions from review).
- A change the plan's rules do not cover is declined (`pt.declined.subscription-change-outside-plan-rules`): the subscription is unchanged, and the request is referred to [Customer terms negotiation](customer-terms-negotiation.md) as a contract change (third open register pt3-048, 10 December 2026).

## Rules it depends on

- [Subscription fees are paid by card on file or prepayment](../policies/subscription-fees-by-card-on-file-or-prepayment.md) (Product Team, draft).
- [Prices and plans are set by the team within the team pricing limit](../policies/prices-and-plans-within-the-team-pricing-limit.md) (Product Team, draft): order handling applies the prices and plans, it does not set them.
- Product Team domain map, Decisions from review: off-boarding; service credits and refunds. Recorded; no catalog entry of their own yet.
- Product Team steward-survey decisions, Go-to-Market 2, 3, 4, 5, 14 and 15. Recorded; no catalog rule of their own yet.
- No law on cancelling, renewing or changing a subscription is stated here: none is in the RAG (open question 4).

## Used by

- `pt:journey/lead-to-signed-contract` (*Winning a customer*), stage 7, "Activation of the subscription".
- `pt:journey/price-and-plan-change` (*Introducing or changing prices and plans*), stage 7, "Notice and migration of existing subscribers": the subscription change at renewal.
- Product Team journey map: self-service sign-up (stage 3); contract amendment (stage 4, "Update of the register and the subscription"); the subscription change journey (stages 1 and 3); renewal (stage 4); account expansion (stage 4); customer off-boarding ("Ending of the subscription"; "Ending of the subscription and billing"); customer-specific setup (stage 5, "Billing set-up for the customer").
- Management journey map: the non-payment journey, stage 1, "Subscription in place in the billing service".

## Specification

[`../specifications/subscription-order-handling.feature`](../specifications/subscription-order-handling.feature)

## Contract

[`../contracts/subscription-order-handling.md`](../contracts/subscription-order-handling.md) (draft)

## Open questions

1. Settled (steward survey, Go-to-Market 14): existing customers keep their terms until renewal; they are told and moved at renewal from Customer success & accounts; this capability makes the subscription change. What a customer must be told, and when, still depends on each contract and on the customer's state or province.
2. What an "agreed order" is for a self-service customer: how acceptance of standard terms is captured is not set out (journey gap, self-service sign-up, stage 1).
3. Settled in part (third open register pt3-048, 10 December 2026): the Customer success & accounts to Pricing & subscriptions row is widened to "A change or ending of a subscription asked for by the customer, or at off-boarding; moving an existing customer at renewal", which carries the changes, the endings at off-boarding and the moves at renewal (Go-to-Market 14 and 15). Settled (fourth open register pt4-042, 11 December 2026): at a retirement, the off-boarding row and that row together carry each subscription's end. Still open: no row carries a hand-over or transfer of subscriptions to another team from Product succession & continuity (`pt.undecided.subscription-change-handover-not-agreed`, narrowed to that case).
4. What law applies to subscription cancellation, automatic renewal and changes of price for existing subscribers (US federal and the customers' states, which are not listed; then Canada and its provinces) is not in the RAG. No rule is stated.
5. Settled (steward survey, Go-to-Market 2): no order is activated before a clear trade-screening result.
6. What the team does when a downgrade or cancellation would call for money back: the decision is Customer success & accounts'; how order handling learns of it is not recorded.
7. A subscription names a customer and, for a person, is personal data. No privacy requirement is published to this subdomain.
8. Settled (Go-to-Market 3): a failed activation goes from Pricing & subscriptions to Customer success & accounts on the context-map row "A failed activation after signature".
