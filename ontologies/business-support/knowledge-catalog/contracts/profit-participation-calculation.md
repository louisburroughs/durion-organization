---
id: bss:catalog/contract/profit-participation-calculation
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/profit-participation-calculation
graph_nodes: [bss:capability/profit-participation-calculation]
sources:
  - bss:catalog/capability/profit-participation-calculation
  - bss:catalog/specification/profit-participation-calculation
  - bss:catalog/contract/product-p-l-reporting
  - bss:catalog/contract/cost-allocation
  - bss:catalog/contract/product-economics-profit-participation-to-profit-participation-allocation-profit-participation
  - mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
  - mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 9)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 10)
---

# Profit participation calculation: capability contract

Promises a team that its profit participation is calculated under the profit participation rules in force, reviewed by a Business Support role and confirmed against the books by Accounting & financial reporting before it is issued to the team, and promises the Management Team that Business Support applies the rules without deciding, changing or adding to them, and returns the calculated allocations. It never allocates a team's share, pays anything or records anything in the books. Written for `bss:journey/new-product-economics`, stage 5, which leaves that journey by the decision of 7 December 2026 (steward survey, Financial Advisory 10); the capability's other journeys were not examined (capability entry, "Used by").

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The profit participation rules in force | The rules, with the period from which each applies (Management cross-domain contract for the rules, Exposed). What the rules contain is Open | Accounting & financial reporting (Management Team) | no | always |
| Product-level P&L view | The product's results for the team, with costs assigned by the cost allocation method (glossary, "Product-level P&L view") | Product economics & profit participation (Business Support; Product P&L reporting, same subdomain) | no (subject to the Product P&L reporting contract, open question 5) | always, for a team with a product |
| Allocated costs | The costs assigned to products by the cost allocation method (Cost allocation contract, Outputs: "checked for the profit participation calculation") | Product economics & profit participation (Cost allocation, same subdomain) | no | Open: whether they are checked apart from the view is not recorded |
| The effect of service credits and refunds on the amount | Open: the graph has the Service credit financial advisor contribute it; no rule says how (entry, open question 9) | Pricing, budgeting & expense advisory (Business Support; same domain) | no | Open |
| The period the calculation covers | Open (entry, open question 5) | Open | no | Open |
| The funding envelope of a new product | Open: how the rules treat a product still running on one is not recorded, and no context-map row carries the envelope here (entry, open question 1) | Open | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The team's profit participation | The team's share as calculated under the rules in force (context-map row "team P&L explained, profit participation"). The profit participation statement that would carry it is not defined (entry, open question 4) | Profit participation allocation (Product Team) | no: per team. Open whether it can ever name a member (entry, open question 7) |
| Calculated allocation | The same share, returned (glossary, "Calculated allocation"; context-map rows "profit rules ⇄ allocations" and "Profit participation rules out; calculated allocations back") | Accounting & financial reporting (Management Team) | no (same open point) |
| A case returned as undecided | That a case arose which no rule in force covers, or which turns on a definition that is not set | Accounting & financial reporting (Management Team) | no |
| Record of the calculation | Open (entry, open question 10) | Open | Open |

## Preconditions

1. At least one profit participation rule is in force and has been received from Accounting & financial reporting. Made true by Profit participation rule-setting (`mgmt:capability/profit-participation-rule-setting`; its cross-domain contract, Exposed), which is not a stage of this journey.
2. A product-level P&L view has been built for the team's product. Made true by Product P&L reporting (`bss:capability/product-p-l-reporting`, guarantee 1); specification, Background.
3. The costs in that view are assigned by the cost allocation method, the same for every product. Made true by Cost allocation (`bss:capability/cost-allocation`, guarantee 1).

## Guarantees

1. The team's profit participation is calculated by applying the profit participation rules in force to the product-level P&L view. Scenario: "A team's profit participation is calculated under the rules in force".
2. The team is issued its profit participation, and the calculated allocation is returned to Accounting & financial reporting. Same scenario. Which comes first is Open (Open question 2).
3. No rule is decided, changed or supplied by Business Support: a case no rule in force covers is not calculated and is returned as undecided. Scenario: "A case no rule covers is returned, not decided".
4. Nothing is calculated or issued when no rule is in force. Scenario: "Nothing is calculated when no rule is in force".
5. The calculation allocates nothing for the team, makes no payment and records nothing in the books: how a team uses its share is the team's own decision. Scenario: "The calculation allocates nothing and pays nothing".
6. Nothing is issued to a team or returned as a calculated allocation until the accountable role has approved the calculated result. This follows the capability's candidate mode in the graph ("an accountable role approves it before issue"), not a rule; no scenario covers it.

It does not guarantee a figure for a product still running on a funding envelope (Open question 1), nor that the figures are final (Open questions 2 and 3).

## Error behaviour

Codes are defined in [`errors.md`](errors.md) or in the Management Team's [`errors.md`](../../../management/knowledge-catalog/contracts/errors.md), or are new and listed in this run's notes. Scenarios cover the second and third rows only; the `undecided` ones stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No profit participation rule is in force (precondition 1) | `mgmt.not-ready.profit-participation-rules-not-in-force` (existing, Management) | Nothing is calculated or issued (guarantee 4) | Waits for the rules from Accounting & financial reporting |
| A case arises that no rule in force covers | `bss.undecided.profit-rule-does-not-cover-case` | Nothing is calculated for that case; Business Support supplies no rule (guarantee 3); the case is returned | Open: waits on the Management Team; where a returned case is taken up is not recorded |
| A rule turns on a definition that is not set (distributable profit, losses, reserves) | `mgmt.undecided.profit-definitions-not-set` (existing, Management) | Nothing is calculated on that rule | Open: Product Team domain map, open question 4 |
| The product still runs on a funding envelope, before any profit | `bss.undecided.profit-participation-of-product-on-funding-envelope` | No figure is issued as if a rule covered the case; the envelope is untouched | Open: waits on Open question 1 |
| No product-level P&L view has been built for the product (precondition 2) | `bss.not-found.no-p-l-view-built` (existing) | Nothing is calculated | Asks for the view to be built, or waits for the books |
| The cost allocation method is not defined (precondition 3) | `bss.undecided.cost-allocation-method-not-defined` (existing) | Nothing is calculated on costs assigned by a method nobody has recorded | Open: Cost allocation contract, open question 2 |
| The calculation is asked for a period that is not closed | `bss.undecided.p-l-view-from-open-period` (existing) | No figure is issued as if it were final | Open: Open question 3 |
| It is not recorded whether the Management Team confirms the figures before issue | `bss.undecided.management-confirmation-of-calculated-allocations` | The order of returning and issuing is not assumed | Open: waits on Open question 2 |
| The accountable role does not accept the calculated result | `bss.declined.profit-participation-result-not-accepted` | Nothing is issued or returned (guarantee 6) | The calculation is made again |
| A team's profit participation is asked for and none has been approved yet | `bss.not-ready.profit-participation-result-not-approved` | No unapproved figure is shown as the team's profit participation | Waits for the approval |
| A team's profit participation is asked for and none has been calculated | `bss.not-found.no-profit-participation-calculated` | Nothing is returned as the team's profit participation | Waits for the calculation |

## Rules enforced

- `mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support`: precondition 1 and guarantees 1 to 4. Honoured from this side; the rule is the Management Team's.
- Business Support domain map, Decisions from review, "Who handles finance transactions?" and scope decision "Payroll and benefits" (decisions, not rule entries): guarantee 5.
- `pt:catalog/policy/bonus-structure-within-corporate-rules`: guarantee 5 (what a team does with its share is the team's).
- The capability's candidate mode (graph): guarantee 6. A candidate, not a rule.

## Related capabilities

Edges within `bss:journey/new-product-economics` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/profit-participation-calculation` | requires | `bss:capability/product-p-l-reporting` | Precondition 2 holds only because that capability built the product-level P&L view (its guarantee 1); stage 4 before stage 5 |
| `bss:capability/profit-participation-calculation` | requires | `bss:capability/cost-allocation` | Precondition 3 holds only because that capability assigned the costs by the one method (its guarantee 1); stage 4 before stage 5 |
| `bss:capability/profit-participation-calculation` | precedes | `bss:capability/budget-planning-advice` | Stage 5 comes before stage 6 (its second use in the journey). Not `requires`: no precondition of the budget advice rests on a calculated participation |

No edge is reported to `mgmt:capability/funding-envelope-accounting` or `mgmt:capability/team-and-consolidated-bookkeeping` (stage 3): they come earlier, but only through the product-level P&L view, and the envelope is not a recorded input (Open question 1). `mgmt:capability/profit-participation-rule-setting` makes precondition 1 true and is not in this journey; that edge belongs to the journeys both are used in.

## Links

- Capability entry: [`../capabilities/profit-participation-calculation.md`](../capabilities/profit-participation-calculation.md)
- Specification: [`../specifications/profit-participation-calculation.feature`](../specifications/profit-participation-calculation.feature)
- Rules: [`profit-participation-rules-set-by-management-applied-by-business-support`](../../../management/knowledge-catalog/policies/profit-participation-rules-set-by-management-applied-by-business-support.md); [`bonus-structure-within-corporate-rules`](../../../product-team/knowledge-catalog/policies/bonus-structure-within-corporate-rules.md)
- Decisions: Management domain map, Decisions from review, "Who owns the profit participation rules?" (Accounting & financial reporting; Business Support applies them); Business Support domain map, Decisions from review, "Who handles finance transactions?"
- Cross-domain contracts it relies on: [`accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules`](../../../management/knowledge-catalog/contracts/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules.md) (Management Team; the rules in, the calculated allocations back); [`product-economics-profit-participation-to-profit-participation-allocation-profit-participation.md`](product-economics-profit-participation-to-profit-participation-allocation-profit-participation.md) (written in this run; the profit participation out to a Product Team). The product-level P&L view and the allocated costs pass inside the same subdomain, so no cross-domain contract.

## Open questions

For the steward (the answer would change a stage or a specification outcome):

1. How the profit rules treat a product still running on a funding envelope, before profit (entry, open question 1; the journey's gap on stage 5). Decides what stage 5 produces for a new product, and so the first scenario for this journey. Needs agreement from `mgmt-finance-investor-relations`.
2. Whether the Management Team confirms the calculated figures before they are issued to a team (entry, open question 3). Would put a Management Team step between calculation and issue, and fix the order in guarantee 2.
3. When the calculation is made, when a new product enters it, and whether it may rest on a period that is not closed (entry, open questions 5 and 6).

Parked:

4. The profit participation rules and the definitions they turn on are not recorded (entry, open question 2).
5. The profit participation statement is not defined (entry, open question 4).
6. Whether a calculated allocation can name a member; if so both outputs are personal data and this contract's column changes (entry, open question 7). Needs agreement from `mgmt-finance-investor-relations` and `bss-data-management-security`.
7. Teams without a product, and the destinations with no context-map row: Business Support's own Team budget & profit-share allocation and the Management Team's (entry, open question 8). The Technical Team's row ("profit participation", out to the team) exists and has no cross-domain contract; it is not this journey's hand-over and was not written.
8. How service credits and refunds enter the amount (entry, open question 9).
9. Record and retention of the result (entry, open question 10); the candidate mode and role names (open question 12).
10. The Management cross-domain contract asks who governs the returning half, the calculated allocations (its open question 2). This contract states what Business Support returns (Outputs; guarantee 2); whether that needs a contract of its own here is not decided.
