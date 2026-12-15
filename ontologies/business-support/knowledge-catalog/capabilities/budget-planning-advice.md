---
id: bss:catalog/capability/budget-planning-advice
status: accepted
steward: bss:role/pricing-and-budget-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/budget-planning-advice]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 5)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 7)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 8)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 5)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 5)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance other 16)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-007)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-19)
---

# Budget planning advice

Helps a team draft and review its budget against its actual product results. The advice informs the team; the budget, and any decision that rests on it (such as a hire), stays with the team.

## Where it sits

Subdomain **Pricing, budgeting & expense advisory**, in the **Financial Advisory** domain of the Business Support Team (`bss:subdomain/pricing-budgeting-expense-advisory`). The domain map gives the subdomain "Advice on pricing within limits, expenses, budgets and funding, phasing or cost alternatives when a plan doesn't fit."

The graph relates the capability to two other places:

- **Team budget & P&L** (Product Team, Finance), which holds the budget and the decision on it.
- **Product economics & profit participation** (Business Support, Financial Advisory), the source of the product results.

It was decided on 7 December 2026 (steward survey, Financial Advisory 7) that the team assembles its product results, forecast and recorded spend and shares them with its advisor when it requests advice; Financial Advisory reads nothing directly and no standing link from Payables is added. Budget planning advice (the whole plan) and Expense advice (one spend decision) are two capabilities, both reviewed by a Business Support role before issue (Financial Advisory 4).

## Roles

- **Accountable:** Pricing and budget advisor (`bss:role/pricing-and-budget-advisor`).
- **Contributing:** Product economics analyst (`bss:role/product-economics-analyst`), for the actual product results used as the baseline for the budget; Sourcing advisor (`bss:role/sourcing-advisor`), for purchase plans and quotes reflected in the budget.
- **On the team's side** (in the hiring journey): Team finance steward (`pt:role/team-finance-steward`), who keeps the team's operating budget current so the team can decide on it by consensus.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**, provider **in-house**. Reason given there: "AI can draft and check a budget against actuals; a role reviews the assumptions because the team commits spending on them."

## Starts when

A team asks for advice on a draft or a change to its operating budget. It was decided on 7 December 2026 (Product Team, Finance 5) that the budget is drafted in Team budget & P&L, then Business Support advises on the draft, then the team agrees it by consensus: the advice comes on the draft and before the consensus. A person reviews the advice before it reaches the team (Product Team, Finance other 16; Financial Advisory 4). In `pt:journey/member-hiring` (stage 2) that is when the team, having agreed by consensus that it needs a new member, checks the hire against its budget.

## Ends when

The team has its draft budget (here, with the planned hire in it) reviewed against its actual product results, and takes its own decision. The capability ends with advice handed back, never with an approval or a refusal. Once the team has agreed its budget, the team registers it once with Accounting & financial reporting (Management Team), the books; Payables (Management Team) reads the budget held there and its spend report compares all spend, supplier spend included, against it (Financial Advisory 8; conflict 6); that registration is the team's, not this capability's.

## Exceptions

- **The draft does not fit the budget.** The advice says so and the work passes to Funding and phasing options (`bss:capability/funding-and-phasing-options`): funding, phasing or cost alternatives, so the team has a viable path forward. Source: the subdomain's responsibility text in the domain map; the operating model, section 09 ("Finance: 'The budget will not allow it.'" becomes "Explore funding, phasing, pricing or cost alternatives.").
- **The team decides against the advice.** The decision stands; see the rule below.
- **Product results or a forecast are not available** (for example a new product). The advice still goes out, as partial advice on the budget effect alone, naming the missing inputs (Financial Advisory 5). The forecast is used when the team has one; it is not required.

## Rules it depends on

- [Financial advice is advisory](../policies/financial-advice-is-advisory.md) (`bss:catalog/policy/financial-advice-is-advisory`, draft): the team decides; advice never becomes approval.
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft): the team's decision on its budget and on the hire is taken by consensus.
- [Hiring within corporate procedures](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md) (Management Team, draft): the "corporate personnel and budget procedures" a hire must fit. *Decided 10 December 2026 (third open register, P-19):* they say only what is decided: a team checks a hire against its own agreed operating budget, counting full cost (published base pay, employer taxes and benefits) for the rest of the budget period; no corporate approval; if it does not fit, the vacancy is not opened.
- [Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md) (Management Team, draft): roles have published pay rates (operating model, section 14, Economics: "Roles have published pay rates"). This capability does not set pay; how the published pay enters a team's budget is not recorded (see Open questions, 4).

Not a rule entry, but recorded in the domain map: Business Support is funded by an agreed percentage of total company profits, so teams are not charged for this advice (Service Management; scope decision "Funding").

## Used by

- `pt:journey/member-hiring`, "Hiring a team member", **stage 2**, "Check of the hire against the team budget", with Operating budget planning (Product Team).
- `tech:journey/member-hiring`, stage 2, "Check of the hire against the team budget".
- `bss:journey/budget-planning-advice`, "Advising a team on its budget", stage 3.
- `bss:journey/product-pl-explanation`, stage 6; `bss:journey/new-product-economics`, stages 1 and 5; `bss:journey/profit-rule-or-limit-change-impact`, stage 2; `bss:journey/operating-budget-cycle`, stage 1.
- `pt:journey/operating-budget-setting`, stage 4; `pt:journey/budget-tracking-and-variance`, stage 4; `pt:journey/revenue-and-cost-forecast`, stage 4; `pt:journey/financial-risk-reporting`, stage 2.
- `mgmt:journey/mgmt-operating-budget-cycle`, stage 2; `tech:journey/operating-budget-cycle`, stage 2; `tech:journey/budget-tracking-and-adjustment`, stage 3.
- `mgmt:journey/yearly-pay-rate-adjustment`, stage 2, "Costing of the adjustment against budgets and envelopes": the capability of Pricing, budgeting & expense advisory that costs the planned pay adjustment against a team's budget (decided 10 December 2026, open register 2, mgmt2-007; the `uses` edge is in the Management graph). The stage's gap on how the adjustment reaches each team's budget stays open there.

Only the first was examined for this draft.

## Specification

[`../specifications/budget-planning-advice.feature`](../specifications/budget-planning-advice.feature)

## Contract

[`../contracts/budget-planning-advice.md`](../contracts/budget-planning-advice.md) (draft)

## Open questions

1. *Decided 10 December 2026 (third open register, P-19):* the corporate personnel and budget procedures ask nothing beyond the team's own agreed operating budget, with the hire counted at full cost for the rest of the budget period and no corporate approval. The advice checks that, and decides nothing (contract guarantee 11; scenario "A hire is advised on against the team's own budget at full cost"). `bss.undecided.corporate-budget-procedures-not-defined` retires.
2. **Is asking for this advice required before a hire, or optional?** The journey lists the capability at stage 2, but no recorded source says a team must use it. The domain map's stance ("enables rather than gates") points to optional; that is not a recorded decision.
3. **Which teams may use it?** The domain map scopes financial advice to Product Teams. The Technical, Business Support and Management Team journeys also use this capability for their own budgets; whether they may is not stated (gap on stage 1 of `bss:journey/budget-planning-advice`).
4. **What the advice covers for a hire.** *Decided 10 December 2026 (P-19):* full cost, meaning published base pay, employer taxes and benefits, for the rest of the budget period. Still not recorded: how employer taxes and benefits are estimated for a role, and whether other costs (equipment) are charged to a team's budget or product P&L. Both depend on the cost-allocation and profit definitions, which are still to define (Product Team domain map, open question 4). Needs agreement from `mgmt-finance-investor-relations` and `mgmt-human-resources`.
5. *Decided 7 December 2026 (Financial Advisory 5):* without product results or a forecast, partial advice on the budget effect alone goes out, naming the missing inputs. Needs agreement from `pt-finance`.
6. **Is the advice recorded, and where?** The outcome of `bss:journey/budget-planning-advice` says "with the advice recorded"; no recorded source says who keeps it or for how long. Retention would sit with Records management & retention (`bss-data-management-security`).
7. **Service level.** How quickly a team can expect the advice is for the service catalog (`bss-service-management`); nothing is published yet.
8. *Decided 7 December 2026 (Financial Advisory 4):* a Business Support role reviews the advice before issue, as the graph's mode proposes. Which role is a candidate (Pricing and budget advisor).
9. **Role names are candidates.** None of the roles above is agreed.
