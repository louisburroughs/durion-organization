---
id: bss:catalog/contract/cost-allocation
status: accepted
steward: bss:role/product-economics-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/cost-allocation
graph_nodes: [bss:capability/cost-allocation]
sources:
  - bss:catalog/capability/cost-allocation
  - bss:catalog/specification/cost-allocation
  - bss:catalog/policy/financial-advice-is-advisory
  - bss:catalog/contract/product-p-l-reporting
  - mgmt:catalog/contract/cash-flow-and-treasury-management
  - mgmt:catalog/contract/pay-and-reward-decisions
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 2)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 10)
---

# Cost allocation: capability contract

Promises whoever in Financial Advisory builds on allocated costs that shared and direct costs in the books for a closed period are assigned to every product by the same cost allocation method (until one is agreed, by a stated interim method, labelled provisional), and promises the Management Team that applying the method changes nothing in the books and decides nothing. Written for `mgmt:journey/yearly-pay-rate-adjustment`, stage 2; by the decision of 7 December 2026 (steward survey, Financial Advisory 1) that use ends, because a planned pay adjustment is costed in Pricing, budgeting & expense advisory, not here. The capability's other journeys were not examined (capability entry, "Used by").

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Cost allocation method | The one agreed method for assigning shared and direct costs to products (Business Support glossary, "Cost allocation method"); until it is agreed, an interim method stated in the output (Financial Advisory 2) | Accounting & financial reporting (Management Team), where the method is set as an accounting policy, with Business Support advising on it and applying it (Management decision, Finance & Investor Relations 10); held for use in Product economics & profit participation. Its content is decided: direct costs only (fifth open register, P-29 A); until Accounting & financial reporting puts it in force as an accounting policy, the interim method applies (Financial Advisory 2) | no | always |
| The costs to be assigned | Shared and direct costs as the team books and actuals record them (context-map row "team books & actuals") | Accounting & financial reporting (Management Team) | *Proposed:* Open: payroll costs are recorded in each team's books (Management context map); whether what is handed over shows one person's pay is not recorded (Open question 4). Treated as "no" until then | always; costs in the books only (Financial Advisory 1) |
| Reporting standards | The standards teams report by (context-map row "reporting standards") | Business analytics methods & training (Business Support) | no | when agreed; until then the interim method applies (Financial Advisory 2) |
| The closed period the costs belong to | The period, once closed in the Management Team's books (Financial Advisory 1) | Accounting & financial reporting (Management Team) | no | always |

A planned cost, the cost of the proposed yearly inflation adjustment included, is not an input (Financial Advisory 1).

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Allocated costs | The costs handed over, assigned to products by the cost allocation method; while the interim method is used, the method is stated and the allocation is labelled provisional | Product economics & profit participation (held there; used by Product P&L reporting and checked for the profit participation calculation) | no (subject to Open question 4) |
| *Proposed.* Record of the allocation | Open (entry, open question 7) | Open | Open |

## Preconditions

1. A cost allocation method, or until one is agreed an interim method stated in the output, is the same for every product (domain map, "consistent cost allocation"; Financial Advisory 2). The agreed method is set in Accounting & financial reporting (Management Team) as an accounting policy, which needs the Management Team's consensus when it is material (Finance & Investor Relations 10); Business Support advises on it in the journey `bss:journey/cost-allocation-method-upkeep`. Its content is decided as direct costs only (fifth open register, P-29 A); until it is in force in Accounting & financial reporting, the interim method applies.
2. The costs to be assigned have been received as the books record them for a period that has been closed (specification; context maps, row "team books & actuals"; Financial Advisory 1).

## Guarantees

1. Shared and direct costs are assigned to every product by the same cost allocation method, so allocated costs compare like with like. Scenario: "Costs are assigned to every product by the same method".
2. The books stay as the Management Team keeps them; no finance transaction is recorded by the Business Support Team. Scenario: "Applying the method changes nothing in the books".
3. The allocated costs follow the method as it was agreed; applying the method never changes it. Scenario: "The method is applied as it stands".
4. An allocation decides nothing: it sets no pay rate and it is never an approval or a refusal of a pay rate or of a team's budget. Scenario: "An allocation informs and decides nothing".
5. A planned cost, a planned pay adjustment included, is never allocated; the question goes to Pricing, budgeting & expense advisory. Scenario: "A planned cost is not allocated" (Financial Advisory 1).
6. Costs of a period that is not closed are not allocated. Scenario: "Costs of a period that is not closed are not allocated" (Financial Advisory 1).
7. Until a method is agreed, every product's costs are assigned by the same interim method, which is stated in the allocation, and the allocation is labelled provisional. Scenario: "Until a method is agreed, costs are assigned by a provisional method" (Financial Advisory 2).

## Error behaviour

Codes are defined in [`errors.md`](errors.md). Rows 2 and 3 are covered by the scenarios "A planned cost is not allocated" and "Costs of a period that is not closed are not allocated"; no scenario covers the others, and the `undecided` ones stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The costs to be assigned have not been received from the books (precondition 2) | `bss.not-ready.team-books-and-actuals-not-received` (existing) | No allocation is made | Waits for the books and actuals from Accounting & financial reporting |
| An allocation is asked for a planned cost that is not in the books, the cost of the proposed yearly inflation adjustment included | `bss.declined.planned-cost-not-allocated` (survey knock-on notes; replaces `bss.undecided.cost-allocation-of-planned-cost`, Financial Advisory 1) | No planned cost is shown as allocated to a product, a budget or a P&L (guarantee 5) | Asks Pricing, budgeting & expense advisory |
| The costs are for a period that is not closed | `bss.not-ready.period-not-closed` (survey knock-on notes; replaces `bss.undecided.cost-allocation-from-open-period`, Financial Advisory 1) | No allocation is made (guarantee 6) | Waits for the period to be closed |
| *Proposed.* Allocated costs are asked for and no allocation has been made | `bss.not-found.no-cost-allocation-made` | Nothing is returned as allocated costs | Asks for the allocation to be made, or waits for the method and the costs |
| *Proposed.* Allocated costs are asked for by a reader no source names | `bss.undecided.cost-allocation-readers` | The allocated costs are not handed over | Open: Open question 5 |

## Rules enforced

- `bss:catalog/policy/financial-advice-is-advisory`: guarantee 4.
- Business Support domain map, Decisions from review, "Who handles finance transactions?" (a decision, not a rule entry): guarantee 2.
- `mgmt:catalog/policy/published-roles-and-base-pay`: guarantee 4 (applying the method sets no pay rate).
- Business Support domain map, subdomain text "consistent cost allocation" (no rule entry; the method's content is P-29 A, direct costs only): precondition 1, guarantee 1.
- The capability's candidate mode (graph: "a person with AI help is needed only when the method itself is revised"): guarantee 3. A candidate, not a rule.

## Related capabilities

The four edges in `mgmt:journey/yearly-pay-rate-adjustment` were removed (Financial Advisory 1).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/profit-participation-calculation` | requires | `bss:capability/cost-allocation` | The calculation checks allocated costs (entry, Roles: contributing role) |

Outside this journey, the Product P&L reporting contract's precondition 3 names this capability; that edge belongs to the journeys both are used in and is not reported here.

## Links

- Capability entry: [`../capabilities/cost-allocation.md`](../capabilities/cost-allocation.md)
- Specification: [`../specifications/cost-allocation.feature`](../specifications/cost-allocation.feature)
- Rules: [`../policies/financial-advice-is-advisory.md`](../policies/financial-advice-is-advisory.md)
- Decisions: Business Support domain map, Decisions from review, "Who handles finance transactions?" (the Management Team; Business Support keeps product economics to explain each team's numbers)
- Cross-domain contracts it relies on: [`accounting-financial-reporting-to-product-economics-profit-participation-team-books-and-actuals`](../../../management/knowledge-catalog/contracts/accounting-financial-reporting-to-product-economics-profit-participation-team-books-and-actuals.md) (the Management Team's); [`business-analytics-methods-training-to-product-economics-profit-participation-reporting-standards`](business-analytics-methods-training-to-product-economics-profit-participation-reporting-standards.md). Allocated costs pass inside the Financial Advisory domain (a shared model). No row carries anything for the yearly pay adjustment (Open question 1), so no cross-domain contract is written.

## Open questions

For the steward (the answer would change a stage or a specification outcome):

1. *Decided 7 December 2026 (Financial Advisory 1):* the method does not apply to a planned cost; the yearly adjustment is costed in Pricing, budgeting & expense advisory. How the adjustment then reaches each team's budget and P&L stays open (entry, open question 2).
2. The cost allocation method: not defined (entry, open question 3). *Decided 7 December 2026 (Management, Finance & Investor Relations 10):* it is an accounting policy set in Accounting & financial reporting, which Business Support advises on and applies; a material policy needs the Management Team's consensus. Until it is set, the interim method applies (Financial Advisory 2). *Decided 11 December 2026 (fifth open register, P-29 A):* the method is **direct costs only**: a product is charged its direct costs (what the team buys, its members' full cost, services it orders and is charged for by usage), and corporate costs are not allocated to products, matching P-12's base. Accounting & financial reporting sets it out as an accounting policy and applies it the same way to every team (X6); until it is in force there, the interim method and its "provisional" label stay.

Parked:

3. Which costs are shared and which direct, and which employment costs beyond base pay follow a pay rate into a team's books (entry, open question 4). Direct costs are listed by P-29 A (fifth open register); every other cost stays corporate.
4. Whether the costs handed over show one person's pay; if so those inputs are personal data (entry, open question 5). Needs agreement from `mgmt-finance-investor-relations`, `mgmt-human-resources` and `bss-data-management-security`.
5. Who may read allocated costs outside Financial Advisory (entry, open question 6).
6. Retention of allocations; the reporting standards; the candidate mode (entry, open questions 7 to 9).
