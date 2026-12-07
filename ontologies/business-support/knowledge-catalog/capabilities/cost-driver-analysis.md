---
id: bss:catalog/capability/cost-driver-analysis
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/cost-driver-analysis]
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
---

# Cost driver analysis

Identifies and measures what drives a product's costs, so the team can see which activities and resources move its results. It informs; it decides nothing about the team's spending, budget or prices.

This entry is a draft of a **candidate** capability (`props.status: candidate`, `basis: proposal` in the graph: proposed by the domain agent, not taken from a domain map). Nothing here is agreed until the steward approves it. It was written for `bss:journey/pricing-advice`, stage 3; the capability's other journeys were not examined.

## Where it sits

Subdomain **Product economics & profit participation**, in the **Financial Advisory** domain of the Business Support Team (`bss:subdomain/product-economics-profit-participation`). The domain map gives the subdomain "Explaining each team's numbers: product-level P&L with consistent cost allocation, built from the books the Management Team keeps, and calculating each team's profit participation under the Management Team's rules". The domain map does not name cost drivers; the capability is a proposal that rests on "explaining each team's numbers".

The graph relates the capability to three other places:

- **Accounting & financial reporting** (Management Team), the "source of the team books and actuals the analysis is built from". Both context maps carry the row "team books & actuals", into Business Support.
- **Pricing, budgeting & expense advisory** (Business Support, same domain), the "use of the cost drivers to ground expense and budget advice". Inside the Financial Advisory domain the two subdomains share a model (context map, "Inside each domain"); the row between them carries "product results" ("Advice is grounded in real product results").
- **Team budget & P&L** (Product Team, Finance), the "destination of the analysis, for the team's own budget decisions". It was decided on 7 December 2026 (steward survey, Financial Advisory 3) that Financial Advisory's explanations and analyses reach a Product Team as one message, "team P&L explained", landing in Team budget & P&L; the analysis travels in that message.

## Roles

All roles are candidates from the graph; none is agreed.

- **Accountable:** Product economics analyst (`bss:role/product-economics-analyst`).
- **Contributing:** Pricing and budget advisor (`bss:role/pricing-and-budget-advisor`), for the "use of the cost drivers in expense and budget advice".
- **On the asking side** in `bss:journey/pricing-advice`: the journey map names the Pricing steward (`pt:role/pricing-steward`) at stage 1; no role of the team is named at stage 3.

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**, provider **in-house**. Reason given there: "AI can find and measure drivers from the data, but causal claims that steer a team's decisions need a role's review."

## Starts when

In `bss:journey/pricing-advice` (stage 3, "Analysis of product results and cost drivers"): a Product Team has asked for pricing advice (stage 1), the published team pricing limit has been checked (stage 2), and the product's results are being analysed beside Product P&L reporting, before pricing options are prepared (stage 4).

Outside this journey the graph uses it after the product-level P&L is built for a closed period (`bss:journey/product-pl-explanation`, stage 4). It was decided on 7 December 2026 (Financial Advisory 1) that the product-level P&L view, built once for each closed period from the books, is the standing basis of the analysis: the analysis requires the view, and pricing advice requires the analysis.

## Ends when

The cost drivers of the product stand identified and measured, reviewed by the accountable role, held in Product economics & profit participation and available to Pricing, budgeting & expense advisory. The analysis reaches the team in the message "team P&L explained" (Financial Advisory 3). The capability ends with an analysis: never with a decision, an approval, a refusal or a change to the books.

## Exceptions

- **No team books and actuals have been received.** Nothing can be analysed; see the Product P&L reporting contract for the same condition.
- **The product has no actual figures yet** (a new or proposed product). Not settled; the Pricing advice and Budget planning advice entries raise the same point.
- **The cost allocation method, the report definitions or a cost driver are not defined.** The analysis is still made, on an interim method stated in the output and labelled provisional, until they are agreed (Financial Advisory 2). No cost allocation method is agreed yet (journey map, `bss:journey/product-pl-explanation`, stage 2 gap).
- **The period is not closed.** No analysis is made: there is no view for it (Financial Advisory 1).
- **The reviewing role does not accept a causal claim.** Nothing is made available as the analysis; it is prepared again. This follows the candidate mode, not a rule.
- **A driver would show one person's pay.** Payroll costs are recorded in each team's books (Management context map); whether what is handed over shows one person's pay is not recorded (Product P&L reporting contract, open question 5). Not settled; Open questions, 6.

## Rules it depends on

- [Financial advice is advisory](../policies/financial-advice-is-advisory.md) (`bss:catalog/policy/financial-advice-is-advisory`, draft): the analysis informs the team and the advice built on it; the team decides.
- [Books kept per team and consolidated](../../../management/knowledge-catalog/policies/books-kept-per-team-and-consolidated.md) (Management Team, draft): the books the analysis is built from are the Management Team's.

Not rule entries, but recorded in the domain map: finance transactions (revenue collection, accounting, payables and tax) are handled by the Management Team, and Business Support keeps product economics "to explain each team's numbers" (Decisions from review, "Who handles finance transactions?"), so this capability never records or corrects anything in the books; and teams are not charged for Business Support's services (scope decision "Funding").

No rule defines what a cost driver is or how one is measured (Open questions, 4); until one does, the interim method applies (Financial Advisory 2).

## Used by

- `bss:journey/pricing-advice`, "Advising a team on pricing", **stage 3**, "Analysis of product results and cost drivers", with Product P&L reporting.
- Other Business Support journeys (journey map; not examined): `bss:journey/product-pl-explanation` (stage 4), `bss:journey/cost-allocation-method-upkeep` (1), and the journeys whose stages read "Costing of the plan against product results" (2), "Analysis of the variance and its causes" (2) and "Economic view for the decision" (1).

## Specification

[`../specifications/cost-driver-analysis.feature`](../specifications/cost-driver-analysis.feature)

## Contract

[`../contracts/cost-driver-analysis.md`](../contracts/cost-driver-analysis.md) (draft)

## Open questions

1. *Decided 7 December 2026 (Financial Advisory 1):* the analysis rests on the view for a closed period, never on an open period. Whether a new analysis is made for every closed period or only when advice asks for one is not stated by the decision.
2. *Decided 7 December 2026 (Financial Advisory 1):* the analysis is built from the product-level P&L view (it requires the view); stage 3 of `bss:journey/pricing-advice` has an order inside it.
3. *Decided 7 December 2026 (Financial Advisory 3):* the analysis reaches the team in the message "team P&L explained", landing in Team budget & P&L. The Product Team context map's row still ends in Profit participation allocation (needs agreement from `pt-finance` and `mgmt-finance-investor-relations`).
4. **What a "cost driver" is and how one is measured.** In no glossary and in no domain map; "activities and resources" is the graph's wording only. Until it is defined, the analysis states the interim method it used and is labelled provisional (Financial Advisory 2).
5. **Which teams it is made for.** The domain map scopes financial advice to Product Teams; a team without a product has no product costs to analyse.
6. **Personal data.** Whether the team books and actuals, and so a driver, can show one person's pay. Needs agreement from `mgmt-finance-investor-relations` and `bss-data-management-security`.
7. **Is the analysis recorded, and for how long?** Retention would sit with Records management & retention (`bss-data-management-security`).
8. **The capability itself, its mode and the role names** are candidates; the capability is a proposal with no line in the domain map.
