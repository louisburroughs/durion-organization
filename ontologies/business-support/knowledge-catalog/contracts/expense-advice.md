---
id: bss:catalog/contract/expense-advice
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/expense-advice
graph_nodes: [bss:capability/expense-advice]
sources:
  - bss:catalog/capability/expense-advice
  - bss:catalog/specification/expense-advice
  - bss:catalog/policy/financial-advice-is-advisory
  - bss:catalog/policy/alternatives-when-a-plan-does-not-fit
  - bss:catalog/contract/pricing-budgeting-expense-advisory-to-team-budget-pl-advice
  - bss:catalog/contract/pricing-budgeting-expense-advisory-to-sourcing-purchasing-team-budgets
  - bss:catalog/contract/product-p-l-reporting
  - pt:catalog/capability/operating-budget-planning
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
---

# Expense advice: capability contract

Promises a team that asks for it a view of how a planned or recurring expense affects its product economics and its budget, handed back as advice. It never promises, and never returns, an approval, a refusal, a payment or an entry in the books. Written for `bss:journey/budget-planning-advice`, stage 3; the capability's other journeys were not examined (capability entry, "Used by").

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for advice | That a team asks for expense advice (entry, "Starts when") | Team budget & P&L (Product Team); candidate role Team finance steward | no | always |
| The expense | The planned or recurring expense the team asks about (specification, Background) | Team budget & P&L (Product Team) | no. Whether a stated expense can be one person's expense is not recorded (Open question 6) | always |
| The team's budget | In this journey, the team's draft operating budget (specification, Background). Outside it, which budget is Open (entry, open question 5) | Team budget & P&L (Product Team) | no. Whether a budget shows any member's own pay is not recorded (Open question 6) | always |
| Product results | The product's actual figures (glossary, "Product results") | Product economics & profit participation (Business Support; same domain) | no | always; when none exist, see Error behaviour |
| Recorded spend | Open: the journey assembles it at stage 2, and no context-map row brings it to Financial Advisory (Open question 3) | Open | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Advice on the effect on product economics | How the expense affects the team's product economics. What it is measured in is Open (entry, open question 4) | Team budget & P&L (Product Team) | no |
| Advice on the effect on the budget | How the expense affects the team's operating budget, including that it does not fit when it does not | Team budget & P&L (Product Team) | no |
| Offer of alternatives | When it does not fit: that funding, phasing or cost alternatives are offered. The alternatives themselves come from Funding and phasing options (`bss:capability/funding-and-phasing-options`) | Team budget & P&L (Product Team) | no |
| The team's budget, for sourcing advice | Context-map row "team budgets". What is passed on, and when, is Open (cross-domain contract, open questions 2 and 3) | Sourcing & purchasing advice (Business Support, Procurement Advisory) | no (subject to Open question 6) |
| Record of the advice | Open (entry, open question 9) | Open | Open |

## Preconditions

1. The team has asked for the advice. Nothing requires a team to ask (policy `financial-advice-is-advisory`).
2. The team has stated the expense (specification, Background).
3. The team's budget is handed over; in this journey a draft operating budget exists and is held in Team budget & P&L, made true by the team's own Operating budget planning (`pt:capability/operating-budget-planning`; journey trigger "A team starts drafting or revising its operating budget").
4. Product results for the team's product are available from Product economics & profit participation; made true by Product P&L reporting (`bss:capability/product-p-l-reporting`, guarantee 2 of its contract; context-map row "product results").

## Guarantees

1. The team receives advice on how the expense affects its product economics and its operating budget. Scenario: "A team is shown how an expense affects its product economics and its budget".
2. The decision on the expense stays with the team; the capability ends with advice, never an approval or a refusal. Same scenario; entry, "Ends when".
3. Advice that the expense does not fit does not stop the team: its consensus decision stands and needs no approval from Business Support. Scenario: "The team decides, whatever the advice says".
4. An expense that does not fit is stated as such and comes with an offer of funding, phasing or cost alternatives; the choice among them stays with the team. Scenario: "An expense that does not fit leads to alternatives, not a refusal".
5. It pays nothing, reimburses nothing and records nothing in the books, and the team is not charged for the advice. Scenario: "Advice pays nothing and records nothing in the books"; domain map, scope decision "Funding" and Decisions from review, "Who handles finance transactions?".
6. It never goes beyond the Management Team's limits for outside buying, pricing and delegated signature (policy `financial-advice-is-advisory`, "What it does not change").

"Does not fit" is an output (guarantee 4), not an error.

## Error behaviour

Codes are defined in [`errors.md`](errors.md) where marked existing; the others are new and in this run's notes. No scenario covers any of these; the `undecided` ones stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No expense has been stated (precondition 2) | `bss.not-ready.expense-not-stated` | No advice is given; nothing is decided for the team | States the expense, then asks again |
| No draft operating budget is handed over (precondition 3) | `bss.not-ready.draft-budget-missing` (existing) | No advice on the effect on the budget is given | Drafts the budget in Operating budget planning, then asks again |
| No actual product results exist yet, for example a new product (precondition 4) | `bss.undecided.no-product-results-baseline` (existing) | No effect on product economics is given as if a baseline existed | Open: waits on the Budget planning advice entry, open question 5 |
| The effect depends on a limit for outside buying | `bss.undecided.delegated-limit-values` (existing) | The expense is not presented as within the limits | Open: the limits have no values yet |
| The request comes from a team that is not a Product Team, or concerns one employee's expense | `bss.undecided.advice-for-other-teams` (existing) | Open | Open: entry open question 6 |
| The review afterwards finds advice already given to be wrong | `bss.undecided.expense-advice-found-wrong-at-review` | Open; the team's decision stays its own | Open: entry open question 2 |
| The team's budget is to be passed to Sourcing & purchasing advice | `bss.undecided.team-budget-handover-to-sourcing` | Nothing is passed on by an unrecorded rule | Open: cross-domain contract, open questions 2 and 3 |
| Advice is looked for and none has been given | `bss.not-found.no-expense-advice-given` | Nothing is returned as advice | Asks for the advice |

## Rules enforced

- `bss:catalog/policy/financial-advice-is-advisory`: precondition 1, guarantees 2, 3 and 6.
- `bss:catalog/policy/alternatives-when-a-plan-does-not-fit`: guarantee 4.
- `pt:catalog/invariant/consensus-not-voting`: guarantee 3 (the team's decision is by consensus).

## Related capabilities

Edges within `bss:journey/budget-planning-advice` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/expense-advice` | requires | `bss:capability/product-p-l-reporting` | Precondition 4: the product results exist only because the view was built |
| `bss:capability/expense-advice` | parallel_with | `bss:capability/budget-planning-advice` | Same stage 3, "Review of the draft budget"; neither is named as the other's input |
| `bss:capability/expense-advice` | precedes | `bss:capability/funding-and-phasing-options` | Stage 3 comes before stage 4. Not `triggers`: asking for alternatives is the team's choice (that contract's precondition 1) |
| `bss:capability/expense-advice` | precedes | `pt:capability/operating-budget-planning` | Stage 3 comes before the team's decision at stage 5. The draft budget (precondition 3) comes from the same capability, which has started and not finished; not `requires`, to keep the stage order |
| `mgmt:capability/team-spend-reporting` | precedes | `bss:capability/expense-advice` | Stage 2 comes before stage 3. Not `requires`: no source says recorded spend is this capability's input (Open question 3) |
| `pt:capability/revenue-and-cost-forecasting` | precedes | `bss:capability/expense-advice` | Stage 2 comes before stage 3; no output of it is named as a precondition |

No edge is reported to the Technical, Business Support or Management Team's own budget capabilities at stage 5: whether those teams may ask for this advice is open.

## Links

- Capability entry: [`../capabilities/expense-advice.md`](../capabilities/expense-advice.md)
- Specification: [`../specifications/expense-advice.feature`](../specifications/expense-advice.feature)
- Rules: [`../policies/financial-advice-is-advisory.md`](../policies/financial-advice-is-advisory.md); [`../policies/alternatives-when-a-plan-does-not-fit.md`](../policies/alternatives-when-a-plan-does-not-fit.md); [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md)
- Decisions: Business Support domain map, scope decision "Funding" (no charges to teams) and Decisions from review ("Who handles finance transactions?"; the Management Team sets the limits and Business Support publishes them)
- Cross-domain contracts it relies on: [`pricing-budgeting-expense-advisory-to-team-budget-pl-advice.md`](pricing-budgeting-expense-advisory-to-team-budget-pl-advice.md), over the row "pricing, expense, budget and funding advice" (it exists; its "Expense advice" rows are still Open and can now be filled from this contract); [`pricing-budgeting-expense-advisory-to-sourcing-purchasing-team-budgets.md`](pricing-budgeting-expense-advisory-to-sourcing-purchasing-team-budgets.md), over the row "team budgets" (written in this run). Product results come over a link inside the Financial Advisory domain, so no cross-domain contract.

## Open questions

For the steward (the answer would change a stage or a specification outcome):

1. What separates Expense advice from Budget planning advice at stage 3 (entry, open question 1). If they are one review, stage 3 needs one capability.
2. Whether expense advice reaches a team before or after a role has reviewed it, given that Budget planning advice in the same stage is reviewed before (entry, open question 2). Would add a scenario and change the operations.
3. Whether recorded spend is an input, and over which row it arrives (entry, open question 3). If it is, the edge from Team spend reporting becomes `requires` and a context-map row is missing.

Parked:

4. What a recurring expense is and what the effect on product economics is measured in (entry, open question 4).
5. Which teams may ask, and the Management journey on one employee's expense (entry, open question 6).
6. Whether a budget or a stated expense shows one member's pay or one person's expense; if so, the inputs are personal data (entry, open question 8).
7. The record of the advice and the service level (entry, open questions 9 and 10).
8. The cross-domain contract to the team's budget still marks its "Expense advice" rows Open; it was not edited in this run.
