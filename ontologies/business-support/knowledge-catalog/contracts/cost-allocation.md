---
id: bss:catalog/contract/cost-allocation
status: draft
steward: TBD
version: 0.1.0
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
---

# Cost allocation: capability contract

Promises whoever in Financial Advisory builds on allocated costs that shared and direct costs in the books for a closed period are assigned to every product by the same cost allocation method (until one is agreed, by a stated interim method, labelled provisional), and promises the Management Team that applying the method changes nothing in the books and decides nothing. Written for `mgmt:journey/yearly-pay-rate-adjustment`, stage 2; by the decision of 7 December 2026 (steward survey, Financial Advisory 1) that use ends, because a planned pay adjustment is costed in Pricing, budgeting & expense advisory, not here. The capability's other journeys were not examined (capability entry, "Used by").

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Cost allocation method | The one agreed method for assigning shared and direct costs to products (Business Support glossary, "Cost allocation method") | Product economics & profit participation (held there). Its content is Open, and who agrees it is Open (Open question 2) | no | always |
| The costs to be assigned | Shared and direct costs as the team books and actuals record them (context-map row "team books & actuals") | Accounting & financial reporting (Management Team) | Open: payroll costs are recorded in each team's books (Management context map); whether what is handed over shows one person's pay is not recorded (Open question 4). Treated as "no" until then | always, for costs in the books |
| The cost of the proposed yearly inflation adjustment | A planned cost, not yet in the books. Open: what it contains and whether the method applies to it (Open question 1) | Open: no context-map row carries it (Open question 1) | Open (Open question 4) | Open: only in the yearly pay adjustment |
| Reporting standards | The standards teams report by (context-map row "reporting standards") | Business analytics methods & training (Business Support) | no | Open (entry, open question 8) |
| The period the costs belong to | Open (entry, Exceptions) | Open | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Allocated costs | The costs handed over, assigned to products by the cost allocation method | Product economics & profit participation (held there; used by Product P&L reporting and checked for the profit participation calculation) | no (subject to Open question 4) |
| The cost of the adjustment as it would fall on each product | Open (Open question 1) | Open: no context-map row carries it to a Management subdomain | Open |
| Record of the allocation | Open (entry, open question 7) | Open | Open |

## Preconditions

1. A cost allocation method has been agreed and is the same for every product (specification, Background; domain map, "consistent cost allocation"). Made true by the journey `bss:journey/cost-allocation-method-upkeep`, which is not complete: no method is agreed (journey maps, gap) and who agrees it is Open.
2. The costs to be assigned have been received as the books record them (specification, Background; context maps, row "team books & actuals"). No capability of this journey makes it true. For the cost of the proposed adjustment, what makes it available is Open (Open question 1).

## Guarantees

1. Shared and direct costs are assigned to every product by the same cost allocation method, so allocated costs compare like with like. Scenario: "Costs are assigned to every product by the same method".
2. The books stay as the Management Team keeps them; no finance transaction is recorded by the Business Support Team. Scenario: "Applying the method changes nothing in the books".
3. The allocated costs follow the method as it was agreed; applying the method never changes it. Scenario: "The method is applied as it stands".
4. An allocation decides nothing: it sets no pay rate, it is never an approval or a refusal of a pay rate or of a team's budget, and the agreement of the adjusted published pay rates stays with the Management Team. Scenario: "An allocation informs and decides nothing".

It does not guarantee that an allocation of the yearly adjustment's cost can be made at all: that waits on Open questions 1 and 2.

## Error behaviour

Codes are new unless marked existing; the new ones are in this run's notes for [`errors.md`](errors.md). No scenario covers any of these; the `undecided` ones stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The cost allocation method is not defined or not agreed (precondition 1) | `bss.undecided.cost-allocation-method-not-defined` (existing) | No costs are shown as allocated | Open: waits on Open question 2 |
| The costs to be assigned have not been received from the books (precondition 2) | `bss.not-ready.team-books-and-actuals-not-received` (existing) | No allocation is made | Waits for the books and actuals from Accounting & financial reporting |
| An allocation is asked for a planned cost that is not in the books, the cost of the proposed yearly inflation adjustment included | `bss.undecided.cost-allocation-of-planned-cost` | No planned cost is shown as allocated to a product, a budget or a P&L | Open: waits on Open question 1 |
| The costs are for a period that is not closed | `bss.undecided.cost-allocation-from-open-period` | No allocation is given as if the figures were final | Open: entry, Exceptions; the same question as `bss.undecided.p-l-view-from-open-period` (existing) |
| Allocated costs are asked for and no allocation has been made | `bss.not-found.no-cost-allocation-made` | Nothing is returned as allocated costs | Asks for the allocation to be made, or waits for the method and the costs |
| Allocated costs are asked for by a reader no source names | `bss.undecided.cost-allocation-readers` | The allocated costs are not handed over | Open: Open question 5 |

## Rules enforced

- `bss:catalog/policy/financial-advice-is-advisory`: guarantee 4.
- Business Support domain map, Decisions from review, "Who handles finance transactions?" (a decision, not a rule entry): guarantee 2.
- Business Support domain map, subdomain text "consistent cost allocation" (no rule entry; the method has no content): precondition 1, guarantee 1.
- The capability's candidate mode (graph: "a person with AI help is needed only when the method itself is revised"): guarantee 3. A candidate, not a rule.

## Related capabilities

Edges within `mgmt:journey/yearly-pay-rate-adjustment` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `mgmt:capability/role-and-pay-frameworks` | precedes | `bss:capability/cost-allocation` | Stage 1 comes before stage 2. Not `requires`: no source says what stage 1 hands to this capability (Open question 1) |
| `bss:capability/cost-allocation` | parallel_with | `mgmt:capability/cash-flow-and-treasury-management` | Same stage 2; neither is named as the other's input |
| `bss:capability/cost-allocation` | precedes | `mgmt:capability/pay-and-reward-decisions` | Stage 2 comes before stage 3. Not `requires`: no precondition of the pay and reward decisions contract rests on an allocation |
| `bss:capability/cost-allocation` | precedes | `mgmt:capability/consensus-decision-making` | Stage 2 comes before stage 3; order only |

Outside this journey, the Product P&L reporting contract's precondition 3 names this capability; that edge belongs to the journeys both are used in and is not reported here.

## Links

- Capability entry: [`../capabilities/cost-allocation.md`](../capabilities/cost-allocation.md)
- Specification: [`../specifications/cost-allocation.feature`](../specifications/cost-allocation.feature)
- Rules: [`../policies/financial-advice-is-advisory.md`](../policies/financial-advice-is-advisory.md)
- Decisions: Business Support domain map, Decisions from review, "Who handles finance transactions?" (the Management Team; Business Support keeps product economics to explain each team's numbers)
- Cross-domain contracts it relies on: none exists. The row "team books & actuals" (Accounting & financial reporting → Product economics & profit participation) has no cross-domain contract; the Management Team owns what is exposed. The row "reporting standards" has none either; Business analytics methods & training owns what is exposed. Allocated costs pass inside the Financial Advisory domain (a shared model). No row carries anything for the yearly pay adjustment (Open question 1), so no cross-domain contract is written.

## Open questions

For the steward (the answer would change a stage or a specification outcome):

1. Whether the method applies to a planned cost, and how the yearly adjustment reaches each team's budget and P&L (entry, open questions 1 and 2). Stage 2 of the journey uses this capability on a cost that is not in the books, and no context-map row carries the proposed rates or their cost in, or an allocation out. Would change stage 2 and add a scenario.
2. The cost allocation method: not defined, and who agrees it is not decided (entry, open question 3). Would decide whether precondition 1 can ever hold, and may move the method's ownership to the Management Team's profit rules.

Parked:

3. Which costs are shared and which direct, and which employment costs beyond base pay follow a pay rate into a team's books (entry, open question 4).
4. Whether the costs handed over show one person's pay; if so those inputs are personal data (entry, open question 5). Needs agreement from `mgmt-finance-investor-relations`, `mgmt-human-resources` and `bss-data-management-security`.
5. Who may read allocated costs outside Financial Advisory (entry, open question 6).
6. Retention of allocations; the reporting standards; the candidate mode and role names (entry, open questions 7 to 9).
