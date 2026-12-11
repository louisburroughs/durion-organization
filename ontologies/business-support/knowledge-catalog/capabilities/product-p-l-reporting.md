---
id: bss:catalog/capability/product-p-l-reporting
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/product-p-l-reporting]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 2)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 3)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 7)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-10)
---

# Product P&L reporting

Builds each team's product-level profit-and-loss view from the books and actuals the Management Team keeps. The view is what the rest of Financial Advisory calls the team's **product results**: it informs, and decides nothing.

This entry is a draft of a **candidate** capability (`props.status: candidate`, `basis: map` in the graph). Nothing here is agreed until the steward approves it.

## Where it sits

Subdomain **Product economics & profit participation**, in the **Financial Advisory** domain of the Business Support Team (`bss:subdomain/product-economics-profit-participation`). The domain map gives the subdomain "Explaining each team's numbers: product-level P&L with consistent cost allocation, built from the books the Management Team keeps, and calculating each team's profit participation under the Management Team's rules".

The graph relates the capability to two other places:

- **Accounting & financial reporting** (Management Team, Finance & Investor Relations), the source of the team books and actuals. Both context maps carry the row: "team books & actuals", into Business Support (Business Support map); "Team books and actuals, so Business Support can explain each team's numbers" (Management map).
- **Team budget & P&L** (Product Team, Finance), the destination of the explained P&L. It was decided on 7 December 2026 (steward survey, Financial Advisory 3) that Financial Advisory's explanations reach a Product Team as one message, "team P&L explained", landing in Team budget & P&L, where Profit participation allocation and Pricing & subscriptions read it. The Product Team context map still ends the row in Profit participation allocation; that row is to be changed (needs agreement from `pt-finance` and `mgmt-finance-investor-relations`).

Inside the Financial Advisory domain, the view passes to Pricing, budgeting & expense advisory over the row "product results" ("Advice is grounded in real product results"). The two subdomains share a model (context map, "Inside each domain": Product P&L, cost allocation, budget, pricing option).

## Roles

All roles are candidates from the graph; none is agreed.

- **Accountable:** Product economics analyst (`bss:role/product-economics-analyst`). The graph's reason for the mode says a role "owns the report definitions, not each run".
- **Contributing:** Profit participation calculator (`bss:role/profit-participation-calculator`), for the reconciliation of the P&L with the profit participation base.

## How it is done

Candidate, from the graph: mode **deterministic**, provider **in-house**. Reason given there: "The P&L view is built by rule from the Management Team's books; a role owns the report definitions, not each run."

## Starts when

A period has been closed in the Management Team's books and the team books and actuals for it have been received. It was decided on 7 December 2026 (steward survey, Financial Advisory 1) that the view is built once for each closed period, from the books; it is not built on request, and it is the standing basis for cost driver analysis, which pricing advice in turn requires. In `bss:journey/budget-planning-advice` (stage 2, "Assembly of results, forecasts and recorded spend") the view already exists for the last closed period: the team assembles its product results, forecast and recorded spend and shares them with its advisor when it asks for advice (Financial Advisory 7).

## Ends when

The team's product-level P&L view exists in Product economics & profit participation and is available, as product results, to Pricing, budgeting & expense advisory. The books and actuals are as the Management Team keeps them: this capability records no transaction and changes no figure there.

## Exceptions

- **No team books and actuals have been received for the team** (for example a newly authorized product). No view is built. What stands in for product results then is not settled (the Budget planning advice entry already raises it, open question 5).
- **The period is not closed.** No view is built for it (decision, Financial Advisory 1). The Management glossary says actuals are "final for a period once that period is closed".
- **The cost allocation method, the reporting standards or the report definitions are not defined.** All three are named in recorded sources and none has content. Until they are agreed, the view is still built, on an interim method stated in the view and labelled provisional (decision, Financial Advisory 2); see Open questions, 2 to 4.
- **A planned cost** (for example a planned pay adjustment) is not in the books, so it is not in the view; planned costs go through Pricing, budgeting & expense advisory (decision, Financial Advisory 1).
- **The team has no product** (the Technical, Business Support or Management Team asking for advice on its own budget). Not settled; see Open questions, 6.

## Rules it depends on

- [Financial advice is advisory](../policies/financial-advice-is-advisory.md) (`bss:catalog/policy/financial-advice-is-advisory`, draft): the view informs the team and the advice built on it; it never becomes an approval.

Not rule entries, but recorded in the domain maps:

- The Management Team handles finance transactions: revenue collection, accounting, payables and tax. Business Support keeps product economics "to explain each team's numbers" (Business Support domain map, Decisions from review, "Who handles finance transactions?"). So this capability reads the books and never keeps them.
- The P&L is "with consistent cost allocation" (domain map, subdomain responsibility). The method is applied in Cost allocation (`bss:capability/cost-allocation`, no catalog entry yet).
- "Teams report the same way, so product economics compares like with like" (context map, row "Business analytics methods & training → Product economics & profit participation: reporting standards").

No policy or invariant entry is written for these: the first is a scope decision, and the other two have no content yet. Whether "one consistent cost allocation method" should be an invariant is for the steward (Open questions, 2).

## Used by

- `bss:journey/budget-planning-advice`, "Advising a team on its budget", **stage 2**, "Assembly of results, forecasts and recorded spend", with Revenue and cost forecasting (Product Team) and Team spend reporting (Management Team).
- Other Business Support journeys: `bss:journey/product-pl-explanation` (stages 1 and 3), `bss:journey/profit-participation-calculation` (2), `bss:journey/profit-participation-query` (4), `bss:journey/cost-allocation-method-upkeep` (5), `bss:journey/pricing-advice` (3), `bss:journey/credit-refund-financial-effect` (6), `bss:journey/new-product-economics` (4), `bss:journey/product-end-economics` (1 and 4), `bss:journey/reporting-standard-lifecycle` (3 and 6).
- Management Team journeys: `mgmt:journey/period-close` (6), `mgmt:journey/profit-participation-determination` (1), `mgmt:journey/team-spend-and-results-reporting` (3), `mgmt:journey/business-model-revision` (1), `mgmt:journey/portfolio-review-cycle` (1).
- Product Team journeys: `pt:journey/product-p-l-review` (2), `pt:journey/product-results-and-portfolio-exchange` (1).

Only the first was examined for this draft.

## Specification

[`../specifications/product-p-l-reporting.feature`](../specifications/product-p-l-reporting.feature)

## Contract

[`../contracts/product-p-l-reporting.md`](../contracts/product-p-l-reporting.md) (draft)

## Open questions

1. *Decided 7 December 2026 (steward survey, Financial Advisory 1):* the view is built once for each closed period, from the books, and never from an open period.
2. **The cost allocation method is not defined** (Product Team domain map, open question 4, on the cost-allocation and profit definitions). The domain map requires it to be consistent; what it is, and which shared costs reach a product, is not recorded. Until it is agreed, the view uses an interim method stated in the view and labelled provisional (Financial Advisory 2). What the interim method is, and who states it beyond the Product economics analyst, is not recorded. *Decided 11 December 2026 (fifth open register, P-29 A):* direct costs only; corporate costs are not allocated to products. It takes effect when Accounting & financial reporting sets it out as an accounting policy (X6); until then the interim method and its "provisional" label stay. *Decided 11 December 2026 (P-09 A):* lost card chargebacks and their fees are costs of the product that made the sale, and revenue from services sold with or for a product is that product's revenue; both count in the view.
3. **The reporting standards are not defined.** The context-map row brings them from Business analytics methods & training; no catalog entry holds them. Needs agreement from `bss-marketing-analytics-enablement`. Until they are, the interim method applies (Financial Advisory 2).
4. **The report definitions are not recorded.** The mode rests on them ("built by rule"); what lines a product-level P&L view has is not stated anywhere. Until they are, the interim method applies (Financial Advisory 2).
5. **What the team books and actuals contain.** The Management context map records payroll costs in each team's books. Whether what is handed over shows any one person's pay is not recorded; if it does, the input is personal data. Needs agreement from `mgmt-finance-investor-relations` and `bss-data-management-security`.
6. **Teams without a product.** The journey's stage 1 gap says it is not stated whether the Technical, Business Support and Management Teams use financial advice for their own budgets. A product-level P&L has no meaning for them; what replaces it is open.
7. *Decided 10 December 2026 (third open register, R-10):* **who may read the view.** Inside Financial Advisory, the Product economics analyst, the Profit participation calculator and the Pricing and budget advisor. Outside it, only the owning team (it receives the view through the message "team P&L explained", Financial Advisory 3), the Financial controller, and the Portfolio steward only for a portfolio decision on that product. Any other reader is refused (contract guarantee 9).
8. *Decided 7 December 2026 (steward survey, Financial Advisory 3):* the explained P&L arrives in Team budget & P&L. The Product Team context map's row is still to be changed.
9. **Whether the view is kept, and for how long.** Retention would sit with Records management & retention (`bss-data-management-security`).
10. **The mode and the role names are candidates.**
