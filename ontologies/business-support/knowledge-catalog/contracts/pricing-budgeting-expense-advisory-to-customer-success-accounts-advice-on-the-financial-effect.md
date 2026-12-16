---
id: bss:catalog/contract/pricing-budgeting-expense-advisory-to-customer-success-accounts-advice-on-the-financial-effect
status: accepted
steward: bss:role/service-credit-financial-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/pricing-budgeting-expense-advisory
  to: pt:subdomain/customer-success-accounts
  carries: Advice on the financial effect of a service credit or refund
  maps:
    - ontologies/business-support/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - bss:subdomain/pricing-budgeting-expense-advisory
  - pt:subdomain/customer-success-accounts
sources:
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - bss:catalog/capability/credit-and-refund-advice
  - bss:catalog/specification/credit-and-refund-advice
  - bss:catalog/policy/financial-advice-is-advisory
  - bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-090)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-093)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-20, P-31, P-64)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-045, P-03, P-17)
---

# Pricing, budgeting & expense advisory to Customer success & accounts, advice on the financial effect: cross-domain contract

Promises a Product Team that considers or has promised a service credit or refund, and asks, advice on its financial effect, with the decision staying the team's own.

## Context-map link realized

- Business Support context map, section 4, Product Teams: "Pricing, budgeting & expense advisory | Advice on the financial effect of a service credit or refund | Out to the team" (`ontologies/business-support/domain-models/context-map.md`).
- Product Team context map, Business Support Team: "Customer success & accounts | Advice on the financial effect of a service credit or refund | Into the Product Team" (`ontologies/product-team/domain-models/context-map.md`).

The two maps word it the same. Both give one direction only (out of Business Support); neither says how the team's request reaches Pricing, budgeting & expense advisory (open question 1).

Not this link: the row "pricing, expense, budget and funding advice" runs to Team budget & P&L and has its own contract ([`pricing-budgeting-expense-advisory-to-team-budget-pl-advice.md`](pricing-budgeting-expense-advisory-to-team-budget-pl-advice.md)).

## Owner

Pricing, budgeting & expense advisory (Business Support Team, Financial Advisory) owns the meaning of the advice that is exposed. Customer success & accounts (Product Team) is its customer and owns the decision on the credit or refund. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Advice on the financial effect | What the service credit or refund does to the team's costs, product P&L and profit participation | *Proposed:* Open: yes where the request names a customer who is a person; flagged yes until decided | When the team asks (specification, scenario "A team is told the financial effect of a service credit or refund"). *Proposed:* Service level: Open |
| Advice on the effect on profit participation | That the credit or refund is booked as a cost in the period the books record it, and so lowers that period's profit and the team's participation; a closed period is never reopened (capability contract, guarantee 10; third open register, P-20) | no | With the advice on the financial effect, when the team asks |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Request for advice | That the team asks | *Proposed:* Open, as above | To start; asking is the team's choice |
| The service credit or refund | What the team is considering or has promised | *Proposed:* Open, as above | With the request |
| The customer's discretionary credits and refunds in the last 12 months, as a total | Stated by the team, leaving out credits promised in the signed contract (P-64); the advice says it rests on the team's figure (fourth open register, bss4-045) | *Proposed:* Open, as above | With the request, when the team asks whether the credit or refund is within the team pricing limit |

The product results the advice rests on do not cross this link: they come from Product economics & profit participation inside Business Support.

## Permitted interactions

Kind of interface: a **service the team requests**. It is never a routine approval gate (context-map design rules; policy `financial-advice-is-advisory`).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Customer success & accounts (Product Team) | Ask for advice, or not; decide the service credit or refund within the team pricing limit, with or against the advice; send one above the limit to Governance as a request (Go-to-Market 7; Q-093) | Treat the advice as a decision, an approval or a refusal; go beyond the team pricing limit on the strength of the advice |
| Pricing, budgeting & expense advisory (Business Support) | Say what the credit or refund does financially | Decide, approve or refuse a credit or refund; issue one or record one in the books; advise on what the contract obliges (that sits in Contract support); charge the team for the advice; make its advice a condition of the team's decision |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Team pricing limit | Business Support | Credits and refunds fall under it. The Management and Product Team glossaries hold the same term. For a credit or refund: up to one month's fees under a dollar cap the Management Team sets (K-18), measured on the customer's 12-month total of discretionary credits and refunds (third open register, P-31, P-64). One month's fees is the current recurring monthly fee (a yearly plan's one twelfth), for the product concerned only, after agreed discount and before sales taxes (fourth open register, P-17); the cap is the P-03 rule, with no dollar amount until the first operating budget; not yet published |
| Product results | Business Support | |
| Advice (as opposed to approval) | Business Support | Governs the whole link |
| Service credit; Refund (to a customer) | Product Team | Decided in Customer success & accounts within the team pricing limit; issued by central billing |
| Financial effect (of a service credit or refund) | Business Support | *Proposed:* What it is measured in is Open |

## Error behaviour

Codes are raised by the capability contract and defined in [`errors.md`](errors.md).

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* The credit or refund is not stated | `bss.not-ready.credit-or-refund-not-stated` | States it, then asks again |
| There are no actual product results | None: not an error. Partial advice on the effect of the credit or refund itself on the team's costs and budget goes out, naming the missing inputs (capability contract, guarantee 8). It replaces `bss.undecided.no-product-results-baseline` on this link (second confirmation cycle, Q-090) | Reads the partial advice; its decision stays its own |
| The team asks for the credit or refund to be decided | `bss.declined.financial-effect-advice-decides-nothing` | Decides itself |
| The team asks here what the contract obliges | `bss.declined.contract-obligation-advised-in-contract-support` | Asks Contract support |
| The credit or refund would fall above the team pricing limit | None: not an error. The advice states the effect and that it is above the limit (capability contract, guarantee 9). It replaces `bss.undecided.credit-or-refund-outside-pricing-limit` on this link (second confirmation cycle, Q-093) | If it still wants the credit or refund, sends it to Governance as a request (Go-to-Market 7; `mgmt:capability/above-limit-price-decision`) |

## Links

- Capability contracts on each side: [`credit-and-refund-advice.md`](credit-and-refund-advice.md); Product Team side: the capability the graph names for the decision is [`service-credit-and-refund-decisions`](../../../product-team/knowledge-catalog/contracts/service-credit-and-refund-decisions.md).
- Specifications: [`../specifications/credit-and-refund-advice.feature`](../specifications/credit-and-refund-advice.feature)
- Rules: [`../policies/financial-advice-is-advisory.md`](../policies/financial-advice-is-advisory.md); [`../policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md`](../policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md)
- Decisions: Business Support domain map, Decisions from review, "Where does Business Support's advice on service credits and refunds sit?"; "Which Product Team subdomain decides a service credit or refund for a customer?"; "Is there a separate delegated limit for service credits and refunds?"

## Open questions

1. *Proposed.* The row is one-way. How the request reaches Pricing, budgeting & expense advisory (the service catalog's request intake is stage 1 of `bss:journey/credit-refund-financial-effect`) is not carried by a row.
2. *Decided 7 December 2026 (Product Team, Finance 10):* nothing from this advice goes to Team budget & P&L, and no row is needed there; an issued credit or refund reaches the team's budget tracking from the books, as a cost (capability contract, guarantee 7).
3. Whether this advice and Contract support's advice (its own row) reach the team as one joint answer or as two.
4. Whether the team's decision, or the credit or refund as issued, is reported back so that the effect shows in product results: not recorded.
5. *Proposed.* Privacy requirements for a request that names a customer who is a person are not written (Privacy & data protection).
