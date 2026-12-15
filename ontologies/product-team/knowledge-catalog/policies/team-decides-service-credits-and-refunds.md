---
id: pt:catalog/policy/team-decides-service-credits-and-refunds
status: accepted
steward: pt:role/customer-success-partner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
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
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-03, P-17)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-056, pt4-057)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-18)
---

# The team decides its customers' service credits and refunds, within the team pricing limit; central billing issues them

## Statement

1. **The team decides.** Whether a customer receives a service credit or refund is decided by the Product Team itself, and the decision sits in Customer success & accounts.
2. **Within the team pricing limit.** Credits and refunds fall under the team pricing limit that Governance sets and Business Support publishes in the service catalog. No separate limit exists for them.
3. **Central billing issues.** The Management Team issues the decided credit or refund through central billing, in Revenue collection & billing operations. The team issues nothing itself.
4. **Business Support advises, in two places.** Contract support advises on what the contract obliges; Pricing, budgeting & expense advisory advises on the financial effect. The team decides.
5. **How a credit or refund is measured against the limit** (draft, The Board, 10 December 2026; open register 3, P-64). A credit or refund counts as its amount plus every other discretionary credit or refund to the same customer in the last 12 months. Credits promised in the signed contract do not count.
6. **The limit's value for credits and refunds** (draft, The Board, 10 December 2026; open register 3, P-31). A credit or refund up to one month's fees is within the team pricing limit. The Management Team sets the upper dollar cap at the first operating budget (K-18). Governance sets the limit (point 2); this point records the value The Board chose, which is not yet published in the service catalog.
7. **Above the limit, the Management Team decides** (steward survey, Finance 11; open register 3, pt3-025 and R-31). The team sends the planned credit or refund to Governance as a request; the CEO decides, and the Corporate secretary records the exception and returns it to the team. The recorded exception goes to central billing together with the credit or refund. In the journey *Deciding a service credit or refund* this is the branch `above-limit-credit-or-refund` at stage 4 (open register 4, pt4-057).
8. **Effect on profit participation** (draft, The Board, 10 December 2026; open register 3, P-20). A credit or refund is booked as a cost in the period the books record it (Finance 10; The Board, K-23, 10 December 2026, replacing the wording "lowers revenue"), so it lowers that period's profit and profit participation. A closed period is never reopened.
9. **What "one month's fees" means** (draft, The Board, 11 December 2026; open register 4, P-17, option A). The customer's current recurring fee for one month, on the day of the request, after any agreed discount and before sales taxes. For a yearly plan it is one twelfth of the yearly fee for the current plan year. Only the fee for the product the credit or refund concerns counts. One-off fees (setup, migration, training) are left out. The dollar cap (point 10) still applies on top.
10. **The dollar cap** (draft, The Board, 11 December 2026; open register 4, P-03, option A; the Management Team sets it, K-18). The same dollar figure that caps one purchase a team makes alone caps one customer's credits and refunds over 12 months (measured as in point 5). That figure is the lower of P-31's 10% of the team's yearly budget and half of P-39's board line (2.5% of the company's annual operating budget); P-31 and P-39 here are the third open register's policies, not the fourth register's P-39 on support measures. The Management Team reviews it with each yearly budget. Its dollar amount is not known until the first operating budget and the team's budget are approved, so it is not published yet.
11. **A credit that concerns several products** (draft, The Board, 11 December 2026; open register 5, P-18, option A). A credit or refund that concerns several products is split by product, as the team states in its request, and each part is tested against that product's current monthly fee (point 9); the dollar cap (point 10) applies to the whole credit. No figure is given.

## Where it comes from

- Product Team domain map, Customer Experience, Customer success & accounts: "Also deciding service credits and refunds within the team pricing limit" (`ontologies/product-team/domain-models/domain-map.md`).
- Same map, Decisions from review: "Who owns what the team owes a customer after a contract is signed (the register of signed contracts, promised service levels, service credits and refunds)? **The Product Team itself**, within delegated limits. The Management Team issues the credit or refund through central billing, and Business Support advises."
- Same table: "Which Product Team subdomain decides a service credit or refund for a customer? **Customer success & accounts.** Revenue collection & billing operations issues it through central billing and Business Support advises, as already decided."
- Same table: "Is there a separate delegated limit for service credits and refunds? **No.** Credits and refunds fall under the **team pricing limit** that Governance already sets and Business Support publishes in the service catalog."
- Same table: "Where does Business Support's advice on service credits and refunds sit? **In two places, by question.** **Contract support** advises on what the contract obliges; **Pricing, budgeting & expense advisory** advises on the financial effect."
- Product Team context map, section 4: "Customer success & accounts | Service credits and refunds the team has decided, to be issued through central billing | Out to the Management Team"; "Customer success & accounts | Advice on what a contract obliges when a service credit or refund is considered | Into the Product Team"; "Customer success & accounts | Advice on the financial effect of a service credit or refund | Into the Product Team".
- Product Team context map, section 2: "Business Support → Finance | Open host service | Advice on pricing, expenses and budgets; the team decides." and [Financial advice is advisory](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md) (Business Support Team).
- [The team sets its own prices and plans, within the team pricing limit](prices-and-plans-within-the-team-pricing-limit.md), point 4 ("One limit").
- Points 5 to 8: `ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md`, section 4 (P-20, P-31, P-64: The Board accepted the recommended option; the figures are agents' Proposals The Board accepted) and section 6 (R-31); pt3-025 (section 3).
- Points 9 and 10: `ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md` (P-17 and P-03, The Board accepted the recommended option A on 11 December 2026; the figures are agents' Proposals, not checked against a Durion number). Point 7's above-limit branch: open register 4, pt4-057 (`FINAL-SET.md`, section 1).
- Point 11: `ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md` (P-18, The Board accepted the recommended option A on 11 December 2026; recommended by `bss-financial-advisory` and `pt-customer-experience`).

## Standing of this entry

A policy, not an invariant: Durion's choice of where a decision sits and which limit it falls under, recorded in domain maps that are themselves `status: draft`.

## What this entry does not say

- The dollar amount of the cap (point 10): it follows from budgets not yet approved. Until the Management Team sets it (K-18; P-31), `pt.undecided.credit-or-refund-against-pricing-limit` stays, narrowed (open register 4, pt4-056).
- Whether points 5, 6, 9 and 10 are published in the service catalog: until they are, no credit or refund can be checked against them.
- Whether the decision is one role's or the team's collective decision by consensus. The graph gives a candidate accountable role and a candidate mode; no domain-map line says which credit or refund matters, if any, are collective.
- Who decides the final credits or refunds when a product is retired, sold or spun off. On retirement, a refund within 30 days is a minimum that a contract or a law may raise (K-19), but no decision says where the refund is decided.
- What a "service credit" or a "refund" consists of; neither term is in a glossary.
- Any law on refunds, consumer protection or payment (US federal and the customers' states, which are not listed; Canada, federal and provincial): none is in the RAG, and none is stated.

## Governs

- [`../capabilities/service-credit-and-refund-decisions.md`](../capabilities/service-credit-and-refund-decisions.md)
