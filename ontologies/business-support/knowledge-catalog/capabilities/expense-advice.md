---
id: bss:catalog/capability/expense-advice
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/expense-advice]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
---

# Expense advice

Advises a team on planned and recurring expenses and how they affect its product economics and budget. The advice informs the team; whether to spend, and on what, stays with the team.

This entry is a draft of a **candidate** capability (`props.status: candidate`, `basis: map` in the graph). Nothing here is agreed until the steward approves it.

## Where it sits

Subdomain **Pricing, budgeting & expense advisory**, in the **Financial Advisory** domain of the Business Support Team (`bss:subdomain/pricing-budgeting-expense-advisory`). The domain map gives the subdomain "Advice on pricing within limits, expenses, budgets and funding, phasing or cost alternatives when a plan doesn't fit."

The graph relates the capability to two other places:

- **Sourcing & purchasing advice** (Business Support, Procurement Advisory), the destination of the team budget, for sourcing advice. The context map carries the row "team budgets" ("Sourcing advice works within the team's budget").
- **Purchasing & outside services** (Product Team, Finance), where the spending within the budget is done.

The advice itself goes to the team over the row "pricing, expense, budget and funding advice" (Business Support and Product Team context maps; on the Product Team side it arrives in Team budget & P&L). The product results it rests on come from Product economics & profit participation, inside the same domain.

## Roles

All roles are candidates from the graph; none is agreed.

- **Accountable:** Pricing and budget advisor (`bss:role/pricing-and-budget-advisor`).
- **Contributing:** Product economics analyst (`bss:role/product-economics-analyst`), for the effect of planned and recurring expenses on product economics; Sourcing advisor (`bss:role/sourcing-advisor`), for the coordination of purchase advice with the expense advice.
- **On the team's side** (in this journey): Team finance steward (`pt:role/team-finance-steward`).

## How it is done

Candidate, from the graph: mode **AI-autonomous**, provider **in-house**. Reason given there: "Showing an expense's effect on product economics and budget is routine and low-risk, and the team makes the decision anyway." Under this mode the advice reaches the team without a prior review and a role reviews it afterwards; that is a proposal in the graph, not a decision (Open questions, 2).

## Starts when

A team asks how a planned or recurring expense affects its product economics and budget. In `bss:journey/budget-planning-advice` (stage 3, "Review of the draft budget") that is while the team's draft operating budget is reviewed, alongside Budget planning advice.

## Ends when

The team has been shown the effect of the expense on its product economics and on its budget, as advice, and takes its own decision. The capability ends with advice handed back, never with an approval, a refusal or a payment.

## Exceptions

- **The expense does not fit the budget.** The advice says so and the team is offered funding, phasing or cost alternatives; the work passes to Funding and phasing options (`bss:capability/funding-and-phasing-options`). Source: policy "When a plan does not fit, alternatives are set out, not a refusal"; the glossary's "Plan that does not fit" names a purchase.
- **The team decides against the advice.** The decision stands; see the rules below.
- **There are no product results yet** (for example a new product). Not settled; the Budget planning advice entry raises the same point (its open question 5).
- **The expense depends on a limit for outside buying.** The limits are set by the Management Team and published in the service catalog; none has a value yet (Management glossary, "Delegated limits").
- **The review afterwards finds the advice wrong.** What follows is not recorded; see Open questions, 2.

## Rules it depends on

- [Financial advice is advisory](../policies/financial-advice-is-advisory.md) (`bss:catalog/policy/financial-advice-is-advisory`, draft): the team decides; advice never becomes approval. The same policy keeps the Management Team's limits in force.
- [When a plan does not fit, alternatives are set out, not a refusal](../policies/alternatives-when-a-plan-does-not-fit.md) (`bss:catalog/policy/alternatives-when-a-plan-does-not-fit`, draft).
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft): the team's decision on its spending and its budget is taken by consensus.

Not rule entries, but recorded in the domain map: teams are not charged for this advice (scope decision "Funding"); and paying suppliers, reimbursing expenses and the books sit with the Management Team (Decisions from review, "Who handles finance transactions?"), so this capability never pays, reimburses or records an expense.

## Used by

- `bss:journey/budget-planning-advice`, "Advising a team on its budget", **stage 3**, "Review of the draft budget", with Budget planning advice.
- Other Business Support journeys: `bss:journey/expense-advice` (stage 3), `bss:journey/plan-does-not-fit` (2), `bss:journey/spend-variance-advice` (2), `bss:journey/product-end-economics` (3), `bss:journey/purchase-advice` (5), `bss:journey/vendor-performance-review` (3).
- Product Team journeys: `pt:journey/operating-budget-setting` (3), `pt:journey/budget-tracking-and-variance` (4).
- Management Team journey: `mgmt:journey/employee-expense-reimbursement` (1).

Only the first was examined for this draft.

## Specification

[`../specifications/expense-advice.feature`](../specifications/expense-advice.feature)

## Contract

[`../contracts/expense-advice.md`](../contracts/expense-advice.md) (draft)

## Open questions

1. **What separates this capability from Budget planning advice at stage 3.** Both review the team's draft budget against product results. The graph descriptions suggest one looks at a single planned or recurring expense and the other at the budget as a whole; no recorded source draws the line, and the journey names one stage for both.
2. **The mode differs from its neighbour's.** Budget planning advice is proposed as AI-led and human-approved; this capability as AI-autonomous. In the same stage a team would receive one piece of advice after a role's review and the other before it. Whether that is intended, what the review afterwards covers, and what happens when it finds the advice wrong, is not recorded. No scenario is written for it.
3. **Recorded spend.** Stage 2 of the journey assembles recorded spend (Team spend reporting, Management Team). The context maps carry that report from Payables to the team, not to Financial Advisory. Whether this advice uses recorded spend, and how it gets it (from the team, or over a row that does not exist yet), is not recorded. Needs agreement from `mgmt-finance-investor-relations`.
4. **What a "recurring expense" is, and what the effect "on product economics" is measured in.** Both phrases come from the graph description; neither is defined. The second depends on the cost allocation method, which is not defined (Product P&L reporting entry, open question 2).
5. **Which budget the effect is shown against** outside this journey: the draft operating budget (here) or the team's agreed operating budget. Not recorded.
6. **Which teams may use it.** The domain map scopes financial advice to Product Teams (journey stage 1 gap). The Management journey `mgmt:journey/employee-expense-reimbursement` also uses this capability, at its stage 1; what expense advice means for one employee's expense is not recorded, and it could bring a person's expense (personal data) into this capability.
7. **What is handed to Sourcing & purchasing advice, and when.** The row says "team budgets"; whether that is the whole budget or only what a purchase may cost, and whether the team must agree to it being passed on, is not recorded. Needs agreement from `bss-procurement-advisory` and `pt-finance`.
8. **Whether a team's budget or a stated expense shows one member's pay or one person's expense.** If so, inputs here are personal data. Not recorded anywhere.
9. **Is the advice recorded, and where?** The journey's outcome says "with the advice recorded"; who keeps it and for how long is not stated (Records management & retention).
10. **Service level** (service catalog; `bss-service-management`), and the candidate role names.
