---
id: bss:catalog/capability/expense-advice
status: accepted
steward: bss:role/pricing-and-budget-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/expense-advice]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 5)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 7)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-080)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-034)
---

# Expense advice

Advises a team on planned and recurring expenses and how they affect its product economics and budget. The advice informs the team; whether to spend, and on what, stays with the team.

## Where it sits

Subdomain **Pricing, budgeting & expense advisory**, in the **Financial Advisory** domain of the Business Support Team (`bss:subdomain/pricing-budgeting-expense-advisory`). The domain map gives the subdomain "Advice on pricing within limits, expenses, budgets and funding, phasing or cost alternatives when a plan doesn't fit."

The graph relates the capability to two other places:

- **Sourcing & purchasing advice** (Business Support, Procurement Advisory), the destination of the team budget, for sourcing advice. The context map carries the row "team budgets" ("Sourcing advice works within the team's budget"); only the budget line and amount the team shares with its request pass on it (third open register, bss3-034).
- **Purchasing & outside services** (Product Team, Finance), where the spending within the budget is done.

The advice itself goes to the team over the row "pricing, expense, budget and funding advice" (Business Support and Product Team context maps; on the Product Team side it arrives in Team budget & P&L). It was decided on 7 December 2026 (steward survey, Financial Advisory 7) that the team assembles its product results, forecast and recorded spend and shares them with its advisor when it requests advice; Financial Advisory reads nothing directly.

## Roles

- **Accountable:** Pricing and budget advisor (`bss:role/pricing-and-budget-advisor`).
- **Contributing:** Product economics analyst (`bss:role/product-economics-analyst`), for the effect of planned and recurring expenses on product economics; Sourcing advisor (`bss:role/sourcing-advisor`), for the coordination of purchase advice with the expense advice.
- **On the team's side** (in this journey): Team finance steward (`pt:role/team-finance-steward`).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**, provider **in-house**. Reason given there: "AI drafts the advice on an expense's effect on product economics and budget, and a Business Support role reviews it before issue; the team makes the decision (steward survey Financial Advisory 4)." Expense advice, like budget planning advice, is reviewed by a Business Support role **before** issue (Financial Advisory 4). The tool design shows this as two operations, `propose-expense-advice` (AI prepares, nothing reaches the team) and `approve-expense-advice` (a Business Support role accepts and issues, approval before the effect), decided on 9 December 2026 (open register bss-080).

## Starts when

A team asks how a planned or recurring expense affects its product economics and budget. In `bss:journey/budget-planning-advice` (stage 3, "Review of the draft budget") that is while the team's draft operating budget is reviewed, alongside Budget planning advice.

## Ends when

The team has been shown the effect of the expense on its product economics and on its budget, as advice, and takes its own decision. The capability ends with advice handed back, never with an approval, a refusal or a payment.

## Exceptions

- **The expense does not fit the budget.** The advice says so and the team is offered funding, phasing or cost alternatives; the work passes to Funding and phasing options (`bss:capability/funding-and-phasing-options`). Source: policy "When a plan does not fit, alternatives are set out, not a refusal"; the glossary's "Plan that does not fit" names a purchase.
- **The team decides against the advice.** The decision stands; see the rules below.
- **There are no product results or no forecast** (for example a new product). The advice still goes out, as partial advice on the budget effect alone, naming the missing inputs (Financial Advisory 5).
- **The expense depends on a limit for outside buying.** The limits are set by the Management Team and published in the service catalog; none has a value yet (Management glossary, "Delegated limits").
- **The reviewing role does not accept the prepared advice.** Nothing is given to the team; the advice is prepared again (Financial Advisory 4).

## Rules it depends on

- [Financial advice is advisory](../policies/financial-advice-is-advisory.md) (`bss:catalog/policy/financial-advice-is-advisory`, draft): the team decides; advice never becomes approval. The same policy keeps the Management Team's limits in force.
- [When a plan does not fit, alternatives are set out, not a refusal](../policies/alternatives-when-a-plan-does-not-fit.md) (`bss:catalog/policy/alternatives-when-a-plan-does-not-fit`, draft).
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft): the team's decision on its spending and its budget is taken by consensus.

Not rule entries, but recorded in the domain map: teams are not charged for this advice (scope decision "Funding"); and paying suppliers, reimbursing expenses and the books sit with the Management Team (Decisions from review, "Who handles finance transactions?"), so this capability never pays, reimburses or records an expense.

## Used by

- `bss:journey/budget-planning-advice`, "Advising a team on its budget", **stage 3**, "Review of the draft budget", with Budget planning advice.
- Other Business Support journeys: `bss:journey/expense-advice` (stage 3), `bss:journey/plan-does-not-fit` (2), `bss:journey/spend-variance-advice` (2), `bss:journey/product-end-economics` (3), `bss:journey/purchase-advice` (5), `bss:journey/vendor-performance-review` (3).
- Product Team journeys: `pt:journey/operating-budget-setting` (4), `pt:journey/budget-tracking-and-variance` (4).
- Management Team journey: `mgmt:journey/employee-expense-reimbursement` (1).

Only the first was examined for this draft.

## Specification

[`../specifications/expense-advice.feature`](../specifications/expense-advice.feature)

## Contract

[`../contracts/expense-advice.md`](../contracts/expense-advice.md) (draft)

## Open questions

1. *Decided 7 December 2026 (Financial Advisory 4):* two capabilities. Expense advice covers one spend decision; Budget planning advice covers the whole plan.
2. *Decided 7 December 2026 (Financial Advisory 4):* both are reviewed by a Business Support role before issue. The graph's mode is now ai-led-human-approved and the tool design shows the review before issue (propose and approve operations; open register bss-080).
3. *Decided 7 December 2026 (Financial Advisory 7):* recorded spend is used when the team shares it with its request; Financial Advisory reads no spend report directly, and no standing link from Payables is added.
4. **What a "recurring expense" is, and what the effect "on product economics" is measured in.** Both phrases come from the graph description; neither is defined. The second depends on the cost allocation method, which is not defined (Product P&L reporting entry, open question 2).
5. **Which budget the effect is shown against** outside this journey: the draft operating budget (here) or the team's agreed operating budget. Not recorded.
6. **Which teams may use it.** The domain map scopes financial advice to Product Teams (journey stage 1 gap). The Management journey `mgmt:journey/employee-expense-reimbursement` also uses this capability, at its stage 1; what expense advice means for one employee's expense is not recorded, and it could bring a person's expense (personal data) into this capability.
7. *Decided 10 December 2026 (third open register, bss3-034):* **what is handed to Sourcing & purchasing advice, and when.** Nothing of a team's budget passes automatically; Sourcing & purchasing advice gets only the budget line and amount the team shares with its request (contract guarantee 10). `bss.undecided.team-budget-handover-to-sourcing` retires.
8. **Whether a team's budget or a stated expense shows one member's pay or one person's expense.** If so, inputs here are personal data. Not recorded anywhere.
9. **Is the advice recorded, and where?** The journey's outcome says "with the advice recorded"; who keeps it and for how long is not stated (Records management & retention).
10. **Service level** (service catalog; `bss-service-management`), and the candidate role names.
