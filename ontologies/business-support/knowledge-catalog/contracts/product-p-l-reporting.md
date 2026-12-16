---
id: bss:catalog/contract/product-p-l-reporting
status: accepted
steward: bss:role/product-economics-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/product-p-l-reporting
graph_nodes: [bss:capability/product-p-l-reporting]
sources:
  - bss:catalog/capability/product-p-l-reporting
  - bss:catalog/specification/product-p-l-reporting
  - bss:catalog/policy/financial-advice-is-advisory
  - bss:catalog/contract/budget-planning-advice
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 2)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 3)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-10)
---

# Product P&L reporting: capability contract

Promises Pricing, budgeting & expense advisory, and whoever else in Financial Advisory relies on a team's product results, a product-level P&L view built by rule from the books and actuals the Management Team keeps, with costs assigned in one consistent way; and promises the Management Team that building it changes nothing in the books. Written for `bss:journey/budget-planning-advice`, stage 2; the capability's other journeys were not examined (capability entry, "Used by").

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Team books and actuals | The team's books and actuals as the Management Team keeps them (context-map row "team books & actuals"; Management glossary, "Actuals") | Accounting & financial reporting (Management Team) | *Proposed:* Open: payroll costs are recorded in each team's books (Management context map); whether what is handed over shows one person's pay is not recorded (Open question 5). Treated as "no" until then | always |
| Cost allocation method | The one method for assigning shared and direct costs to products (domain map: "consistent cost allocation"); until it is agreed, an interim method stated in the view (Financial Advisory 2) | Product economics & profit participation (Business Support; Cost allocation, same subdomain) | no | always; its content is decided as direct costs only (fifth open register, P-29 A), and the interim method applies until it is in force in Accounting & financial reporting |
| Reporting standards | The standards teams report by (context-map row "reporting standards") | Business analytics methods & training (Business Support) | no | when agreed; until then the interim method applies (Financial Advisory 2; Open question 3) |
| Report definitions | The fixed rules the view is built by (graph, reason for the mode); until they are agreed, the interim method stated in the view (Financial Advisory 2) | Product economics & profit participation; role Product economics analyst (`bss:role/product-economics-analyst`) | no | always; *Proposed:* their agreed content is Open (Open question 4) |
| The closed period the view covers | The period, once closed in the Management Team's books (Financial Advisory 1) | Accounting & financial reporting (Management Team), with the team books and actuals | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Product-level P&L view | The product's results for the team for a closed period, as the books and actuals record them, with costs assigned by the cost allocation method; when the interim method is used, the method is stated and the view is labelled provisional | Product economics & profit participation (held there) | no (*Proposed:* subject to Open question 5) |
| Product results | The same view, as the actual figures advice is grounded in (glossary, "Product results"; context-map row "product results") | Pricing, budgeting & expense advisory (Business Support; same domain); Cost driver analysis (same subdomain), for which it is the standing basis (Financial Advisory 1) | no |
| The view for the team | Carried in the message "team P&L explained", which Product results explanation sends (Financial Advisory 3) | Team budget & P&L (Product Team) | no |
| *Proposed.* Record of the view | Open (entry, open question 9) | Open | Open |

## Preconditions

1. Team books and actuals for the team have been received from Accounting & financial reporting (specification, Background; context maps, row "team books & actuals"). No capability of this journey makes it true; see Related capabilities.
2. The report definitions exist, or, until they are agreed, the interim method is stated (Financial Advisory 2; graph, reason for the mode). Their agreed content is Open.
3. The cost allocation method, or until it is agreed the interim method, is the same for every product (specification, scenario "Costs are assigned to products in one consistent way"; domain map; Financial Advisory 2). Made true by Cost allocation (`bss:capability/cost-allocation`).
4. The period the view covers has been closed in the Management Team's books (Financial Advisory 1; specification, scenario "The view is built once for each closed period").

## Guarantees

1. A product-level P&L view is built for the team by rule from the team books and actuals, and shows the product's results as they record them. Scenario: "A team's product-level P&L view is built from the books the Management Team keeps".
2. The view is available as product results to Pricing, budgeting & expense advisory. Same scenario.
3. Shared and direct costs are assigned by the same cost allocation method for every product, so results compare like with like. Scenario: "Costs are assigned to products in one consistent way".
4. The team books and actuals stay as the Management Team keeps them; no finance transaction is recorded by the Business Support Team. Scenario: "Building the view changes nothing in the books".
5. The view decides nothing: it is never an approval or a refusal, and the decision on the team's budget, prices and spending stays with the team. Scenario: "The view informs and decides nothing".
6. The view is built once for each closed period and never from a period that is not closed. Scenarios: "The view is built once for each closed period"; "No view is built from a period that is not closed" (Financial Advisory 1).
7. A planned cost is never put into the view; questions on it go to Pricing, budgeting & expense advisory. Scenario: "A planned cost is not put into the view" (Financial Advisory 1).
8. Until the cost allocation method, the report definitions and the reporting standards are agreed, the view states the interim method it was built on and is labelled provisional. Scenario: "Until the method and definitions are agreed, the view is built on a provisional method" (Financial Advisory 2).
9. Outside Financial Advisory the view is read only by the team that owns the product, the Financial controller (`mgmt:role/financial-controller`), and the Portfolio steward (`mgmt:role/portfolio-steward`) only for a portfolio decision on that product. Scenario: "Only the named readers outside Financial Advisory read the view" (third open register, R-10).

## Error behaviour

Codes are defined in [`errors.md`](errors.md). Rows 2 and 5 are covered by scenarios; no scenario covers the others; the `undecided` ones stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* No team books and actuals have been received for the team (precondition 1) | `bss.not-ready.team-books-and-actuals-not-received` | No view is built; nothing is shown as product results | Waits for the books and actuals from Accounting & financial reporting. For a product with none yet, budget, expense and funding advice go out as partial advice (Financial Advisory 5), cost driver analysis stops with `bss.not-found.no-p-l-view-built` (Financial Advisory 1), and credit and refund advice goes out as partial advice too (second confirmation cycle, Q-090, 10 December 2026; `bss.undecided.no-product-results-baseline` retires) |
| The view is asked for a period that is not closed (precondition 4) | `bss.not-ready.period-not-closed` (listed in the survey knock-on notes; replaces `bss.undecided.p-l-view-from-open-period`, Financial Advisory 1) | No view is built for that period | Waits for the period to be closed in the Management Team's books |
| *Proposed.* The view is asked for a team that has no product | `bss.undecided.p-l-view-for-team-without-product` | Open | Open: entry open question 6; see also `bss.undecided.advice-for-other-teams` (existing) |
| *Proposed.* A view is asked for and none has been built | `bss.not-found.no-p-l-view-built` | Nothing is returned as product results | Asks for the view to be built, or waits for the books |
| The view is asked for, outside Financial Advisory, by anyone other than the owning team, the Financial controller, or the Portfolio steward for a portfolio decision on that product | `bss.not-permitted.p-l-view-reader-not-named` (new, third open register, R-10; replaces the retired undecided code for P&L view readers, fifth open register, bss5-015) | The view is not handed over (guarantee 9) | Asks through the owning team, or, for a portfolio decision, through the Portfolio steward |

The cost allocation method, the report definitions or the reporting standards not being agreed is no longer an error: the view is built on the stated interim method and labelled provisional (guarantee 8; Financial Advisory 2). `bss.undecided.cost-allocation-method-not-defined` and `bss.undecided.p-l-report-definitions-not-defined` are no longer raised here. The second is to be retired (second open register confirmations, point 16, 10 December 2026); the first is replaced by `bss.not-ready.cost-allocation-method-not-in-force`, raised only by the profit participation calculation (second confirmation cycle, Q-091, 10 December 2026).

## Rules enforced

- `bss:catalog/policy/financial-advice-is-advisory`: guarantee 5.
- Business Support domain map, Decisions from review, "Who handles finance transactions?" (a decision, not a rule entry): guarantee 4.
- No rule entry exists for the consistent cost allocation behind guarantee 3; it rests on the domain map's subdomain text (Open question 2).

## Related capabilities

Edges within `bss:journey/budget-planning-advice` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/service-request-intake` | precedes | `bss:capability/product-p-l-reporting` | Stage 1 comes before stage 2. Not `requires`: the view is built once for each closed period, not on a request (Financial Advisory 1) |
| `bss:capability/product-p-l-reporting` | precedes | `bss:capability/budget-planning-advice` | Product results come first when the team has them; without them partial advice still goes out, so not `requires` (Financial Advisory 5; in the graph) |
| `bss:capability/product-p-l-reporting` | precedes | `bss:capability/expense-advice` | The same (Financial Advisory 5; in the graph) |
| `bss:capability/cost-driver-analysis` | requires | `bss:capability/product-p-l-reporting` | Outside this journey: the view is the standing basis for cost driver analysis (Financial Advisory 1; in the graph) |
| `bss:capability/product-p-l-reporting` | parallel_with | `pt:capability/revenue-and-cost-forecasting` | Same stage 2; neither is named as the other's input |
| `bss:capability/product-p-l-reporting` | parallel_with | `mgmt:capability/team-spend-reporting` | Same stage 2; neither is named as the other's input |

No edge is reported to a Management Team capability for the books: the capability that hands over the team books and actuals is not in this journey.

## Links

- Capability entry: [`../capabilities/product-p-l-reporting.md`](../capabilities/product-p-l-reporting.md)
- Specification: [`../specifications/product-p-l-reporting.feature`](../specifications/product-p-l-reporting.feature)
- Rules: [`../policies/financial-advice-is-advisory.md`](../policies/financial-advice-is-advisory.md)
- Decisions: Business Support domain map, Decisions from review, "Who handles finance transactions?" (the Management Team; Business Support keeps product economics to explain each team's numbers)
- Cross-domain contracts it relies on: [`accounting-financial-reporting-to-product-economics-profit-participation-team-books-and-actuals`](../../../management/knowledge-catalog/contracts/accounting-financial-reporting-to-product-economics-profit-participation-team-books-and-actuals.md) (the Management Team's; the row now reads "team and corporate books & actuals", bss5-051). The product results pass inside the Financial Advisory domain (a shared model), so no cross-domain contract.

## Open questions

For the steward (the answer would change a stage or a specification outcome):

1. *Decided 7 December 2026 (Financial Advisory 1):* the view is built once for each closed period, never from an open period (precondition 4; guarantees 6 and 7).
2. The cost allocation method: not defined, and Cost allocation is not a stage of this journey although guarantee 3 depends on it (entry, open question 2). Until it is agreed, the interim method applies (Financial Advisory 2; guarantee 8). *Decided 11 December 2026 (fifth open register, P-29 A):* direct costs only; corporate costs are not allocated to products. It takes effect when Accounting & financial reporting sets it out as an accounting policy (X6); until then the interim method and its "provisional" label stay. *Decided 11 December 2026 (P-09 A):* lost card chargebacks and their fees are costs of the product that made the sale, and revenue from services sold with or for a product is that product's revenue; both count in the view.

Parked:

3. The reporting standards have no content (entry, open question 3). Needs agreement from `bss-marketing-analytics-enablement`.
4. The report definitions are not recorded (entry, open question 4).
5. Whether the team books and actuals show one person's pay; if so the first input is personal data (entry, open question 5). Needs agreement from `mgmt-finance-investor-relations` and `bss-data-management-security`.
6. *Decided 7 December 2026 (Financial Advisory 3):* the view reaches a team in the message "team P&L explained", sent by Product results explanation and landing in Team budget & P&L. Its contract is `product-economics-profit-participation-to-profit-participation-allocation-profit-participation`, re-pointed to Team budget & P&L (bss-095).
7. *Settled:* the Management Team's contract for "team books & actuals" exists (Links).
8. Teams without a product (entry, open question 6); retention of the view (open question 9); the candidate mode (open question 10).
9. *Decided 10 December 2026 (third open register, R-10):* readers outside Financial Advisory (guarantee 9). No context-map row carries the view to the Financial controller's or the Portfolio steward's subdomain in the Management Team; which rows would carry those reads is listed for the cartographer and the steward, not drawn here.
