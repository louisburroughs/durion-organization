---
id: bss:catalog/contract/cost-driver-analysis
status: accepted
steward: bss:role/product-economics-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/cost-driver-analysis
graph_nodes: [bss:capability/cost-driver-analysis]
sources:
  - bss:catalog/capability/cost-driver-analysis
  - bss:catalog/specification/cost-driver-analysis
  - bss:catalog/policy/financial-advice-is-advisory
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - bss:catalog/contract/product-p-l-reporting
  - bss:catalog/contract/pricing-advice
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 2)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 3)
---

# Cost driver analysis: capability contract

Promises Pricing, budgeting & expense advisory, and whoever else in Financial Advisory relies on it, an analysis of what drives a product's costs, built on the product-level P&L view for a closed period and reviewed by the accountable role before anyone relies on it; promises the team that the analysis reaches it in the message "team P&L explained"; and promises the Management Team that making it changes nothing in the books. Written for `bss:journey/pricing-advice`, stage 3; the capability's other journeys were not examined (capability entry, "Used by").

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Team books and actuals | The team's books and actuals as the Management Team keeps them (context-map row "team books & actuals"; glossary, "Team books and actuals") | Accounting & financial reporting (Management Team) | *Proposed:* Open: whether what is handed over shows one person's pay is not recorded (Open question 6). Treated as "no" until then | always |
| Product-level P&L view | The product's results for a closed period with costs assigned by the cost allocation method (glossary, "Product-level P&L view") | Product economics & profit participation (Product P&L reporting, same subdomain) | no | always: the standing basis of the analysis (Financial Advisory 1) |
| The product and the closed period analysed | Which product, and which closed period of its costs (the period of the view) | Product economics & profit participation (the view) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* Proposed cost driver analysis | The drivers found and their measured effect, awaiting review | Product economics analyst (`bss:role/product-economics-analyst`) | no (subject to Open question 6) |
| Cost driver analysis | What drives the product's costs and how much each driver moves them, as reviewed (specification, scenario 1). What a driver is and how it is measured is Open (Open question 4); until it is agreed, the interim method is stated and the analysis is labelled provisional (Financial Advisory 2) | Product economics & profit participation (held there); Pricing, budgeting & expense advisory (same domain), to ground advice | no (subject to Open question 6) |
| The analysis for the team | The reviewed analysis, carried in the message "team P&L explained" that Product results explanation sends (Financial Advisory 3) | Team budget & P&L (Product Team) | no |
| *Proposed.* Record of the analysis | Open (entry, open question 7) | Open | Open |

## Preconditions

1. Team books and actuals for the team have been received from Accounting & financial reporting (specification, Background; context maps, row "team books & actuals"). No capability of this journey makes it true.
2. The product is stated; in this journey it follows from the team's request for pricing advice (journey map, stage 1).
3. A product-level P&L view has been built for the product for a closed period. Made true by Product P&L reporting (`bss:capability/product-p-l-reporting`, its guarantees 1 and 6; Financial Advisory 1).

## Guarantees

1. The analysis shows what drives the product's costs and how much each driver moves them, and rests on the product-level P&L view for a closed period, built from the team books and actuals as the Management Team keeps them. Scenario: "The cost drivers of a product are identified and measured from the books the Management Team keeps".
2. Once reviewed, the analysis is available to Pricing, budgeting & expense advisory to ground pricing, expense and budget advice. Same scenario; graph edge "use of the cost drivers to ground expense and budget advice".
3. *Proposed.* Nothing is made available as the analysis until the accountable role has reviewed and accepted it. Scenario: "The analysis is reviewed before anyone relies on it". This follows the capability's candidate mode in the graph, not a rule.
4. The team books and actuals stay as the Management Team keeps them; no finance transaction is recorded by the Business Support Team. Scenario: "Analysing the costs changes nothing in the books".
5. The analysis decides nothing: it is never an approval or a refusal, and the decision on the team's prices, budget and spending stays with the team. Scenario: "The analysis informs and decides nothing".
6. Until the cost allocation method, the report definitions and the definition of a cost driver are agreed, the analysis states the interim method it was made on and is labelled provisional. Scenario: "Until a method is agreed, the analysis is labelled provisional" (Financial Advisory 2).
7. Once reviewed, the analysis reaches the team in the message "team P&L explained", landing in Team budget & P&L. Scenario: "The analysis reaches the team in the explained P&L" (Financial Advisory 3).

It does not guarantee that costs analysed on the interim method compare like with like with the agreed method's.

## Error behaviour

Codes are defined in [`errors.md`](errors.md). No scenario covers any of these except the review (scenario 2); the handling is *Proposed:* shape only, and the `undecided` ones stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* No team books and actuals have been received for the team (precondition 1) | `bss.not-ready.team-books-and-actuals-not-received` (existing) | No analysis is prepared | Waits for the books and actuals from Accounting & financial reporting |
| *Proposed.* No product-level P&L view has been built for the product (precondition 3), for example because the period is not closed, or because the product has no actual figures yet (a proposed or pre-profit product) | `bss.not-found.no-p-l-view-built` (existing) | No analysis is prepared; no driver is given as if a baseline of actual figures existed | Waits for the view for the closed period (Financial Advisory 1). For a product with no actual figures, pricing advice rests on cost estimates and comparable products instead (Financial Advisory 10) |
| *Proposed.* The accountable role does not accept the proposed analysis | `bss.declined.cost-driver-analysis-not-accepted` | Nothing is made available as the analysis (guarantee 3) | The analysis is prepared again |
| *Proposed.* The analysis is asked for and it has been proposed and not yet reviewed | `bss.not-ready.cost-driver-analysis-not-approved` | Nothing is returned as the analysis (guarantee 3) | Waits for the review |
| *Proposed.* The analysis is asked for and none has been made | `bss.not-found.no-cost-driver-analysis-made` | Nothing is returned | Asks for the analysis to be made, or waits for the books |
| *Proposed.* The analysis is asked for a team that has no product, or that is not a Product Team | `bss.undecided.advice-for-other-teams` (existing) | Open | Open: entry open question 5 |

An undefined cost allocation method or cost driver is no longer an error: the analysis is made on the stated interim method and labelled provisional (guarantee 6; Financial Advisory 2). The period is that of the view (Financial Advisory 1), and the hand-over to the team is settled (Financial Advisory 3). `bss.undecided.cost-driver-analysis-period`, `bss.undecided.cost-driver-definition` and `bss.undecided.cost-driver-analysis-handover-to-team` are no longer raised here, and are to be retired (second open register confirmations, point 16, 10 December 2026). A product with no actual figures has no view for a closed period, so the analysis stops with `bss.not-found.no-p-l-view-built` (Financial Advisory 1), and its pricing advice rests on estimates instead (Financial Advisory 10); `bss.undecided.no-product-results-baseline` is no longer raised here.

## Rules enforced

- `bss:catalog/policy/financial-advice-is-advisory`: guarantee 5.
- `mgmt:catalog/policy/books-kept-per-team-and-consolidated`: guarantee 4, honoured from this side; the rule is the Management Team's.
- Business Support domain map, Decisions from review, "Who handles finance transactions?" (a decision, not a rule entry): guarantee 4.
- No rule entry exists for what a cost driver is or how it is measured (Open question 4).

## Related capabilities

Edges within `bss:journey/pricing-advice` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/service-request-intake` | precedes | `bss:capability/cost-driver-analysis` | Stage 1 comes before stage 3. Not `requires`: nothing says an analysis is made only on a recorded request |
| `bss:capability/delegated-limits-publication` | precedes | `bss:capability/cost-driver-analysis` | Stage 2 comes before stage 3; the analysis uses no limit |
| `bss:capability/cost-driver-analysis` | requires | `bss:capability/product-p-l-reporting` | Precondition 3: the view is the standing basis of the analysis (Financial Advisory 1; in the graph) |
| `bss:capability/pricing-advice` | requires | `bss:capability/cost-driver-analysis` | Pricing advice requires the analysis (Financial Advisory 1; in the graph) |

No edge is reported to `mgmt:capability/delegated-limit-setting` (stage 2) or to the Product Team capabilities of stages 4 and 5: no source relates them to this capability beyond the order of the stages.

## Links

- Capability entry: [`../capabilities/cost-driver-analysis.md`](../capabilities/cost-driver-analysis.md)
- Specification: [`../specifications/cost-driver-analysis.feature`](../specifications/cost-driver-analysis.feature)
- Rules: [`../policies/financial-advice-is-advisory.md`](../policies/financial-advice-is-advisory.md); [`books-kept-per-team-and-consolidated`](../../../management/knowledge-catalog/policies/books-kept-per-team-and-consolidated.md)
- Decisions: Business Support domain map, Decisions from review, "Who handles finance transactions?"; scope decision "Funding" (no charges to teams)
- Related contracts: [`product-p-l-reporting.md`](product-p-l-reporting.md); [`pricing-advice.md`](pricing-advice.md)
- Cross-domain contracts it relies on: [`accounting-financial-reporting-to-product-economics-profit-participation-team-books-and-actuals`](../../../management/knowledge-catalog/contracts/accounting-financial-reporting-to-product-economics-profit-participation-team-books-and-actuals.md) (the Management Team's). The use by Pricing, budgeting & expense advisory is inside the Financial Advisory domain (a shared model). The analysis reaches a team in the message "team P&L explained" (Financial Advisory 3); its cross-domain contract is [`product-economics-profit-participation-to-team-budget-profit-participation.md`](product-economics-profit-participation-to-team-budget-profit-participation.md).

## Open questions

For the steward (the answer would change a stage or a specification outcome):

1. *Decided 7 December 2026 (Financial Advisory 1):* the analysis rests on the view for a closed period (precondition 3). Whether a new analysis is made for every closed period or only when advice asks for one is not stated.
2. *Decided 7 December 2026 (Financial Advisory 1):* the analysis is built from the product-level P&L view; it `requires` Product P&L reporting.
3. *Decided 7 December 2026 (Financial Advisory 3):* the analysis reaches the team in "team P&L explained", landing in Team budget & P&L (guarantee 7).

Parked:

4. What a cost driver is and how one is measured (entry, open question 4).
5. Teams without a product, and teams other than Product Teams (entry, open question 5).
6. Whether the team books and actuals, and so a driver, can show one person's pay (entry, open question 6). Needs agreement from `mgmt-finance-investor-relations` and `bss-data-management-security`.
7. Record and retention of the analysis; the candidate mode (entry, open questions 7 and 8).
8. *Settled:* the Management Team's contract for "team books & actuals" exists ([`accounting-financial-reporting-to-product-economics-profit-participation-team-books-and-actuals`](../../../management/knowledge-catalog/contracts/accounting-financial-reporting-to-product-economics-profit-participation-team-books-and-actuals.md)).
