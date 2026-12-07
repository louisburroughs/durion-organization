---
id: bss:catalog/capability/cost-allocation
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/cost-allocation]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 2)
---

# Cost allocation

Applies one consistent method for assigning shared and direct costs to products so that product results compare like with like. It applies the cost allocation method; it does not write or revise it, and it decides nothing.

This entry is a draft of a **candidate** capability (`props.status: candidate`, `basis: map` in the graph). Nothing here is agreed until the steward approves it. It was written for `mgmt:journey/yearly-pay-rate-adjustment`, stage 2; the capability's other journeys were not examined.

## Where it sits

Subdomain **Product economics & profit participation**, in the **Financial Advisory** domain of the Business Support Team (`bss:subdomain/product-economics-profit-participation`). The domain map gives the subdomain "Explaining each team's numbers: product-level P&L with consistent cost allocation, built from the books the Management Team keeps, and calculating each team's profit participation under the Management Team's rules".

The graph relates the capability to one other place:

- **Business analytics methods & training** (Business Support, Marketing & Analytics Enablement), the "source of the reporting standards". The context map carries the row: "reporting standards", "Teams report the same way, so product economics compares like with like".

Inside the Financial Advisory domain the two subdomains share a model (context map, "Inside each domain": Product P&L, cost allocation, budget, pricing option).

In the yearly pay adjustment the capability is used from a Management Team journey (stage 2, beside Cash flow and treasury management, which sits in Capital planning). No context-map row carries anything between Product economics & profit participation and Talent retention, Talent acquisition or Capital planning for this; see Open questions, 2.

## Roles

All roles are candidates from the graph; none is agreed.

- **Accountable:** Product economics analyst (`bss:role/product-economics-analyst`).
- **Contributing:** Profit participation calculator (`bss:role/profit-participation-calculator`), for the "check of allocated costs feeding the profit participation calculation".
- Named with the stage in the yearly pay adjustment, with no edge to this capability: Treasurer (`mgmt:role/treasurer`).

## How it is done

Candidate, from the graph: mode **deterministic**, with a secondary mode **AI-assisted**; provider **in-house**. Reason given there: "Applying one agreed allocation method is programmable; a person with AI help is needed only when the method itself is revised."

The revision of the method is the journey `bss:journey/cost-allocation-method-upkeep`, not a run of this capability as this entry describes it.

## Starts when

When costs in the books for a closed period are to be assigned to products (for example `bss:journey/product-pl-explanation`, stage 2, after receipt of the team books and actuals), so that the product-level P&L view can be built once for that period (steward survey, Financial Advisory 1).

It was decided on 7 December 2026 (Financial Advisory 1) that planned costs, a planned pay adjustment included, go through Pricing, budgeting & expense advisory and not through cost allocation. So this capability does not cost the adjustment in `mgmt:journey/yearly-pay-rate-adjustment` (stage 2, "Costing of the adjustment against budgets and envelopes"), the journey this entry was first written for; the graph still places it there (listed for change in the survey knock-on notes).

## Ends when

The costs handed over stand assigned to products by the cost allocation method, held in Product economics & profit participation, and available to the capabilities of the same subdomain that build on them (Product P&L reporting; the check for the profit participation calculation). The books stay as the Management Team keeps them.

For the yearly pay adjustment, what is handed back, and to which Management subdomain, is not recorded; see Open questions, 2.

## Exceptions

- **The cost allocation method is not defined or not agreed.** This is the case today: the journey maps record "No cost allocation method is agreed yet", and the Product Team domain map lists cost allocation among the profit definitions still to define (open question 4). No allocation can be made; see Open questions, 3.
- **The cost to allocate is a planned cost, not a cost in the books.** The cost of an adjustment not yet agreed is not in the team books and actuals. The domain map describes the subdomain's work as "built from the books the Management Team keeps"; whether the method is also applied to a planned cost is not recorded; see Open questions, 1.
- **The costs are for a period that is not closed.** The Management glossary says actuals are "final for a period once that period is closed". Whether costs of an open period may be allocated is not recorded (the same question as in Product P&L reporting, open question 1).
- **The costs handed over show one person's pay.** Payroll is recorded in each team's books (Management context map, "Payroll costs"), and an adjustment of pay rates is a cost of pay. Whether what reaches this capability is a total by team and role or shows a named person's pay is not recorded; see Open questions, 5.

## Rules it depends on

- [Financial advice is advisory](../policies/financial-advice-is-advisory.md) (`bss:catalog/policy/financial-advice-is-advisory`, draft): an allocation informs; it is never an approval or a refusal.

Not rule entries, but recorded in the domain maps:

- The cost allocation is "consistent" (Business Support domain map, subdomain responsibility); the graph description says "one consistent method".
- The Management Team handles finance transactions: revenue collection, accounting, payables and tax (Business Support domain map, Decisions from review, "Who handles finance transactions?"). So this capability reads the books and never keeps them.
- Roles and base pay are published and adjusted yearly for inflation: [`mgmt:catalog/policy/published-roles-and-base-pay`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md) (Management Team, draft). This capability sets no rate.

No policy or invariant entry is written here. Whether "one consistent cost allocation method" should be an invariant is already a question for the steward (Product P&L reporting entry, open question 2); the method has no content, so no rule entry could state it.

## Used by

- `mgmt:journey/yearly-pay-rate-adjustment`, "Adjusting published pay for inflation", **stage 2**, "Costing of the adjustment against budgets and envelopes", with Cash flow and treasury management (Management Team). The journey this entry was written for.
- Also, per the graphs (not covered by this entry): `bss:journey/product-pl-explanation` (stage 2), `bss:journey/profit-participation-query` (2), `bss:journey/cost-allocation-method-upkeep` (2 and 5), `bss:journey/expense-advice` (3), `bss:journey/new-product-economics` (4), `bss:journey/product-end-economics` (6), `bss:journey/reporting-standard-lifecycle` (3); `mgmt:journey/period-close` (4), `mgmt:journey/payroll-run` (6).

## Specification

[`../specifications/cost-allocation.feature`](../specifications/cost-allocation.feature)

## Contract

[`../contracts/cost-allocation.md`](../contracts/cost-allocation.md) (draft)

## Personal data

None is intended: costs are handled as totals for a product, a team or a kind of cost. Whether an input shows one person's pay is Open (Open questions, 5); if it does, that input is personal data held in the Management Team's Human Resources and Finance subdomains, not here.

## Evidence

No outside evidence is in the RAG for this capability, and nothing in this entry states a legal or accounting rule. Points still needed are in the run notes (`evidence_needed`).

## Open questions

1. **Does the method apply to a planned cost?** Stage 2 of the yearly pay adjustment costs an adjustment that is not yet agreed, so its cost is not in the books. The domain map ties this subdomain's numbers to "the books the Management Team keeps". Whether Cost allocation is the right capability for that stage, or the stage needs a forecasting or budget-advice capability instead, is for the steward: it would change the journey's stage 2.
2. **How the adjustment reaches each team's budget and P&L is not decided** (journey gap, stage 2; Pay and reward decisions entry, open question 4). No context-map row carries the proposed rates or their cost into Product economics & profit participation, or an allocation back to Talent retention, Talent acquisition or Capital planning. Needs agreement from `mgmt-finance-investor-relations`, `mgmt-human-resources` and `pt-finance`.
3. **The cost allocation method is not defined, and who agrees it is not decided** (`bss:journey/cost-allocation-method-upkeep`, stage 4 gap: "Because the method moves profit participation between teams, it may belong with the Management Team's profit rules"). Until it exists nothing in this entry can run.
4. **Which costs are shared and which are direct** is not recorded, nor which employment costs beyond base pay (benefits, employer taxes) follow a pay rate into a team's books (Budget planning advice entry, open question 4).
5. **Whether the costs handed over show one person's pay.** Needs agreement from `mgmt-finance-investor-relations`, `mgmt-human-resources` and `bss-data-management-security`.
6. **Who may read an allocation** outside Financial Advisory (the Treasurer in this journey; a team, for its own product) is not recorded.
7. **Whether allocations are kept, and for how long.** Retention would sit with Records management & retention (`bss-data-management-security`).
8. **The reporting standards have no content** (Product P&L reporting entry, open question 3). How they bear on applying the method, as opposed to drafting it, is not recorded.
9. **The mode and the role names are candidates.**
