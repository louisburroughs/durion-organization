---
id: pt:catalog/capability/billing-service-configuration
status: accepted
steward: pt:role/pricing-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/billing-service-configuration]
sources:
  - ontologies/product-team/domain-models/domain-map.md (Go-to-Market; Product Development, DevOps)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 5)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 14)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 15)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 3)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-071)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-030)
  - ontologies/management/domain-models/reviews/open-register-2/register-product-team.md (pt2-035)
---

# Agreed price and plan handover

Label (decided, open register pt-071; the id `pt:capability/billing-service-configuration` is unchanged): "Agreed price and plan handover". Older notes that call it "Billing service configuration (Product Team)" mean this capability; the Management Team's capability `mgmt:capability/billing-service-configuration` keeps the name "Billing service configuration" (open register 2 pt2-035).

Hands over the team's agreed and published prices and plans to Revenue collection & billing operations, which configures them in the billing service without re-checking the price. (Graph description, kept as it is; candidate capability, `props.basis: proposal`.) By decision, the team's part is the hand-over of its agreed prices and plans: the team agrees and publishes them in Pricing & subscriptions and hands them over, and Revenue collection & billing operations (Management Team) configures them in the billing service as a service, without re-checking the price (steward survey, Go-to-Market 5). The configuration itself is the Management Team's capability of the same name (`mgmt:capability/billing-service-configuration`).

## Where it sits

Pricing & subscriptions subdomain, Go-to-Market domain, Product Team: "Billing runs through the standard billing service embedded in the product; the Management Team collects revenue centrally" (domain map). (A subdomain says where the responsibility lives; it does not act.) The configuration of the billing service and its data sit in Revenue collection & billing operations (Management Team), which receives the hand-over; the embedded billing integration is run in DevOps.

## Roles

- Accountable: Pricing steward (`pt:role/pricing-steward`).
- Contributing: Delivery engineer (`pt:role/delivery-engineer`): "Configuration of plans and prices in the embedded billing integration". By decision the configuration is Revenue collection & billing operations'; what the Delivery engineer still contributes to the hand-over is not recorded.
- The Billing operations specialist (`mgmt:role/billing-operations-specialist`, Management Team) receives the hand-over and configures.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved, with a deterministic secondary mode. Provider: in-house. Mode reason (**Proposal**, open register pt-071, replacing the graph's older wording): "AI assembles the agreed prices and plans into the handover; a role approves each handover because a wrong handover misbills customers, and the receiving side does not re-check the price." Read with the decision: an AI agent assembles the hand-over of the agreed prices and plans, and the Pricing steward approves that it states what the team agreed before it goes to Revenue collection & billing operations.

## Starts when

The team has agreed new or revised prices or plans by consensus (*Introducing or changing prices and plans*, stage 6, after "Team agreement of prices and plans"), or agreed a change to bring them within a changed pricing limit, or plans and prices are prepared for a release.

## Ends when

The hand-over of the agreed prices and plans, approved by the Pricing steward, has reached Revenue collection & billing operations. The prices are live once Revenue collection & billing operations has configured them; that is its own capability.

## Exceptions

Settled by a recorded rule, a decision, or resting on the candidate mode:

- Only plans and prices the team has agreed by consensus are handed over. The hand-over sets no price and designs no plan ([policy](../policies/prices-and-plans-within-the-team-pricing-limit.md), point 1; steward survey, Go-to-Market 6).
- A proposed hand-over goes nowhere until the Pricing steward approves it; a declined proposal is not sent (mode; candidate).
- The team does not configure the billing service itself; what is handed over is configured in Revenue collection & billing operations, without a re-check of the price (steward survey, Go-to-Market 5). A re-check of the price would be an approval gate, which the context-map rules exclude.
- A changed price or plan does not reach existing customers at once: they keep their terms until renewal, and Customer success & accounts moves them then (steward survey, Go-to-Market 14).
- The approved offering is what is handed over and configured: the price, the plan and the self-service first fee. A first fee the paying customer starts, within that offering, runs unattended; a person confirms any irreversible or outward effect beyond it, such as a refund, a write-off or a charge outside the plan. This is the rule of Management decision SO 15 (conflict 15). No separate cap is required: the approved offering bounds a first fee, and a start outside the approved offering goes to a person. If the owner of billing sets a cap, it is one optional value in `mgmt:capability/billing-service-configuration` (Revenue collection & billing operations), and a person confirms any charge above it; it is an exception threshold, not a second pricing limit, and the team's own price and plan decisions stay within the one team pricing limit. No figure is recorded (open points, point 3).

- The acceptance of each hand-over comes back from Revenue collection & billing operations (configured, or returned with reasons) on the row Pricing & subscriptions to Revenue collection & billing operations, widened to two-way; this capability receives and holds it, and [Sales readiness confirmation](sales-readiness-confirmation.md) reads it inside Go-to-Market. The acceptance is that the prices and plans are configured, not a re-check of the price (open register 2 pt2-030).

Not settled; each is an open question:

- A setup found wrong after customers were billed.

## Rules it depends on

- [The team sets its own prices and plans, within the team pricing limit](../policies/prices-and-plans-within-the-team-pricing-limit.md) (Product Team, draft): what is handed over is what the team set.
- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team, draft): every new price, plan and price change is agreed by the team's consensus (steward survey, Go-to-Market 6).
- [Subscription fees are paid by card on file or prepayment](../policies/subscription-fees-by-card-on-file-or-prepayment.md) (Product Team, draft): no plan is handed over to be paid on credit.
- Product Team steward-survey decision, Go-to-Market 5. Recorded; no catalog rule of its own yet.

## Used by

- `pt:journey/price-and-plan-change` (*Introducing or changing prices and plans*), stage 6, "Configuration in the billing service": the hand-over before the configuration. By the third open register (pt3-020, option A, settled by consent; confirmed by The Board as K-25 on 10 December 2026) the stage is renamed "Hand-over of agreed prices and plans for configuration in central billing" and the Delivery engineer leaves its roles; the graph change is made.
- Product Team journey map: self-service sign-up (stage 1); *Responding to a change in the team pricing limit* (stage 4); the launch journey (stage 3); the billing integration journey (stages 1 and 3).
- Management journey map: the plan and price journey (stage 2, "Configuration in the billing service"), new-product billing set-up, the ending of billing on retirement, and operational set-up of a new venture. Technical journey map: "Configuration of the billing service for products". Each records the split as a gap, which the decision closes.

## Specification

[`../specifications/billing-service-configuration.feature`](../specifications/billing-service-configuration.feature)

## Contract

[`../contracts/billing-service-configuration.md`](../contracts/billing-service-configuration.md) (draft)

## Open questions

1. Settled (steward survey, Go-to-Market 5): the team hands over its agreed prices and plans; they are configured as a service in Revenue collection & billing operations without a re-check of the price. Open register pt-071 fixes the label "Agreed price and plan handover" (id unchanged), keeps the description and gives the mode reason above; the graph carries them (open register 2 pt2-035).
2. Settled (steward survey, Go-to-Market 5): central billing configures what is handed over and does not re-check the price. How the Management Team approves and confirms its own configuration change, sales tax included, stays with `mgmt-finance-investor-relations`.
3. Settled (steward survey, Go-to-Market 14): existing subscribers keep their terms until renewal.
4. What is done when a configuration is found wrong after customers were billed: credits and refunds are decided in Customer success & accounts and issued by central billing; nothing links a configuration error to them.
5. When the secondary mode (deterministic) applies, that is, which hand-overs need no approval.
6. What law applies to how a price is charged and shown, and to sales tax on a plan (US states, which are not listed; then Canada). Not in the RAG; no rule is stated.
7. Whether a card charge with no person present is an "outward" effect is for `mgmt-finance-investor-relations`, not decided here. Settled (open points, point 3): no separate cap on a first fee is required; the approved offering bounds it, a start outside the offering goes to a person, and an optional cap, if the owner of billing sets one, is one value in `mgmt:capability/billing-service-configuration` with a person confirming any charge above it. No figure is recorded.
8. Settled (open register 2 pt2-030): the row Pricing & subscriptions to the Management Team, "Agreed prices and plans for configuration in central billing, without re-checking the price", carries the hand-over and is widened to two-way to carry the acceptance back. Still open: its cross-domain contract.
