---
id: bss:catalog/contract/pricing-budgeting-expense-advisory-to-new-product-ontology-proposals-pricing-advice
status: accepted
steward: bss:role/pricing-and-budget-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/pricing-budgeting-expense-advisory
  to: pt:subdomain/new-product-ontology-proposals
  carries: "Pricing advice for a proposed product, on request, from New product & ontology proposals, and the advice back"
  maps:
    - ontologies/business-support/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - bss:subdomain/pricing-budgeting-expense-advisory
  - pt:subdomain/new-product-ontology-proposals
sources:
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 10)
  - bss:catalog/capability/pricing-advice
  - bss:catalog/contract/pricing-advice
  - bss:catalog/specification/pricing-advice
  - bss:catalog/policy/financial-advice-is-advisory
  - mgmt:catalog/policy/venture-authorization-reserved-to-the-management-team
  - pt:catalog/capability/product-business-model-outline
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-089)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-032, P-31)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-048, bss4-064, pt4-051)
---

# Pricing, budgeting & expense advisory to New product & ontology proposals, pricing advice for a proposed product: cross-domain contract

Promises those proposing a new product, when they ask, pricing options and their effect for the proposed product, as advice, checked against the team pricing limit as it would apply. It never authorizes the product. Written because the third open register (bss3-032, 10 December 2026) decided one contract per row for pricing advice, with a new event for a proposed product.

## Context-map link realized

- Business Support context map, section 4, Product Teams: "Pricing, budgeting & expense advisory | Pricing advice for a proposed product, on request, from New product & ontology proposals, and the advice back (Q-089) | Two-way" (`ontologies/business-support/domain-models/context-map.md`).
- Product Team context map, Business Support Team: "New product & ontology proposals | Pricing advice for a proposed product, on request; the advice back (Q-089) | Two-way" (`ontologies/product-team/domain-models/context-map.md`).

Not this link: advice on an existing product's prices travels to Pricing & subscriptions ([`pricing-budgeting-expense-advisory-to-pricing-subscriptions-pricing-advice.md`](pricing-budgeting-expense-advisory-to-pricing-subscriptions-pricing-advice.md)).

## Owner

Pricing, budgeting & expense advisory (Business Support Team, Financial Advisory) owns the meaning of the advice. New product & ontology proposals (Product Team, Product Evolution), where the role Venture proposer (`pt:role/venture-proposer`) sits, is its customer and owns the proposal. Whether the proposal becomes a venture is the Management Team's decision. The request event id was named by the Product Team (fourth open register, pt4-051).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Pricing options and the effect of each, for a proposed product, as advice | Options grounded in cost estimates and comparable products, checked against the team pricing limit as it would apply, with no profit participation figure (capability contract, guarantee 8; Financial Advisory 10), on the event `bss:event/pricing-advice/proposed-product-pricing-options-given` | no | When the proposers ask; *Proposed:* and the accountable role has approved the options (capability contract, guarantee 7). Read by `pt:capability/product-business-model-outline` as a `conditional` input, never a precondition of the outline or of the venture proposal (Q-089 a) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Request for pricing advice | That those proposing the product ask; asking is their choice | no | To start. On `pt:event/product-business-model-outline/proposed-product-pricing-advice-requested`, emitted by `pt:operation/product-business-model-outline/propose-business-model-outline`; consumed by `bss:operation/pricing-advice/propose-pricing-options` (fourth open register, pt4-051 a) |
| The pricing question | What is to be priced in the proposed business model. *Proposed:* Whether the business model outline is what is handed over is Open (capability entry, open question 6) | no | With the request |

## Permitted interactions

Kind of interface: a **service on request**. It is never an approval gate on the proposal (context-map design rules; policy `financial-advice-is-advisory`).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| New product & ontology proposals (Product Team) | Ask for advice, or not; use it in the business model outline, or not | Present the advice as the Management Team's decision on the proposal |
| Pricing, budgeting & expense advisory (Business Support) | Set out options and their effect for the proposed product | Authorize the product or say whether it should be authorized; give a profit participation figure for a product with no profit (Financial Advisory 10); charge for the advice |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Team pricing limit | Business Support | Applied as it would apply to the proposed product (Financial Advisory 10). Values decided (P-31); an upper dollar cap set by rule (P-03), its figure fixed at the first operating budget and reviewed by the Management Team with each yearly budget (K-18); not yet published |
| Advice (as opposed to approval) | Business Support | Governs the whole link |
| Pricing option | Business Support | `bss:term/pricing-option`; *Proposed:* what an option contains is Open (capability entry, open question 9) |
| Pricing question | Business Support | `bss:term/pricing-question`; the Required input of this contract |

## Error behaviour

Codes are raised by the capability contract ([`pricing-advice.md`](pricing-advice.md)) and defined in [`errors.md`](errors.md).

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* No pricing question has been stated | `bss.not-ready.pricing-question-not-stated` | States what is to be priced, then asks again |
| *Proposed.* The team pricing limit is not yet published with its values | `bss.undecided.delegated-limit-values` | Waits for publication; its proposal is unaffected |
| *Proposed.* The accountable role does not accept the prepared options | `bss.declined.pricing-options-not-accepted` | Nothing is given yet; the options are prepared again |

## Links

- Capability contracts on each side: [`pricing-advice.md`](pricing-advice.md); Product Team side: `pt:capability/product-business-model-outline`; `pt:operation/product-business-model-outline/propose-business-model-outline` consumes the advice (`proposed-product-pricing-options-given`).
- Specification: [`../specifications/pricing-advice.feature`](../specifications/pricing-advice.feature)
- Rules: [`../policies/financial-advice-is-advisory.md`](../policies/financial-advice-is-advisory.md); [`venture-authorization-reserved-to-the-management-team`](../../../management/knowledge-catalog/policies/venture-authorization-reserved-to-the-management-team.md)

## Open questions

1. *Decided 11 December 2026 (fourth open register, pt4-051 a):* the request event is `pt:event/product-business-model-outline/proposed-product-pricing-advice-requested`. *Settled:* `pt:operation/product-business-model-outline/propose-business-model-outline` consumes `proposed-product-pricing-options-given` (Product Team tool design).
2. Where the cost estimates come from (capability entry, open question 3).
3. *Decided 11 December 2026 (fourth open register, bss4-048 B):* `bss.undecided.pricing-advice-for-proposed-product` retires with no replacement.
4. *Settled:* the Product Team mirror row agrees ("New product & ontology proposals | Pricing advice for a proposed product, on request; the advice back (Q-089) | Two-way").
