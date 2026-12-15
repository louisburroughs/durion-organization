---
id: pt:catalog/capability/price-setting
status: accepted
steward: pt:role/pricing-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/price-setting]
sources:
  - ontologies/product-team/domain-models/domain-map.md (Go-to-Market; delegated and reserved; Decisions from review, credits and refunds)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/contract/pricing-advice
  - bss:catalog/contract/delegated-limits-publication
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 5)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 14)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 3)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-022)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-010)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-058)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-028)
  - ontologies/management/domain-models/reviews/open-register-2/register-product-team.md (pt2-035)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-053, Q-089, confirmed by The Board on 10 December 2026)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-31, P-63, P-64, R-31, E-0 to E-2)
---

# Price setting

Sets and revises the product's prices within the Management Team's pricing limits. (Graph description; candidate capability, `props.basis: map`.)

## Where it sits

Pricing & subscriptions subdomain, Go-to-Market domain, Product Team. (A subdomain says where the responsibility lives; it does not act.) Advice on pricing comes from Pricing, budgeting & expense advisory (Business Support Team), "with the decision left to the team", on its own two-way row to Pricing & subscriptions (second open register, Q-089 b); the team pricing limit is set in Governance (Management Team) and published in the service catalog by Service catalog & service levels (Business Support Team); service credits and refunds are decided in Customer success & accounts under the same limit (graph). Financial Advisory's explanations and analyses reach the team as one message, "team P&L explained", landing in Team budget & P&L; Pricing & subscriptions reads it there (steward survey, Financial Advisory 3).

## Roles

- Accountable: Pricing steward (`pt:role/pricing-steward`).
- Contributing: Business analyst (`pt:role/business-analyst`): "Market, customer and usage findings for price proposals".
- In the journey, the Pricing and budget advisor (`bss:role/pricing-and-budget-advisor`, Business Support Team) advises at the team's request.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: prices drive the team's profit and are agreed by consensus; AI analyses options and checks them against the pricing limits. By decision every new price and every price change is agreed by the team's consensus (steward survey, Go-to-Market 6), and the check against the team pricing limit is this capability's own step, at stage 4 of the journey (Go-to-Market 7).

## Starts when

A new product, a market or cost change, analysis findings or a launch calls for new or revised prices (trigger of *Introducing or changing prices and plans*), or the team pricing limit is set or changed (*Responding to a change in the team pricing limit*, stage 2), including when Governance first publishes a value and prices that stood without one are re-checked (Go-to-Market 7).

## Ends when

The team has agreed the prices by consensus and they stand as the product's prices, within the team pricing limit or, while the limit has no value, marked for re-check; or a price outside the limit has gone to Governance as a request; or the proposal is dropped. Agreed prices are then handed over for configuration in the billing service ([Agreed price and plan handover](billing-service-configuration.md); they are configured in Revenue collection & billing operations, Go-to-Market 5) and feed [Revenue expectation forecasting](revenue-expectation-forecasting.md).

## Exceptions

Settled by a recorded rule ([policy](../policies/prices-and-plans-within-the-team-pricing-limit.md)) or decision:

- A price outside the team pricing limit is not set by the team; the team may send it to Governance as a request (steward survey, Go-to-Market 7).
- While the limit has no value, prices stand and are re-checked once Governance publishes one (Go-to-Market 7).
- Every new price and every price change is agreed by the team's consensus; the Pricing steward sets none alone (Go-to-Market 6).
- The team agrees each plan's prices and the discount range a role may grant on them by consensus; a discount inside the range is granted in Customer terms negotiation, anything outside needs consensus (steward survey, Legal 10).
- A revised price does not change existing customers' terms before renewal; they are told and moved at renewal from Customer success & accounts (Go-to-Market 14).
- Business Support's pricing advice is advice; the team decides.
- The team does not set, change or waive the limit.
- Governance's answer to a price request approves that one price (or credit or refund) as a recorded exception and does not change the team pricing limit; a change of the limit is a separate reserved act (`mgmt:capability/delegated-limit-setting`), published through `bss:capability/delegated-limits-publication`, after which prices are re-checked (open register pt-022).
- The request travels on the existing two-way row Pricing & subscriptions to the Management Team, "Requests for a price outside the team pricing limit; the answer back", sent by this capability and received by `mgmt:capability/above-limit-price-decision`; no new row (open register 2 pt2-028). In the graph this capability `precedes` that decision, only for a price, credit or refund outside the team pricing limit, not `requires`: most prices never leave the team (open register 2 mgmt2-010).
- No count of exceptions to the team pricing limit is kept in Pricing & subscriptions and no report of them is owed; each above-limit price decision is already a recorded exception, and their number is read from those records in Governance when the limit is reviewed (open register 2 mgmt2-058).

- In Governance, the chief executive officer (`mgmt:role/chief-executive-officer`) decides a price, credit or refund above the team pricing limit, and the Corporate secretary (`mgmt:role/corporate-secretary`) records the exception and returns it to the team (third open register R-31, mgmt3-108 and mgmt3-109, The Board, 10 December 2026). These are Management Team roles; this capability only sends the request and receives the answer.
- What the limit measures (third open register P-31, P-63 and P-64; policy content set by The Board, 10 December 2026, draft): a discount counts as price, and the team pricing limit allows a discount up to 20% off the published price; a credit or refund up to one month's fees, measured as the amount plus every other discretionary credit or refund to the same customer in the last 12 months (credits promised in the signed contract do not count). The Management Team sets the upper dollar cap at the first operating budget (K-18). Until the limit is set in Governance and published by Business Support, prices still stand and are re-checked once it is published (Go-to-Market 7).
- The team cannot reach consensus on a price: the general route applies ([Consensus decision-making](consensus-decision-making.md)). By The Board's escalation answers (third open register E-0 to E-2, `open-register-3/REVISIT.md`), Business Support facilitates, then the Management Team decides, and its decision binds the team once the team and facilitation have both failed (K-03); nothing specific to prices is added.

Not settled; each is an open question:

- The limit is not yet set by Governance or published in the service catalog, and no context-map row lands it in Pricing & subscriptions (open question 4).

## Rules it depends on

- [The team sets its own prices and plans, within the team pricing limit](../policies/prices-and-plans-within-the-team-pricing-limit.md) (Product Team, draft).
- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team, draft): the journey has the team agree prices and plans (stage 5).
- [The Management Team sets the delegated limits; Business Support publishes them](../../../business-support/knowledge-catalog/policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md) (Business Support Team, draft).
- [Financial advice is advisory](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md) (Business Support Team, draft).

## Used by

- `pt:journey/price-and-plan-change` (*Introducing or changing prices and plans*), stage 3, "Setting of prices with pricing advice", and, by decision, stage 4, "Check against the team pricing limit" (steward survey, Go-to-Market 7; the graph does not yet show stage 4).
- Product Team journey map: *Responding to a change in the team pricing limit*, stage 2, "Review of current prices and plans against it".
- Business Support journey map: the pricing advice journey (stage 5, "Decision on prices by the team") and the limit change journey (stage 4, "Adjustment of prices or budgets by the teams").
- Management journey map: the plan and price journey of Revenue collection & billing operations, stage 1, "Design of the plan and price".

## Specification

[`../specifications/price-setting.feature`](../specifications/price-setting.feature)

## Contract

[`../contracts/price-setting.md`](../contracts/price-setting.md) (draft)

## Open questions

1. Settled in content (third open register P-31, P-63 and P-64, The Board, 10 December 2026, draft): what the team pricing limit measures and its form (Exceptions). Still open: Governance has not set it and Business Support has not published it, and the Management Team's dollar cap waits for the first operating budget (Product Team domain map, open question 1). By decision, until it is published prices stand and are re-checked once it is (steward survey, Go-to-Market 7).
2. Settled (steward survey, Go-to-Market 7; open register pt-022): a price outside the limit goes to Governance as a request; the answer approves that one price as a recorded exception and leaves the limit unchanged. Settled (open register 2 pt2-028): the existing two-way row Pricing & subscriptions to the Management Team carries the request; no new row.
3. Settled (steward survey, Go-to-Market 6): every new price and every price change is agreed by the team's consensus.
4. Settled for the advice (second open register, Q-089 b and Q-053, confirmed by The Board on 10 December 2026): pricing advice has its own two-way row between Pricing, budgeting & expense advisory and Pricing & subscriptions (the request out from Price setting, the advice back), and the existing Team budget & P&L row narrows to expense, budget and funding advice. Still open: no context-map row lands the published limit in Pricing & subscriptions (the service catalog row lands in Purchasing & outside services, and the Management row on limits in Consensus decisions & escalation).
5. Settled (steward survey, Go-to-Market 14): existing customers keep their terms until renewal. What law governs price changes and how prices are shown to customers (US federal and the customers' states, which are not listed; then Canada) is not in the RAG; no rule is stated.
6. Whether a price needs anything from the Management Team on sales tax (the journey "leads to" sales tax oversight on new plans).
