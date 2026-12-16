---
id: pt:catalog/contract/subscription-order-handling
status: accepted
steward: pt:role/pricing-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/subscription-order-handling
graph_nodes: [pt:capability/subscription-order-handling]
sources:
  - pt:catalog/capability/subscription-order-handling
  - pt:catalog/specification/subscription-order-handling
  - pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment
  - pt:catalog/contract/payment-terms-and-service-suspension
  - pt:catalog/contract/customer-terms-negotiation
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 4)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 5)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 14)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 15)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 15)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 3)
  - pt:catalog/contract/customer-off-boarding
  - pt:catalog/contract/product-retirement-execution
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-042, pt4-048)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 6)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-048)
  - ontologies/management/domain-models/reviews/open-register-3/BOARD-ANSWERS.md (P-30, P-34, P-35, P-36)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (pt5-063)
---

# Subscription order handling: capability contract

Promises a customer that an order taken on a signed contract becomes an active subscription on the plan and price agreed, in place in the billing service, once a payment method is usable and its trade-screening result is clear; that a failed activation leaves the order taken and the customer still won; and that later changes follow the plan's rules, with existing customers keeping their terms until renewal. Promises the team and the corporation that order handling sets no price, agrees no term, decides no refund and activates nothing without card on file or prepayment. It states no law. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The signed contract in the register | Which customer, which plan, on what agreed terms, from a confirmed register entry | Sales & customer contracts (Customer contract register); *Proposed:* for self-service, external party: customers | *Proposed:* Open: yes where the customer is a person or a contact person is named | to take the order |
| The plans and prices as configured in the billing service | What can be ordered | Revenue collection & billing operations (Management Team), which configures the prices and plans the team handed over (steward survey, Go-to-Market 5) | no | always |
| The subscription's payment terms | Card on file or prepayment, and that the method is usable | Pricing & subscriptions (Subscription payment terms) | no | to activate |
| The customer's trade-screening result | Clear, pending or blocked | Sales & customer contracts (Customer screening referral) | yes where the customer is a person | to activate or bill |
| A change asked for | A self-service upgrade within the plan's rules, a downgrade, a cancellation, a renewal, a negotiated expansion whose setup is agreed, or a move at renewal to a changed price or plan | External party: customers; Customer success & accounts, on the widened row "A change or ending of a subscription asked for by the customer, or at off-boarding; moving an existing customer at renewal" (third open register pt3-048); Sales & customer contracts for a negotiated expansion (same domain) | *Proposed:* Open, as above | for a change |
| That the customer is off-boarded, or the product retired | A fact about the customer or the product | Customer success & accounts, on the same widened row (pt3-048); at a retirement, each subscription's end travels on the off-boarding row (line 100) and row 112 together (fourth open register pt4-042). *Proposed:* Product succession & continuity (graph only; Open: no context-map row for a hand-over or transfer to another team) | *Proposed:* Open, as above | to end the subscription |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The taken order | That an order is taken and not active | Pricing & subscriptions (Subscription payment terms) | *Proposed:* Open, as above |
| The active subscription, or the subscription as changed or ended | The customer's subscription and its state, in place in the billing service | Pricing & subscriptions (held in the billing service); Sales & customer contracts and Customer success & accounts for their own work (*Proposed:* Open: no row to the latter) | *Proposed:* Open, as above |
| That activation failed | The order is taken and not active, and why | Customer success & accounts (steward survey, Go-to-Market 3). *Proposed:* Open: no context-map row | *Proposed:* Open, as above |
| Billing data | The subscription facts central billing bills and collects on | Revenue collection & billing operations (Management Team) (context map: "billing data") | *Proposed:* Open, as above |

## Preconditions

1. For taking an order: the customer contract is signed and has a confirmed entry in the customer contract register (`pt:capability/customer-contract-register`; steward survey, Go-to-Market 3). *Proposed:* Open for self-service: entry, open question 2.
2. The plan and price ordered are configured in the billing service (`mgmt:capability/billing-service-configuration`, on the team's hand-over from `pt:capability/billing-service-configuration`; steward survey, Go-to-Market 5).
3. For activation: the subscription is set up to be paid by card on file or prepayment and the payment method is usable (`pt:capability/payment-terms-and-service-suspension`, guarantee 1; steward survey, Go-to-Market 3).
4. The embedded billing integration is running (`pt:capability/billing-integration-operation`).
5. For a change or an ending: the customer has a subscription.
6. For activation, or for billing a self-service sign-up: the customer's trade-screening result is clear (`pt:capability/customer-screening-referral`; steward survey, Go-to-Market 2).
7. For a negotiated expansion: it is signed and its setup is agreed (steward survey, Go-to-Market 15).

## Guarantees

1. A taken order is activated as a subscription on the plan and price agreed and put in place in the billing service by this capability ("A taken order becomes an active subscription once a payment method is usable"; steward survey, Go-to-Market 3).
2. A change to a subscription is carried out as the plan's rules say; nothing is decided case by case ("A change to a subscription follows the plan's rules").
3. Order handling sets no price, agrees no term and decides no service credit or refund ("Order handling sets no price and decides no refund").
4. When a customer is off-boarded, the customer's subscription is ended ("The subscription is ended when the customer is off-boarded").
5. The subscription's billing data reaches Revenue collection & billing operations ("A taken order becomes an active subscription once a payment method is usable"; [cross-domain contract](pricing-subscriptions-to-revenue-collection-billing-operations-billing-data.md)).
6. No subscription is activated without card on file or prepayment that can be used ("No subscription is activated without card on file or prepayment").
7. An order is taken only on a signed contract in the register, and payment terms are set after it is taken ("An order is taken on a signed contract in the register").
8. A failed activation leaves the order taken and not active; the customer is still won and Customer success & accounts is told ("A failed activation leaves the order taken and the customer won").
9. No subscription is activated and no self-service sign-up is billed until the trade-screening result is clear ("No subscription is activated or billed before a clear screening result").
10. A self-service order and its first fee by card or prepayment run with no person from Durion present ("A self-service first fee runs with no person present"; steward survey, Go-to-Market 4), within the approved offering; a person confirms any irreversible or outward effect beyond it (conflict 15). No separate cap is required: a start outside the approved offering goes to a person, and if the owner of billing sets an optional cap (`mgmt:capability/billing-service-configuration`), a person confirms any charge above it; the cap is an exception threshold, not a second pricing limit, and no figure is recorded (open points, point 3). By The Board's policy answer (third open register P-30, mgmt3-074, draft) there is no fixed dollar cap: the cap is the highest first-period price in the approved offering, and above it a person decides.
11. A self-service upgrade within the plan's rules is carried out here without passing through Account expansion; a negotiated expansion changes the subscription only once it is signed and its setup agreed ("A self-service upgrade within the plan's rules comes straight to order handling"; "A negotiated expansion changes the subscription only once its setup is agreed").
12. A changed price or plan does not change an existing customer's subscription before its renewal; at renewal the subscription is changed when the customer's move to the new terms is handled in Customer success & accounts ("Existing customers keep their terms until renewal"; steward survey, Go-to-Market 14).
13. A subscription stopped for non-payment is recorded as ended only once it has been ended in Revenue collection & billing operations after the set period; order handling sets no period and ends no stopped subscription itself (steward survey, Finance & Investor Relations 6). Central billing sends "The end of a long-stopped subscription" to Customer success & accounts; the off-boarding carries billing's end date here on the widened row 112, and `record-subscription-end` records that end and never ends the subscription again (fifth open register pt5-063, X14 side A, 11 December 2026). The period is set as draft (third open register P-34, The Board, 10 December 2026; needs evidence): the subscription ends 90 days after the stop, with in-app and email reminders at 30 and 60 days, and then Customer success & accounts off-boards the customer. This is the wording of guarantee 11 of [`customer-off-boarding`](customer-off-boarding.md), cited, not set here (fourth open register pt4-048, option C). Scenario "A subscription stopped for non-payment is recorded as ended, not ended here".
14. When a subscription's end comes from a product's retirement, the end date respects P-35 (customers get notice 60 days before billing ends) and P-36 (unused prepayments are refunded pro rata within 30 days after the end date) as minimums; a customer contract or a law that asks for more wins (The Board, K-19). Both are the Management Team's policy content (third open register, draft; needs evidence), stated for the retirement in [`product-retirement-execution`](product-retirement-execution.md); this capability sets neither and gives no refund (fourth open register pt4-048, option C). Scenario "A subscription ended by a product's retirement respects the notice and refund minimums".

## Error behaviour

`pt.not-ready.payment-method-not-given`, `pt.provider-unavailable.billing-service-not-reachable`, `pt.undecided.self-service-terms-in-register`, `pt.not-found.customer-contract-not-in-register` and `pt.not-ready.register-entry-not-confirmed` exist or are defined with other contracts; `pt.not-ready.screening-not-cleared`, `pt.declined.prospect-blocked-by-screening`, `pt.not-ready.expansion-setup-not-agreed` and `pt.not-ready.change-before-renewal` are new with the steward-survey decisions and are defined in `errors.md`; the other codes are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An order is to be taken and none has been agreed with the customer | `pt.not-ready.no-agreed-order` | No order is taken | Has the terms agreed and the contract signed, or the standard terms accepted |
| An order is to be taken and the register holds no entry for the signed contract | `pt.not-found.customer-contract-not-in-register` | No order is taken (guarantee 7) | Has the signed contract entered in the register |
| An order is to be taken and the register entry is only proposed | `pt.not-ready.register-entry-not-confirmed` | No order is taken (guarantee 7) | Has the Account executive confirm the entry |
| The plan or price ordered is not configured in the billing service | `pt.not-ready.plan-not-configured-in-billing` | No subscription is activated | Has the agreed prices and plans handed over for configuration |
| The subscription has no card on file and no prepayment, or the method cannot be used | `pt.not-ready.payment-method-not-given` | The order stays taken and not active; Customer success & accounts is told (guarantees 6 and 8) | Has the payment terms set up with a usable method |
| The subscription is to be activated or a self-service sign-up billed and the trade-screening result is pending or has not come back | `pt.not-ready.screening-not-cleared` | Nothing is activated or billed (guarantee 9) | Waits for Compliance's result |
| Compliance has returned a blocked result for the customer | `pt.declined.prospect-blocked-by-screening` | Nothing is activated or billed | Nothing further; the opportunity is closed |
| A subscription is looked for, or is to be changed or ended, and the customer has none | `pt.not-found.subscription-not-found` | Nothing is changed | Checks which customer is meant |
| A price, a term, a service credit or a refund is asked of order handling | `pt.not-permitted.order-handling-sets-no-terms-or-prices` | None is agreed (guarantee 3) | Customer terms negotiation for terms; the team for prices and plans; Customer success & accounts for a credit or refund |
| A change is asked for that the plan's rules do not cover | `pt.declined.subscription-change-outside-plan-rules` (replaces `pt.undecided.subscription-change-outside-plan-rules`, third open register pt3-048, 10 December 2026) | The subscription is unchanged (guarantee 2) | Refers the request to Customer terms negotiation as a contract change |
| A negotiated expansion is to change the subscription and its setup is not agreed | `pt.not-ready.expansion-setup-not-agreed` | The subscription is unchanged (guarantee 11) | Has the setup agreed first |
| An existing customer is to be moved to a changed price or plan before its renewal | `pt.not-ready.change-before-renewal` | The customer keeps its terms (guarantee 12) | Waits for the renewal; Customer success & accounts moves the customer then |
| *Proposed.* Subscriptions are to be handed over or transferred to another team (a product's hand-over, sale or spin-off) and no context-map row carries it | `pt.undecided.subscription-change-handover-not-agreed` (narrowed to a hand-over or transfer to another team, fourth open register pt4-042, 11 December 2026; each subscription's end at a retirement travels on the off-boarding row and row 112 together) | Nothing is assumed about how it arrives | Stops and raises the open question (open question 3) |
| *Proposed.* A self-service customer's acceptance of standard terms is needed as the agreed order | `pt.undecided.self-service-terms-in-register` | Nothing is assumed | Stops and raises the open question (entry, open question 2) |
| The billing service cannot be reached | `pt.provider-unavailable.billing-service-not-reachable` | Nothing is activated, changed or ended; a taken order stays taken and not active (guarantee 8) | Tries again; tells the Delivery engineer and Customer success & accounts |

## Rules enforced

- `pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment` (point 1): precondition 3 and guarantee 6.
- `pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit`: guarantee 3 (prices and plans are the team's).
- Product Team domain map, Decisions from review ("Which subdomains hold customer off-boarding in each team?"): guarantee 4. ("Which Product Team subdomain decides a service credit or refund for a customer?"): guarantee 3. Not yet catalog rules.
- Product Team steward-survey decisions: Go-to-Market 2 (guarantee 9), 3 (guarantees 1, 7 and 8), 4 (guarantee 10), 14 (guarantee 12) and 15 (guarantee 11). Not yet catalog rules.
- Management Team policy content P-34, P-35 and P-36 (third open register, draft) and The Board's K-19: guarantees 13 and 14, cited by reference (fourth open register pt4-048). Not yet catalog rules on this side.
- Guarantee 2 rests on the decided scenario "A change to a subscription follows the plan's rules" and, for a change the rules do not cover, third open register pt3-048.

## Related capabilities

Edges to capabilities of `pt:journey/lead-to-signed-contract`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Subscription order handling | requires | Customer contract register (`pt:capability/customer-contract-register`) | An order is taken only on a signed contract with a confirmed register entry (precondition 1; steward survey, Go-to-Market 3). Replaces the earlier `precedes` |
| Subscription order handling | requires | Customer screening referral (`pt:capability/customer-screening-referral`) | No activation or self-service billing before a clear result (precondition 6) |
| Subscription order handling | requires | Billing integration operation (`pt:capability/billing-integration-operation`) | The integration must be running (precondition 4); it does not put the subscription in place (steward survey, Go-to-Market 3) |
| Subscription order handling | requires | Billing service configuration (`mgmt:capability/billing-service-configuration`) | An order is activated only on a plan and price configured in the billing service (precondition 2; steward survey, Go-to-Market 5). Replaces the earlier `requires` on the Product Team capability of the same name |
| Subscription order handling | precedes | New account handover (`pt:capability/new-account-handover`) | Stage 7 before stage 8; the handover does not wait for an active subscription (steward survey, Go-to-Market 3) |

The edge with Subscription payment terms (`parallel_with`) is in that capability's contract.

## Links

- Capability entry: [`../capabilities/subscription-order-handling.md`](../capabilities/subscription-order-handling.md)
- Specification: [`../specifications/subscription-order-handling.feature`](../specifications/subscription-order-handling.feature)
- Rules: [`../policies/subscription-fees-by-card-on-file-or-prepayment.md`](../policies/subscription-fees-by-card-on-file-or-prepayment.md), [`../policies/prices-and-plans-within-the-team-pricing-limit.md`](../policies/prices-and-plans-within-the-team-pricing-limit.md)
- Decisions: Product Team domain map, Decisions from review: off-boarding subdomains; credits and refunds; customer credit and non-payment. Product Team steward-survey decisions, Go-to-Market 2, 3, 4, 5, 14 and 15; Management `decisions-steward-survey.md` (Finance & Investor Relations 6); survey-knock-on conflict 15 and open points point 3; open register 3 pt3-048, P-30, P-34, P-35, P-36, K-19; open register 4 pt4-042, pt4-048; open register 5 pt5-063, pt5-090
- Cross-domain contracts it relies on: [`pricing-subscriptions-to-revenue-collection-billing-operations-billing-data`](pricing-subscriptions-to-revenue-collection-billing-operations-billing-data.md)

## Open questions

1. Settled (steward survey, Go-to-Market 14): Customer success & accounts tells existing customers of a price or plan change and moves them at renewal; this capability makes the change.
2. The agreed order for a self-service customer (entry, open question 2).
3. Settled in part (third open register pt3-048, consent of `pt-customer-experience` and `pt-product-evolution` in round 3, 10 December 2026): the Customer success & accounts to Pricing & subscriptions row (Product Team context map, row 112) is widened to "A change or ending of a subscription asked for by the customer, or at off-boarding; moving an existing customer at renewal" (the cartographer draws it). Settled (fourth open register pt4-042, 11 December 2026): the off-boarding row (line 100) and row 112 together carry each subscription's end at a retirement. Still open: a hand-over or transfer of subscriptions to another team, from Product succession & continuity (`pt.undecided.subscription-change-handover-not-agreed`, narrowed to that case). The failed activation told to Customer success & accounts still has no row (entry, open question 8).
4. Law on cancellation, renewal and price changes; no law is stated (entry, open question 4).
5. Settled (steward survey, Go-to-Market 3): an order is taken on a signed contract in the register, payment terms are set after it, and activation waits for a usable payment method; a taken-not-active state holds a failed activation.
6. Personal data in a subscription (entry, open question 7).
7. Settled (third open register pt3-048): a change the plan's rules do not cover is declined (`pt.declined.subscription-change-outside-plan-rules`); the subscription is unchanged and the request is referred to Customer terms negotiation as a contract change.
8. The legal question behind the "needs evidence" flag on P-34, P-35 and P-36 (guarantees 13 and 14), stated by `pt-go-to-market` for the research librarian (fifth open register pt5-090, The Board E-05 A, 11 December 2026). Jurisdiction: US federal first, then Canada federal; state and provincial law stays parked (E-03). The question: when a seller of a software subscription (a) ends a subscription that was stopped for non-payment, 90 days after the stop with reminders at 30 and 60 days (P-34), or (b) ends subscriptions because the product is retired, with 60 days' notice before billing ends and a pro rata refund of unused prepayments within 30 days of the end (P-35, P-36), does any federal rule set (1) a minimum notice before the subscription ends or billing stops, (2) how that notice must be given, or (3) whether and when prepaid fees for the unused period must be refunded; and does the answer differ when the customer is a consumer rather than a business? No answer is given here; the figures stay draft, "needs evidence".
