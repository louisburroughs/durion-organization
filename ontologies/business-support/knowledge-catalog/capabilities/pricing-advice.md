---
id: bss:catalog/capability/pricing-advice
status: accepted
steward: bss:role/pricing-and-budget-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/pricing-advice]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 7)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-089)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-029, bss3-032, pt3-027, P-31)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-048, pt4-050, pt4-051, P-03)
---

# Pricing advice

Advises a team on pricing options within the published pricing limits, leaving the pricing decision to the team.

## Where it sits

Subdomain **Pricing, budgeting & expense advisory**, in the **Financial Advisory** domain of the Business Support Team (`bss:subdomain/pricing-budgeting-expense-advisory`). The domain map gives the subdomain "Advice on pricing within limits, expenses, budgets and funding, phasing or cost alternatives when a plan doesn't fit."

The graph relates the capability to two other places:

- **Pricing & subscriptions** (Product Team, Go-to-Market), where prices are decided, using the advice. The Product Team domain map gives that subdomain "Setting prices and plans within the Management Team's pricing limits."
- **Service catalog & service levels** (Business Support, Service Management), where the pricing limits are published.

It was decided on 10 December 2026 (second confirmation cycle, Q-089) that pricing advice travels on its own rows: a two-way row to Pricing & subscriptions (the request from Price setting or Revenue expectation forecasting, the advice back), and, for a proposed product, a two-way row to New product & ontology proposals, where the Venture proposer sits (read by the business model outline as a `conditional` input, never a precondition). The row to Team budget & P&L narrows to "expense, budget and funding advice". Both new rows are drawn in the Business Support context map, and each has its own cross-domain contract (third open register, bss3-032, 10 December 2026; Open questions, 5). For an existing product the advice rests on the cost driver analysis, which rests on the product-level P&L view for a closed period, both from Product economics & profit participation inside the same domain (row "product results": "Advice is grounded in real product results"). It was decided on 7 December 2026 (steward survey, Financial Advisory 1) that pricing advice requires the cost driver analysis.

## Roles

- **Accountable:** Pricing and budget advisor (`bss:role/pricing-and-budget-advisor`).
- **Contributing:** Product economics analyst (`bss:role/product-economics-analyst`), for the product margin and cost figures behind the pricing options.
- **On the asking side** (in `bss:journey/new-product-economics`, stage 1): Venture proposer (`pt:role/venture-proposer`). In `bss:journey/pricing-advice` the journey map names the Pricing steward (`pt:role/pricing-steward`) instead.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**, secondary mode **AI-assisted**, provider **in-house**. Reason given there: "AI can model options within the published limits; pricing advice carries commercial judgement, so a role reviews it before the team relies on it." When the secondary mode applies is not recorded.

## Starts when

Those who will decide a price ask for advice on pricing options. In `bss:journey/new-product-economics` (stage 1, "Costing of the proposed business model") that is while a new product or venture is being proposed and its business model is costed, alongside Budget planning advice (Business Support) and the New venture proposal and Product business model outline (Product Team).

## Ends when

The askers hold pricing options and their effect, as advice within the published pricing limits, and take their own decision. The capability ends with advice handed back: never with a price set, an approval, a refusal, or a decision on whether the product is authorized.

## Exceptions

- **The pricing limit is not yet published with its values.** The Management Team sets the limits and Business Support publishes them in the service catalog (domain map, Decisions from review). The Board set their values on 10 December 2026 (third open register, P-31): for team pricing, a discount of up to 20% off the published price, and a credit or refund of up to one month's fees; the Management Team sets an upper dollar cap at the first operating budget. A negotiated discount counts as price against the pricing limit (P-63). Until the limit is published in the service catalog with these values, no option is presented as within it (Open questions, 1).
- **The product is only proposed, or has no profit yet.** It was decided on 7 December 2026 (Financial Advisory 10) that pricing advice is still given, grounded in cost estimates and comparable products instead of product results, and checked against the team pricing limit as it would apply to the product. No profit participation figure is given for the product until it has profit.
- **The preferred price falls outside the limit.** It was decided on 7 December 2026 (Product Team, Go-to-Market 7) that the pricing-limit check is Price setting's own step and that a price outside the limit goes to Governance as a request. The advice never offers such a price as an option and never makes the request on the team's behalf. In `bss:journey/pricing-advice` this is a hand-off out of the journey, "Above-limit price decision (mgmt-strategy-governance), requested by the team", with no branch in the advice journey (third open register, bss3-029); the deciding role is the CEO, with the Corporate secretary recording the exception and returning it to the team (R-31).
- **Those who asked decide against the advice.** The decision stands; see the rules below.
- **A service credit or refund.** Credits and refunds fall under the team pricing limit (domain map, Decisions from review), but advice on their financial effect travels on its own context-map row to Customer success & accounts and is not covered by this entry.

## Rules it depends on

- [Financial advice is advisory](../policies/financial-advice-is-advisory.md) (`bss:catalog/policy/financial-advice-is-advisory`, draft): the team decides; advice never becomes approval. The same policy keeps the Management Team's limits in force: advice is given within them.
- [Authorizing a new venture is reserved to the Management Team](../../../management/knowledge-catalog/policies/venture-authorization-reserved-to-the-management-team.md) (Management Team, draft): in this journey the advice costs a proposal; whether the proposal becomes a venture is decided in Product portfolio management, not by the advice.
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft): a team's decision on its prices is taken by consensus.

Not rule entries, but recorded in the domain map: the limits for team pricing are set by the Management Team and published by Business Support in the service catalog (Decisions from review); teams are not charged for this advice (scope decision "Funding"); and billing and revenue collection are not Business Support's (Decisions from review, "Who handles finance transactions?" and "Who provides the billing automation?"), so this capability never sets up a price, a plan or a subscription anywhere.

## Used by

- `bss:journey/new-product-economics`, "Setting up the economics of a new product", **stage 1**, "Costing of the proposed business model", with Budget planning advice, New venture proposal and Product business model outline.
- Other Business Support journeys: `bss:journey/pricing-advice` (stage 4), `bss:journey/product-pl-explanation` (6), `bss:journey/profit-rule-or-limit-change-impact` (2), `bss:journey/delegated-limits-publication` (4).
- Product Team journeys: `pt:journey/price-and-plan-change` (3), `pt:journey/revenue-expectation` (2).
- Management Team journeys: `mgmt:journey/product-billing-setup` (1), `mgmt:journey/delegated-limit-setting` (1).

Only the first was examined for this draft.

## Specification

[`../specifications/pricing-advice.feature`](../specifications/pricing-advice.feature)

## Contract

[`../contracts/pricing-advice.md`](../contracts/pricing-advice.md) (draft)

## Open questions

1. **The team pricing limit is not yet published.** *Decided 10 December 2026 (third open register, P-31):* a discount of up to 20% off the published price, and a credit or refund of up to one month's fees; the Management Team sets an upper dollar cap. *Decided 11 December 2026 (fourth open register, P-03):* the cap is a rule now, the lower of 10% of the team's yearly budget and half of the board line, and the same figure caps one discount's value; the Management Team reviews it with each yearly budget, and it has no dollar amount until the first operating budget. Still open: publication in the service catalog (`bss-service-management`) and the cap's dollar amount; until then no option is shown as within the limit (`bss:journey/pricing-advice`, stage 2 gap).
2. *Decided 7 December 2026 (Financial Advisory 10):* for a proposed product the advice is checked against the team pricing limit as it would apply.
3. *Decided 7 December 2026 (Financial Advisory 10):* without product results the advice is grounded in cost estimates and comparable products. Where the cost estimates come from (the business model outline, the Product economics analyst, or both) is not stated by the decision.
4. *Decided 7 December 2026 (Product Team, Go-to-Market 7):* a preferred price outside the limit goes from Price setting to Governance as a request. *Decided 10 December 2026 (third open register, bss3-029):* the stage 5 gap of `bss:journey/pricing-advice` is removed and the journey hands off to "Above-limit price decision (mgmt-strategy-governance), requested by the team"; no branch is added (graph change listed for the steward).
5. *Decided 10 December 2026 (second confirmation cycle, Q-089):* **where the advice arrives.** To Pricing & subscriptions on its own two-way row for an existing product; to New product & ontology proposals on a two-way row for a proposed product (Where it sits). Agreed by `pt-go-to-market`, `pt-finance` (on b) and `pt-product-evolution` (on a). Both rows are drawn. *Decided 10 December 2026 (third open register, bss3-032):* one cross-domain contract per row, [`pricing-budgeting-expense-advisory-to-pricing-subscriptions-pricing-advice`](../contracts/pricing-budgeting-expense-advisory-to-pricing-subscriptions-pricing-advice.md) and [`pricing-budgeting-expense-advisory-to-new-product-ontology-proposals-pricing-advice`](../contracts/pricing-budgeting-expense-advisory-to-new-product-ontology-proposals-pricing-advice.md); the event `pricing-options-given` names the first, and a new event `proposed-product-pricing-options-given` the second. *Decided 11 December 2026 (fourth open register, pt4-051 a, pt4-050 b, bss4-048 B):* the inbound request events are `pt:event/price-setting/pricing-advice-requested` and `pt:event/product-business-model-outline/proposed-product-pricing-advice-requested`, both consumed on `propose-pricing-options`; asking is never a gate. An effect asked for travels with the request and comes back inside `pricing-options-given`, which Price setting consumes. `bss.undecided.pricing-advice-for-proposed-product` retires with no replacement.
13. *Decided 10 December 2026 (third open register, pt3-027):* when Revenue expectation forecasting asks, the calculation of an option's effect is part of the advice request and needs no Business Support approval of the request. The effect is labelled "effect of a pricing option", never "revenue expectations"; it goes only to the advice request, never to Operating budget planning or the forecast; and the advice states that it rests on an option not yet agreed. The guarantee and the replacement code on the Product Team side are `pt-go-to-market`'s.
6. **Whether the business model outline is what states the pricing question in this journey.** The stage name ("Costing of the proposed business model") suggests it; no source says it is handed over.
7. **Is asking required before a proposal goes to the investment decision, or optional?** The journey lists the capability at stage 1; no recorded source says a proposer must use it. The domain map's stance ("enables rather than gates") points to optional; that is not a recorded decision.
8. **Which teams may use it.** The domain map scopes financial advice to Product Teams. The Management journeys `mgmt:journey/delegated-limit-setting` and `mgmt:journey/product-billing-setup` also use it; what pricing advice means there is not recorded.
9. **What a "pricing option" contains** (a price, a plan, a subscription, a discount), and what its "effect" is measured in. "Pricing option" is in the Financial Advisory shared model (context map, domain coupling) and in no glossary.
10. **Is the advice recorded, and where?** Not stated; retention would sit with Records management & retention (`bss-data-management-security`).
11. **Service level** (service catalog; `bss-service-management`); **the mode**, including when the secondary mode applies; and **the role names**: all candidates.
12. **Legal constraints on pricing** (for example competition or consumer-protection law in the US, federal and state, and in Canada) are not in the RAG. Nothing is stated here; listed as evidence needed. Explaining them would sit with Regulatory & compliance advisory (`bss-legal`).
