---
id: pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [pt:capability/price-setting, pt:capability/plan-and-subscription-design, pt:subdomain/pricing-subscriptions]
rule_kind: application-policy
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md
  - bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog
  - bss:catalog/policy/financial-advice-is-advisory
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-022)
---

# The team sets its own prices and plans, within the team pricing limit

Draft. Not agreed until a steward approves it.

## Statement

1. **The team decides.** A Product Team sets the prices and plans of its own product. Product pricing within limits is delegated to the team.
2. **Within the limit.** Prices and plans are set within the Management Team's pricing limits. The team does not set, change or waive the limit: the Management Team sets it, in Governance, and Business Support publishes it in the service catalog.
3. **Advice stays advice.** Business Support advises on pricing; the team decides, and the advice never becomes approval.
4. **One limit.** Service credits and refunds fall under the same team pricing limit; no separate limit exists for them.
5. **A price outside the limit.** The team sends it to Governance as a request. Governance's answer approves that one price (or credit or refund) as a recorded exception and does not change the limit. A change of the limit is a separate act under Governance's reserved authority, published by Business Support, after which prices are re-checked (open register pt-022).

## Where it comes from

- Product Team domain map, Go-to-Market, Pricing & subscriptions: "Setting prices and plans within the Management Team's pricing limits." (`ontologies/product-team/domain-models/domain-map.md`)
- Same map, "What the team decides, and what is reserved", delegated: "decide the marketing approach and product pricing within limits".
- Same map, Decisions from review: "Is there a separate delegated limit for service credits and refunds? **No.** Credits and refunds fall under the **team pricing limit** that Governance already sets and Business Support publishes in the service catalog."
- Product Team context map, section 2: "Business Support → Finance | Open host service | Advice on pricing, expenses and budgets; the team decides."
- Management domain map: "Setting limits for outside buying, delegated contract signature and team pricing | Governance".
- [Business Support policy on the delegated limits](../../../business-support/knowledge-catalog/policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md) (points 1 to 3) and [Financial advice is advisory](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md).

## Standing of this entry

Draft. A policy, not an invariant: Durion's choice of what is delegated and where the limit is set, recorded in domain maps that are themselves `status: draft`. The value of the limit would be a `configurable-policy` of the Management Team; none is defined, so no entry states one.

## What this entry does not say

- What the limit measures (a floor, a ceiling, a discount, a margin) or its value. Neither is defined (Product Team domain map, open question 1).
- That the team agrees prices and plans by consensus. The journey *Introducing or changing prices and plans* has "Team agreement of prices and plans" (stage 5) and the team's collective matters are decided by [consensus, never by voting](../invariants/consensus-not-voting.md); no domain-map line says which pricing matters are collective, so the capability entries carry it as a reading, not this rule.
- Whether a discount or non-standard term agreed with one customer counts against the limit.
- Any law on pricing (US or Canada): none is in the RAG.

## Governs

- [`../capabilities/price-setting.md`](../capabilities/price-setting.md)
- [`../capabilities/plan-and-subscription-design.md`](../capabilities/plan-and-subscription-design.md)
- Used by [`../capabilities/billing-service-configuration.md`](../capabilities/billing-service-configuration.md) and [`../capabilities/subscription-order-handling.md`](../capabilities/subscription-order-handling.md).
