---
id: bss:catalog/contract/pricing-budgeting-expense-advisory-to-pricing-subscriptions-pricing-advice
status: accepted
steward: bss:role/pricing-and-budget-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/pricing-budgeting-expense-advisory
  to: pt:subdomain/pricing-subscriptions
  carries: "Pricing advice to Pricing & subscriptions: the request from Price setting (and Revenue expectation forecasting); the advice back"
  maps:
    - ontologies/business-support/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - bss:subdomain/pricing-budgeting-expense-advisory
  - pt:subdomain/pricing-subscriptions
sources:
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - bss:catalog/capability/pricing-advice
  - bss:catalog/contract/pricing-advice
  - bss:catalog/specification/pricing-advice
  - bss:catalog/policy/financial-advice-is-advisory
  - bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog
  - pt:catalog/contract/price-setting
  - pt:catalog/contract/revenue-expectation-forecasting
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-053, Q-089)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-032, pt3-027, P-31)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-064, pt4-050, pt4-051, P-03, P-17)
---

# Pricing, budgeting & expense advisory to Pricing & subscriptions, pricing advice: cross-domain contract

Promises a Product Team that asks about the prices of an existing product pricing options and their effect, as advice within the team pricing limit, with the decision on prices staying the team's own. Written because the third open register (bss3-032, 10 December 2026) decided one contract per row for pricing advice.

## Context-map link realized

- Business Support context map, section 4, Product Teams: "Pricing, budgeting & expense advisory | Pricing advice to Pricing & subscriptions: the request from Price setting (and Revenue expectation forecasting); the advice back (Q-089) | Two-way" (`ontologies/business-support/domain-models/context-map.md`).
- Product Team context map, Business Support Team: "Pricing & subscriptions | Pricing advice: the request from Price setting (and Revenue expectation forecasting); the advice back (Q-089) | Two-way" (`ontologies/product-team/domain-models/context-map.md`).

Not this link: advice for a proposed product travels on its own row to New product & ontology proposals ([`pricing-budgeting-expense-advisory-to-new-product-ontology-proposals-pricing-advice.md`](pricing-budgeting-expense-advisory-to-new-product-ontology-proposals-pricing-advice.md)); expense, budget and funding advice travels on the row to Team budget & P&L ([`pricing-budgeting-expense-advisory-to-team-budget-pl-advice.md`](pricing-budgeting-expense-advisory-to-team-budget-pl-advice.md)), which no longer carries pricing advice (Q-089).

## Owner

Pricing, budgeting & expense advisory (Business Support Team, Financial Advisory) owns the meaning of the advice that is exposed. Pricing & subscriptions (Product Team, Go-to-Market) is its customer and owns the prices and the decision on them. The request event id was named by the Product Team (fourth open register, pt4-051). (A subdomain says where a responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Pricing options and the effect of each, as advice | Options within the published team pricing limit, grounded in the reviewed cost driver analysis (capability contract, guarantees 1, 2 and 9), on the event `bss:event/pricing-advice/pricing-options-given` | no | When the team asks; *Proposed:* and the accountable role has approved the options (capability contract, guarantee 7). *Proposed:* Service level: Open |
| The effect of a pricing option | The effect of an option the team has not agreed, labelled "effect of a pricing option", never "revenue expectations"; it states that it rests on an option not yet agreed (capability contract, guarantee 11; pt3-027). It travels inside `bss:event/pricing-advice/pricing-options-given`, which Price setting consumes, not Revenue expectation forecasting; no separate query (fourth open register, pt4-050 b) | no | When the effect of an option is asked for, as part of the advice request |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Request for pricing advice | That Price setting asks for advice; asking is the team's choice and never a gate | no | To start. On `pt:event/price-setting/pricing-advice-requested`, emitted by `pt:operation/price-setting/request-pricing-advice`; consumed by `bss:operation/pricing-advice/propose-pricing-options` (fourth open register, pt4-051 a) |
| The pricing question | What is to be priced and what is being considered; when the effect of an option is wanted, the option whose effect is asked for (pt4-050 b) | no | With the request |

The cost driver analysis and the published limit do not cross this link: they come from inside Business Support.

## Permitted interactions

Kind of interface: a **service the team requests**. It is never a routine approval gate (context-map design rules; policy `financial-advice-is-advisory`).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Pricing & subscriptions (Product Team) | Ask for advice, or not; settle on a price within the team pricing limit, with or against the advice; send a preferred price above the limit to Governance as a request (Go-to-Market 7) | Treat the advice as an approval or a refusal; feed the effect of an option into Operating budget planning or the forecast as revenue expectations (pt3-027) |
| Pricing, budgeting & expense advisory (Business Support) | Set out options within the limit and the effect of each | Set a price, a plan or a subscription; offer an option outside the limit; make a request to Governance on the team's behalf; approve the team's request for the effect of an option (pt3-027); charge for the advice |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Team pricing limit | Business Support | Values decided (P-31): a discount up to 20% off the published price; a credit or refund up to one month's fees (measured as P-17 says); an upper dollar cap set by rule (P-03), its figure fixed at the first operating budget and reviewed by the Management Team with each yearly budget (K-18). Not yet published in the service catalog |
| Advice (as opposed to approval) | Business Support | Governs the whole link |
| *Proposed.* Pricing option | Business Support | `bss:term/pricing-option`; what an option contains is Open (capability entry, open question 9) |
| Pricing question | Business Support | `bss:term/pricing-question`; the Required input of this contract |
| *Proposed.* Effect of a pricing option | none | In no glossary; what it is measured in is Open (capability entry, open question 9) |

## Error behaviour

Codes are raised by the capability contract ([`pricing-advice.md`](pricing-advice.md)) and defined in [`errors.md`](errors.md).

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* No pricing question has been stated | `bss.not-ready.pricing-question-not-stated` | States what is to be priced, then asks again |
| *Proposed.* The team pricing limit is not yet published with its values | `bss.undecided.delegated-limit-values` | Waits for publication; its own decision on prices stays its own |
| *Proposed.* The product has no reviewed cost driver analysis | `bss.not-found.no-cost-driver-analysis-made` | Waits for the analysis |
| *Proposed.* The accountable role does not accept the prepared options | `bss.declined.pricing-options-not-accepted` | Nothing is given yet; the options are prepared again |
| A preferred price falls above the limit | None: not an error. No option above the limit is offered (capability contract, guarantee 10) | Sends the price to Governance as a request, if it still wants it |

## Links

- Capability contracts on each side: [`pricing-advice.md`](pricing-advice.md); Product Team side: [`price-setting`](../../../product-team/knowledge-catalog/contracts/price-setting.md) (its consumer `pt:operation/price-setting/record-price-proposal` names this contract) and [`revenue-expectation-forecasting`](../../../product-team/knowledge-catalog/contracts/revenue-expectation-forecasting.md) (guarantee 5 and `pt.declined.option-effect-not-revenue-expectations`, pt3-027).
- Specification: [`../specifications/pricing-advice.feature`](../specifications/pricing-advice.feature)
- Rules: [`../policies/financial-advice-is-advisory.md`](../policies/financial-advice-is-advisory.md); [`../policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md`](../policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md)

## Open questions

1. *Decided 11 December 2026 (fourth open register, pt4-051 a, pt4-050 b):* one request event, `pt:event/price-setting/pricing-advice-requested`; an effect wanted by Revenue expectation forecasting travels inside that request and comes back inside `pricing-options-given`.
2. *Settled:* the Product Team mirror row words it the same.
3. *Proposed.* What a pricing option contains and what its effect is measured in (capability entry, open question 9).
4. *Proposed.* Whether the advice is recorded, where and for how long (Records management & retention).
