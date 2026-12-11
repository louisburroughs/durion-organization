---
id: pt:catalog/policy/team-decides-service-credits-and-refunds
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [pt:capability/service-credit-and-refund-decisions, pt:subdomain/customer-success-accounts]
rule_kind: application-policy
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit
  - pt:catalog/policy/team-keeps-its-customer-contract-register
  - bss:catalog/policy/financial-advice-is-advisory
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-20, P-31, P-64, R-31, pt3-025)
---

# The team decides its customers' service credits and refunds, within the team pricing limit; central billing issues them

Draft. Not agreed until a steward approves it.

## Statement

1. **The team decides.** Whether a customer receives a service credit or refund is decided by the Product Team itself, and the decision sits in Customer success & accounts.
2. **Within the team pricing limit.** Credits and refunds fall under the team pricing limit that Governance sets and Business Support publishes in the service catalog. No separate limit exists for them.
3. **Central billing issues.** The Management Team issues the decided credit or refund through central billing, in Revenue collection & billing operations. The team issues nothing itself.
4. **Business Support advises, in two places.** Contract support advises on what the contract obliges; Pricing, budgeting & expense advisory advises on the financial effect. The team decides.
5. **How a credit or refund is measured against the limit** (draft, The Board, 10 December 2026; open register 3, P-64). A credit or refund counts as its amount plus every other discretionary credit or refund to the same customer in the last 12 months. Credits promised in the signed contract do not count.
6. **The limit's value for credits and refunds** (draft, The Board, 10 December 2026; open register 3, P-31). A credit or refund up to one month's fees is within the team pricing limit. The Management Team sets the upper dollar cap at the first operating budget (K-18). Governance sets the limit (point 2); this point records the value The Board chose, which is not yet published in the service catalog.
7. **Above the limit, the Management Team decides** (steward survey, Finance 11; open register 3, pt3-025 and R-31). The team sends the planned credit or refund to Governance as a request; the CEO decides, and the Corporate secretary records the exception and returns it to the team. The recorded exception goes to central billing together with the credit or refund.
8. **Effect on profit participation** (draft, The Board, 10 December 2026; open register 3, P-20). A credit or refund is booked as a cost in the period the books record it (Finance 10; The Board, K-23, 10 December 2026, replacing the wording "lowers revenue"), so it lowers that period's profit and profit participation. A closed period is never reopened.

## Where it comes from

- Product Team domain map, Customer Experience, Customer success & accounts: "Also deciding service credits and refunds within the team pricing limit" (`ontologies/product-team/domain-models/domain-map.md`).
- Same map, Decisions from review: "Who owns what the team owes a customer after a contract is signed (the register of signed contracts, promised service levels, service credits and refunds)? **The Product Team itself**, within delegated limits. The Management Team issues the credit or refund through central billing, and Business Support advises."
- Same table: "Which Product Team subdomain decides a service credit or refund for a customer? **Customer success & accounts.** Revenue collection & billing operations issues it through central billing and Business Support advises, as already decided."
- Same table: "Is there a separate delegated limit for service credits and refunds? **No.** Credits and refunds fall under the **team pricing limit** that Governance already sets and Business Support publishes in the service catalog."
- Same table: "Where does Business Support's advice on service credits and refunds sit? **In two places, by question.** **Contract support** advises on what the contract obliges; **Pricing, budgeting & expense advisory** advises on the financial effect."
- Product Team context map, section 4: "Customer success & accounts | Service credits and refunds the team has decided, to be issued through central billing | Out to the Management Team"; "Customer success & accounts | Advice on what a contract obliges when a service credit or refund is considered | Into the Product Team"; "Customer success & accounts | Advice on the financial effect of a service credit or refund | Into the Product Team".
- Product Team context map, section 2: "Business Support → Finance | Open host service | Advice on pricing, expenses and budgets; the team decides." and [Financial advice is advisory](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md) (Business Support Team, draft).
- [The team sets its own prices and plans, within the team pricing limit](prices-and-plans-within-the-team-pricing-limit.md), point 4 ("One limit").
- Points 5 to 8: `ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md`, section 4 (P-20, P-31, P-64: The Board accepted the recommended option; the figures are agents' Proposals The Board accepted) and section 6 (R-31); pt3-025 (section 3).

## Standing of this entry

Draft. A policy, not an invariant: Durion's choice of where a decision sits and which limit it falls under, recorded in domain maps that are themselves `status: draft`.

## What this entry does not say

- The upper dollar cap on the limit (set by the Management Team at the first operating budget (K-18)), or what "one month's fees" means exactly (which month; whether taxes count).
- Whether points 5 and 6 are published in the service catalog: until they are, no credit or refund can be checked against them.
- Whether the decision is one role's or the team's collective decision by consensus. The graph gives a candidate accountable role and a candidate mode; no domain-map line says which credit or refund matters, if any, are collective.
- Who decides the final credits or refunds when a product is retired, sold or spun off.
- What a "service credit" or a "refund" consists of; neither term is in a glossary.
- Any law on refunds, consumer protection or payment (US federal and the customers' states, which are not listed; Canada, federal and provincial): none is in the RAG, and none is stated.

## Governs

- [`../capabilities/service-credit-and-refund-decisions.md`](../capabilities/service-credit-and-refund-decisions.md)
