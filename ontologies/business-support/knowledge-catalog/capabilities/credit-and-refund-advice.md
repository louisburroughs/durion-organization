---
id: bss:catalog/capability/credit-and-refund-advice
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/credit-and-refund-advice]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/product-team/knowledge-graph/graph.yaml
  - bss:catalog/policy/financial-advice-is-advisory
  - bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog
  - bss:catalog/capability/contract-obligation-advice
  - mgmt:catalog/capability/refund-and-credit-issuance
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 10)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-090)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-093)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-031, P-20, P-31, P-64, R-31)
---

# Credit and refund advice

Advises a team on the financial effect of the service credits and refunds it is considering or has promised within the team pricing limit, leaving the decision to the team.

This entry is a draft of a **candidate** capability (`props.status: candidate`, `basis: map` in the graph). Nothing here is agreed until the steward approves it. It was written for `pt:journey/budget-tracking-and-variance`, stage 2. It was decided on 7 December 2026 (Product Team, Finance 10) that this capability leaves that stage: an issued credit or refund reaches the team from the books as a cost that reduces net subscription profit, not from this advice (Open questions, 1).

## Where it sits

Subdomain **Pricing, budgeting & expense advisory**, in the **Financial Advisory** domain of the Business Support Team (`bss:subdomain/pricing-budgeting-expense-advisory`). The domain map gives the subdomain "Also advising on the financial effect of a service credit or refund." (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to six other places:

- **Customer success & accounts** (Product Team): "destination of the advice; decision on the service credit or refund". Both context maps carry the row "Advice on the financial effect of a service credit or refund" (out of Business Support, into the Product Team).
- **Team budget & P&L** (Product Team): "the effect of the credit or refund, carried in the team's budget and product P&L". No context-map row carries anything from this capability there, and none is needed for budget tracking: an issued credit or refund reaches the team from the books (Finance 10; Open questions, 1).
- **Revenue collection & billing operations** (Management Team): "issue of the credit or refund through central billing".
- **Product economics & profit participation** (Business Support, same domain): "showing of the effect on product results and profit participation". Product results reach this subdomain over the row "product results".
- **Service catalog & service levels** (Business Support): "publication of the team pricing limit that credits and refunds fall under".
- **Contract support** (Business Support, Legal): "advice on what the contract obliges for the same service credit or refund".

## Roles

All roles are candidates from the graph; none is agreed.

- **Accountable:** Service credit financial advisor (`bss:role/service-credit-financial-advisor`).
- **Contributing:** Profit participation calculator (`bss:role/profit-participation-calculator`), for the "effect of the credit or refund on the team's profit participation"; Pricing and budget advisor (`bss:role/pricing-and-budget-advisor`), for the "fit of the credit or refund within the team pricing limit and budget".
- **On the team's side:** Customer success partner (`pt:role/customer-success-partner`), who receives the advice and is named for the decision in the journeys. In `pt:journey/budget-tracking-and-variance`, stage 2, the Management Team's Billing operations specialist (`mgmt:role/billing-operations-specialist`) was named beside them; the capability leaves that stage (Finance 10).

## How it is done

Candidate, from the graph: mode **AI-autonomous** (secondary: deterministic), provider **in-house**. Reason given there: "The financial effect of a credit or refund within the limit is largely computed, and the team decides; a role reviews outcomes afterwards." Under this mode the advice reaches the team without a prior review; that is a proposal in the graph, not a decision (Open questions, 4).

## Starts when

A Product Team considers or promises a service credit or refund to a customer (`bss:journey/credit-refund-financial-effect`, trigger) and asks what it does financially. Asking is the team's choice.

It is not started by the team's budget tracking. It was decided on 7 December 2026 (Product Team, Finance 10) that the capability leaves stage 2 of `pt:journey/budget-tracking-and-variance`, "Inclusion of service credit and refund costs": an issued credit or refund reaches the team from the books as a cost that reduces net subscription profit.

## Ends when

The team has been told what the service credit or refund does to its revenue, its product P&L and its profit participation (`bss:journey/credit-refund-financial-effect`, description; the last through the P&L of the period the books record it in, P-20), as advice, and takes its own decision. The capability ends with advice handed back, never with a decision, an approval, a refusal, a credit or a refund.

## Exceptions

Settled by a recorded source:

- **The advice decides nothing.** A service credit or refund is decided in the Product Team's Customer success & accounts, within the team pricing limit (domain map, Decisions from review, "Which Product Team subdomain decides a service credit or refund for a customer?"). The team's decision stands whatever the advice says ([Financial advice is advisory](../policies/financial-advice-is-advisory.md)).
- **What the contract obliges is advised elsewhere.** Advice on credits and refunds sits "in two places, by question": the financial effect here, what the contract obliges in Contract support (domain map, Decisions from review, "Where does Business Support's advice on service credits and refunds sit?"; entry [Contract obligation advice](contract-obligation-advice.md)).
- **Nothing is issued or recorded here.** The credit or refund is issued in Revenue collection & billing operations through central billing, and the books sit with the Management Team (domain map, Decisions from review).
- **No separate limit.** Credits and refunds fall under the team pricing limit; there is no limit of their own ([policy](../policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md), point 3).
- **No charge.** Teams are not charged for the advice (domain map, scope decision "Funding").
- **A credit or refund already issued.** Its cost reaches the team's budget comparison from the books, as a cost that reduces net subscription profit; it does not come from this advice (Product Team decisions, Finance 10).
- **No product results yet.** The advice still goes out, as partial advice on the effect the credit or refund itself has on the team's revenue and budget, naming the missing inputs; nothing about a credit's effect needs a results baseline (second confirmation cycle, Q-090, 10 December 2026; an extension of Financial Advisory 5).
- **Above the team pricing limit.** The advice states the effect and that the credit or refund is above the limit, nothing more. The credit or refund takes the Go-to-Market 7 route, a request to Governance, which approves that one credit or refund as a recorded exception through `mgmt:capability/above-limit-price-decision` and does not change the limit (second confirmation cycle, Q-093; Strategy & Governance 5; `FINAL-SET.md` pt-022; mgmt2-010). The request goes from the team, never from this advice. In `bss:journey/credit-refund-financial-effect` this is the branch `above-limit-credit-or-refund` at stage 4, rejoining at stage 5 (third open register, bss3-031); the CEO decides and the Corporate secretary records the exception and returns it to the team (R-31).
- **The effect on profit participation** (decided 10 December 2026, third open register, P-20): a service credit or refund counts through the P&L. It is booked as a cost in the period the books record it, so it lowers that period's profit and the team's participation. A closed period is never reopened.
- **The limit and how a credit or refund is measured against it** (decided 10 December 2026, P-31 and P-64): a credit or refund up to one month's fees is within the team pricing limit, under an upper dollar cap The Board sets at the first operating budget. It is measured as its amount plus every other discretionary credit or refund to the same customer in the last 12 months; credits promised in the signed contract do not count.

Not settled; each is an open question:

- The limit is not yet published in the service catalog with these values, and the dollar cap is not set; until then whether a credit or refund is within it is not said (open question 5).
- What "one month's fees" is for a customer on a yearly plan or several products, and where the 12-month history of the customer's discretionary credits comes from (open question 5).
- The review afterwards finds the advice wrong.

## Rules it depends on

- [Financial advice is advisory](../policies/financial-advice-is-advisory.md) (`bss:catalog/policy/financial-advice-is-advisory`, draft): the team decides; advice never becomes approval. The same policy keeps the Management Team's limits in force.
- [The Management Team sets the delegated limits; Business Support publishes them in the service catalog](../policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md) (draft), point 3: credits and refunds fall under the team pricing limit.

Not rule entries, but recorded in the domain map's Decisions from review: the decision sits in Customer success & accounts; issuance sits in Revenue collection & billing operations; Business Support's advice sits in two places, by question. Whether the last should be a catalog rule is not decided (Open questions, 9).

## Used by

- `pt:journey/budget-tracking-and-variance`, "Tracking spend against the budget and acting on variances", **stage 2**, "Inclusion of service credit and refund costs", with Service credit and refund decisions (`pt:capability/service-credit-and-refund-decisions`) and Refund and credit issuance (`mgmt:capability/refund-and-credit-issuance`). The capability leaves this stage (Product Team decisions, Finance 10); the graph still lists it until the change is made there.
- Business Support journeys: `bss:journey/credit-refund-financial-effect` (stage 3, "Assessment of the effect on revenue, P&L and participation"; at stage 4 the branch `above-limit-credit-or-refund` uses `mgmt:capability/above-limit-price-decision`, third open register, bss3-031), `bss:journey/product-end-economics` (3), `bss:journey/contract-obligation-question` (4).
- Product Team journey: `pt:journey/service-credit-or-refund` (3).
- Management Team journey: `mgmt:journey/service-credit-or-refund-issuance` (1).

The first was examined for this draft; `bss:journey/credit-refund-financial-effect` was read for the trigger and the outcome.

## Specification

[`../specifications/credit-and-refund-advice.feature`](../specifications/credit-and-refund-advice.feature)

## Contract

[`../contracts/credit-and-refund-advice.md`](../contracts/credit-and-refund-advice.md) (draft). The context-map row for this capability is realized in [`../contracts/pricing-budgeting-expense-advisory-to-customer-success-accounts-advice-on-the-financial-effect.md`](../contracts/pricing-budgeting-expense-advisory-to-customer-success-accounts-advice-on-the-financial-effect.md) (draft).

## Evidence

The RAG holds no source on how a service credit or a refund is accounted for or taxed, in the US (federal or the states involved, which are not listed) or in Canada. This entry states no accounting or tax rule; the books and tax sit with the Management Team.

## Open questions

1. *Decided 7 December 2026 (Product Team, Finance 10):* the capability is not part of stage 2 of the tracking journey. An issued credit or refund reaches the team from the books as a cost that reduces net subscription profit, and Credit and refund advice leaves the stage.
2. **What the "financial effect" is measured in.** Since K-23 (The Board, 10 December 2026) a credit or refund is booked as a cost, so the journey's wording "effect on revenue" (stage 3) no longer fits; renaming the stage is a stage change and is left for The Board. The journey names revenue, product P&L and profit participation; the graph also names the team's budget. None is defined, and the product P&L depends on the cost allocation method, which is not defined (Product P&L reporting entry).
3. *Decided 10 December 2026 (third open register, P-20):* **how a credit or refund enters profit participation.** Through the P&L: it is booked as a cost in the period the books record it, so it lowers that period's profit and participation; a closed period is never reopened. The advice can now state that effect (contract guarantee 10). Writing the rule into the profit participation rules is `mgmt-finance-investor-relations`'s.
4. **The review afterwards.** What the Service credit financial advisor reviews, how often, and what happens when the review finds advice wrong after the team has decided, or after the credit or refund has been issued, is not recorded.
5. **Fit within the team pricing limit.** *Decided 10 December 2026 (second confirmation cycle, Q-093):* a credit or refund above the limit goes to Governance as a request (Exceptions); the Management Team's issuance entry held the same question (its open question 1). *Decided 10 December 2026 (third open register, P-31, P-64; bss3-031):* the limit is one month's fees under a dollar cap set at the first operating budget, measured as the amount plus the customer's other discretionary credits and refunds in the last 12 months (contractual credits excluded); the journey branches at stage 4 for an above-limit credit or refund. Still open: publication of the values and the dollar cap; what "one month's fees" means for a yearly plan or several products; where the 12-month history comes from (the team, or Revenue collection & billing operations). Needs `pt-customer-experience` and `mgmt-finance-investor-relations`.
6. **One answer or two.** Whether this advice and Contract support's advice reach the team as one joint answer (`bss:journey/contract-obligation-question`, stage 4) or as two (the cross-domain contract for Contract support's row, open question 3).
7. **The team's budget as an input.** The Pricing and budget advisor contributes the "fit ... within the team pricing limit and budget"; the row for this advice carries no budget, and the budget is held in Team budget & P&L, not in Customer success & accounts.
8. **Personal data.** A request may name a customer who is a person. Whether the advice needs the customer's identity at all, or only the amount and the product, is not recorded (Privacy & data protection).
9. **Whether "advice in two places, by question" should be a catalog rule**, and whether the advice is recorded, where and for how long (Records management & retention); the service level (service catalog; `bss-service-management`); the candidate role names.
10. **Final credits and refunds at a product's retirement, sale or spin-off** (`bss:journey/product-end-economics`, stage 3): who decides them is open in the Management Team's issuance entry (its open question 2), so who would ask for this advice is open too.
