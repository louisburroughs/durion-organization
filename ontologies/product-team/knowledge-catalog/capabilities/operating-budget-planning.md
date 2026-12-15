---
id: pt:catalog/capability/operating-budget-planning
status: accepted
steward: pt:role/team-finance-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/operating-budget-planning]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 5)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 9)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 11)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 5)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 7)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 2)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement other 18)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 6)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 16)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-055)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-089)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-123)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-024)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-027)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (3)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (9)
---

# Operating budget planning

Drafting and agreeing the team's operating budget for the product, by consensus, with Business Support's budget advice. The budget is drafted from the revenue and cost forecast, Business Support then advises and gives limit guidance on the draft, and the team agrees it by consensus last; the agreed budget is sent to the Management Team's books (steward survey, Finance 5, 6 and 8). In the journey "Hiring a team member" it is the capability through which the cost of a planned hire is set against the team's operating budget before a vacancy is opened.

## Where it sits

Subdomain **Team budget & P&L**, in the Product Team's **Finance** domain (`pt:subdomain/team-budget-pl`). The domain map gives the subdomain "the team's operating budget and its product P&L, with Business Support's advice. The Management Team keeps the books."

The graph relates the capability to three other subdomains:

- **Pricing, budgeting & expense advisory** (Business Support Team): expense, budget and funding advice (row narrowed under open register 2, Q-089, 10 December 2026; pricing advice goes to Pricing & subscriptions on its own row).
- **Pricing & subscriptions** (Product Team, Go-to-Market): source of revenue expectations from prices and plans.
- **Consensus decisions & escalation** (Product Team, Management): the team's agreement of the budget by consensus.

## Roles

All roles are candidates from the graph. None is agreed.

- **Accountable:** Team finance steward (`pt:role/team-finance-steward`). The role keeps the budget current and understood so the team can decide on it by consensus. It has no authority over members' decisions.
- **Contributing:**
  - Pricing steward (`pt:role/pricing-steward`): expected subscription revenue from prices and plans.
  - Membership coordinator (`pt:role/membership-coordinator`): cost of planned hires for the budget.
  - Team purchasing coordinator (`pt:role/team-purchasing-coordinator`): planned outside spend for the budget.
  - These inputs, with capacity cost and the agreed roadmap as it stands, reach the draft through Revenue and cost forecasting; Operating budget planning requires only the forecast (Finance 6). The graph still names the three roles here.
- **In the hiring journey, stage 2:** Team finance steward, with the Pricing and budget advisor (Business Support Team, `bss:role/pricing-and-budget-advisor`) through the capability Budget planning advice.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph:

- **Mode:** AI-led and human-approved, with AI-assisted as the secondary mode.
- **Provider:** in-house.
- **Reason given in the graph:** "AI can draft the budget from history and plans, but the team must agree it by consensus and answer for it."

## Starts when

Drawn from the triggers of the journeys that use the capability (candidates):

- A new budget period approaches, or the current budget no longer fits the product's plans.
- The Management Team authorizes a new venture and hands it to a Product Team, which needs a first operating budget.
- A member or domain identifies a need the agreed budget does not cover. In "Hiring a team member", a need for a new member has been stated (stage 1), and the cost of the planned hire is then checked against the team budget (stage 2). The need is not agreed by a consensus decision of its own before the check (decision of 5 December 2026, Management domain map, Decisions from review).

## Ends when

- The team has agreed the operating budget, or a revised budget, by consensus, and the decision is recorded by the team. Only the budget and any change to it are agreed by consensus; the plans that shape spending (a capacity plan, a revenue expectation, a results report, a work match, a credit or refund within limits) stand on their accountable role's approval, and nothing commits spend until the agreed budget holds it (Finance 7).
- Team budget & P&L has sent the agreed budget to Accounting & financial reporting (Management Team) as an agreed message, so that the books hold it (Finance 8). The books are the one register of the budget: Payables reads it there and holds none (conflict 6).
- In "Hiring a team member": the team knows whether the planned hire fits its operating budget. The check is the team's own: a check, not an approval, and there is no confirmation of the budget by any role, any other team or the Management Team (decision of 5 December 2026). On a result of "fits" the journey moves to the consensus to open, and the opening of, the vacancy within corporate hiring procedures (stage 3). On a result of "does not fit" the journey does not move to stage 3: the vacancy cannot be opened until the hire fits the existing budget (decision of 5 December 2026).

## Exceptions

- **The planned hire does not fit the budget.** The result binds: the vacancy cannot be opened until the hire fits the existing budget, and the team's consensus to open it can only be taken on a result of "fits" (decision of 5 December 2026, Management domain map, Decisions from review). The check stays the team's own and nobody approves or confirms it. Opening the vacancy anyway by consensus, and changing the budget by consensus first so that the hire fits, were put to the steward and not chosen. As advice only: Business Support explores funding, phasing, pricing or cost alternatives with the team; it does not simply say no. It advises and the Product Team decides. (Operating model, section 09; evidence only, see "Rules it depends on".) Taking an alternative does not by itself open the vacancy: the hiring journey that gave "does not fit" ends, and a later check gives "fits" only in a new hiring journey restarted from the need, against the agreed budget in force at that time (pt2-024). Which alternatives can lead there is not recorded (open question 11).
- **The team cannot reach consensus on the budget.** The budget is not settled by a vote or a tie-breaker. Business Support can facilitate; an unresolved issue is sent by the Consensus facilitator to the Management Team for a decision, which binds the team once the team and facilitation have both failed (K-03). (Domain map, Consensus decisions & escalation; escalation path E-0 to E-3, `ontologies/management/domain-models/reviews/open-register-3/REVISIT.md`, The Board, 10 December 2026.)
- **The need is not covered after reprioritization** (a need other than a planned hire; for a hire, see the first exception). The journey "Revising the budget for an unplanned need" ends with the need covered by a revised agreed budget, deferred or refused. A revised draft budget goes to the team's consensus; Budget tracking and variance records a deferral or refusal; extra funding is a separate funding request to Product portfolio management (Management Team), which decides with Capital planning (Finance 9).
- **The limits or the budget have no values yet.** Business Support's limit guidance on the draft is not skipped and does not hold up the budget: it is recorded as "not given, values missing" and the team goes on to its consensus (Procurement Advisory 2, Business Support).
- **The team asks for budget advice without product results or a forecast.** The team assembles what it has (product results, forecast, recorded spend) and shares it with its request; advice still goes out, as partial advice naming the missing inputs (Financial Advisory 5 and 7, Business Support). For the operating budget itself the forecast is always there (Finance 6).
- **Sales targets.** They never reach the draft; commercial plans arrive only as the revenue expectation carried in the forecast (Marketing & Analytics Enablement other 18, Business Support).
- **An item in the draft is above a limit** (outside buying, contract signature or team pricing). The team may plan it in the draft; the Management Team decides the item, as for signature. Whether it is above the limit is checked once, by the one check against the value published in the service catalog (Finance 11). The limits are not yet defined.

## Rules it depends on

- [Consensus, never voting](../invariants/consensus-not-voting.md) (`pt`, invariant): the budget is agreed by consensus.
- [Hiring within corporate procedures](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md) (`mgmt`, policy): a team selects and hires "within corporate personnel and budget procedures". The procedures themselves are not yet defined. Since The Board's confirmation 3 (10 December 2026) the policy also holds, as a numbered point, the rule that the result of the team's own budget check binds the vacancy (the first exception above).
- [Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md) (`mgmt`, policy): roles have published pay rates. Whether the published base pay is the figure used to cost a planned hire in the budget is not recorded (see Open questions).

Recorded statements this capability rests on, for which no catalog rule entry exists yet and which this entry does not turn into rules:

- "The Management Team keeps the books" (Product Team domain map, Finance, Team budget & P&L). The rule would belong to the Management Team.
- "Purchases stay within the team budget" (Product Team context map, link Team budget & P&L to Purchasing & outside services).
- Business Support "advises and the Product Team decides", and instead of "the budget will not allow it" it explores "funding, phasing, pricing or cost alternatives" (operating model, section 09). The operating model is a working draft and evidence, not policy; the rule would belong to the Business Support Team.

## Used by

Product Team journeys:

| Journey | Stage |
| --- | --- |
| `pt:journey/member-hiring`, Hiring a team member | 2, Check of the hire against the team budget |
| `pt:journey/operating-budget-setting`, Setting the team's operating budget | 4, Drafting of the operating budget |
| `pt:journey/new-product-initial-budget`, Funding and first budget for a newly authorized product | 3, Drafting and agreement of the first budget |
| `pt:journey/budget-revision`, Revising the budget for an unplanned need | 3, Decision on reprioritization within the budget |
| `pt:journey/revenue-expectation`, Forecasting revenue expectations | 3, Handover to the budget and forecast |
| `pt:journey/capacity-and-cost-cycle`, Planning production capacity and its cost | 3, Input to the budget and forecast |
| `pt:journey/roadmap-cycle`, Agreeing the product roadmap | 5, Check of funding and capacity |
| `pt:journey/product-results-and-portfolio-exchange`, Reporting product results and receiving portfolio decisions | 6, Receipt of portfolio decisions, funding and capacity |
| `pt:journey/product-transfer`, Transferring a product to successors or another team | 6, Transfer of budget and profit participation |

Other teams' journeys (from their graphs):

| Journey | Stage |
| --- | --- |
| `bss:journey/budget-planning-advice`, Advising a team on its budget | 5 |
| `bss:journey/plan-does-not-fit`, Finding a viable path when a plan does not fit the budget | 5 |
| `bss:journey/profit-rule-or-limit-change-impact`, Advising teams on a change in profit rules or limits | 4 |
| `bss:journey/over-limit-purchase-advice`, Advising on a purchase that does not fit the team's budget or limits | 4 |
| `mgmt:journey/portfolio-capital-allocation`, Allocating capital and funding envelopes across the product portfolio | 3 |
| `tech:journey/capacity-planning-practice-adoption`, Adopting capacity planning practice | 3 |

## Specification

[`../specifications/operating-budget-planning.feature`](../specifications/operating-budget-planning.feature)

## Contract

[`../contracts/operating-budget-planning.md`](../contracts/operating-budget-planning.md) (draft)

## Open questions

1. **The corporate personnel and budget procedures a hire must fit are not defined** (domain map open question 3; the gap on stage 2 of "Hiring a team member"). Until they are, what "the hire fits the budget" must mean to the Management Team is unknown, and no scenario is written for it.
2. Settled; no longer open: a result of "does not fit" stops the vacancy, which cannot be opened until the hire fits the existing budget, whether or not an alternative is taken (decision of 5 December 2026, Management domain map, Decisions from review). What is still open is in questions 11 to 13.
3. Settled (Finance 9): extra funding is a separate funding request to Product portfolio management, which decides with Capital planning. Which Management Team capability takes the request is not in the graph. Settled (pt-055, 9 December 2026): this capability sends the request for a new product's first budget, and Budget tracking and variance sends it for a running team's shortfall; both send it to Product portfolio management and no longer carry it "for now". Settled (pt-089): the agreed budget is sent to the books by the operation `hand-over-agreed-budget` of this capability's tool design. Settled (conflict 16): the funding request is handed off to Product portfolio management and is not a stage of the budget-revision journey; the Management Team's own-budget capabilities (`team-spending-decisions`) and `trade-off-reporting` do not return to a Product Team stage.
4. **How a planned hire is costed.** Whether the cost is the published base pay for the role, and whether it includes benefits, employer payroll taxes and equipment, is not recorded. The figures sit with the Management Team (Human Resources; Finance & Investor Relations).
5. **Whether the budget check in the hiring journey needs its own consensus decision.** Settled in part by the decisions of 5 December 2026: the check is self-managed by the team, a check and not an approval, and the only consensus before selection is the consensus to open the vacancy (stage 3). The hire must fit the existing budget, and changing the budget by consensus first so that the hire fits was not chosen; whether anything of this question remains (a hire that "changes the budget") is for the steward.
6. Settled (Finance 8): Team budget & P&L sends the agreed budget to Accounting & financial reporting as an agreed message. Settled (pt2-027, 10 December 2026): it travels as the event `pt:event/operating-budget-planning/agreed-budget-handed-over` under `pt:catalog/contract/team-budget-pl-to-accounting-financial-reporting-agreed-budget`, and the funding requests under the two-way `pt:catalog/contract/team-budget-pl-to-product-portfolio-management-funding-requests`. Settled (The Board's confirmation 9, 10 December 2026): Product portfolio management answers with Capital planning (`mgmt:capability/investment-case-management`); the decision back is the event `mgmt:event/investment-case-management/funding-request-decided`, received in this subdomain by Budget tracking and variance (`pt:operation/budget-tracking-and-variance/record-funding-decision`) for both kinds of request.
7. **The budget period** (how long a budget runs and when it is set) is not recorded.
8. **Whether Business Support services are charged to a team's budget**, and on what basis, is not recorded (gap on stage 2 of "Setting the team's operating budget").
9. **Funding for products that are not yet profitable**, and how the operating budget relates to profit participation (which "supplements" it, operating model section on profit participation), wait on the profit definitions (domain map open question 4).
10. **The role "Team finance steward" is a candidate.** Who holds it is a role question, parked in the Management domain map's open questions.
11. Settled in part (pt-123, 9 December 2026): after a result of "does not fit", Budget tracking records a deferral or refusal, a revised draft budget goes to the team's consensus, extra funding is a separate request to Product portfolio management, and the vacancy is not opened while the hire does not fit. Settled further (pt2-024, 10 December 2026, Board answer 5): the revised draft budget never opens the vacancy in the hiring journey that gave "does not fit", which ends; a later check gives "fits" only in a new hiring journey restarted from the need, against the agreed budget in force at the time of that check. Still not recorded: which alternatives (funding, phasing, pricing or cost) may lead to a result of "fits" in that new journey (common entry, open question 9).
12. Settled (pt2-024, 10 December 2026): "the existing budget" means the agreed budget in force at the time of the check. A budget changed by consensus to make the hire fit does not open the vacancy in the same journey (decision of 5 December 2026).
13. **How the binding result is held to.** **Proposal** (pt2-024, Q10; stays a Proposal, and how long a "fits" result stands is `pt-finance`'s to say): this capability records each result with its date and the agreed-budget version it was checked against; a result of "fits" stands until the vacancy is opened or that budget changes, whichever comes first; the consensus to open the vacancy cites it. Nobody approves or confirms the check. Settled (pt2-024, Q11, as changed by The Board's confirmation 3 of 10 December 2026): the rule that the result binds (contract guarantee 6) is a numbered point of the policy `mgmt:catalog/policy/hiring-within-corporate-procedures`, an application policy changeable by decision and not an invariant; the separate invariant entry is removed.
