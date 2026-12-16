---
id: pt:catalog/contract/operating-budget-planning
status: accepted
steward: pt:role/team-finance-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/operating-budget-planning
graph_nodes: [pt:capability/operating-budget-planning]
sources:
  - pt:catalog/capability/operating-budget-planning
  - pt:catalog/specification/operating-budget-planning
  - pt:catalog/invariant/consensus-not-voting
  - mgmt:catalog/policy/hiring-within-corporate-procedures
  - bss:catalog/capability/budget-planning-advice
  - bss:catalog/policy/financial-advice-is-advisory
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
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
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-053)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-021, P-01, P-19, P-31, P-48)
  - ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-025, bss4-046, C-08, P-36)
---

# Operating budget planning: capability contract

Promises a Product Team that the cost of a planned hire is set against its operating budget, so the team knows whether the hire fits before the vacancy is opened, and that the vacancy can be opened only on a result of "fits". Written for `pt:journey/member-hiring`, stage 2 ("Check of the hire against the team budget"). Guarantees 7 to 11 were added from the steward survey decisions of 7 December 2026 (Finance 5 to 9 and 11) for setting and revising the budget (`pt:journey/operating-budget-setting`, `pt:journey/budget-revision`); the capability's other journeys were not examined. The capability sits in **Team budget & P&L** (`pt:subdomain/team-budget-pl`). It is a draft of a candidate capability; all roles named are candidates.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The membership need | A stated need for a new member (stage 1); not a consensus decision (decision of 5 December 2026) | Membership & hiring (`pt:capability/membership-need-identification`) | no | always (spec scenario 2, first Given) |
| The cost of the planned hire | A cost for a planned position, not for a person; counted at full cost (published base pay, employer taxes and benefits) for the rest of the budget period (P-19) | Membership & hiring; Membership coordinator | no | always (spec scenario 2, second Given) |
| The team's operating budget | The budget the cost is set against | Team budget & P&L; Team finance steward | no | always (spec scenario 2, When) |
| Budget or expense advice | Advice on the draft or on an expense, or alternatives when the hire does not fit; defined by `bss:catalog/contract/budget-planning-advice`. Widened from "Budget advice" (open register 2, Q-053, 10 December 2026): expense advice (`bss:event/expense-advice/expense-advice`) is read when the revised budget is drafted, and funding, phasing or lower-cost alternatives (`bss:event/funding-and-phasing-options/alternatives-set-out`) when the team records which alternative it takes; never a precondition. The team assembles its product results, forecast and recorded spend and shares them with its request; advice without results or a forecast still goes out as partial advice naming what is missing (Financial Advisory 5 and 7) | Pricing, budgeting & expense advisory (Business Support Team) | no | when the team asks for it; *Proposed:* whether asking is required is Open there (Business Support entry, open question 2) |
| The revenue and cost forecast | The approved forecast, carrying revenue expectations, capacity cost, the agreed roadmap as it stands and the people the work needs (Finance 6). Commercial plans reach it only as the revenue expectation, never as sales targets (Marketing & Analytics Enablement other 18) | Team budget & P&L (`pt:capability/revenue-and-cost-forecasting`, same subdomain) | no | always, to draft the operating budget (not for the hiring check) |
| Limit guidance on the draft | Business Support's guidance on the draft against the published limits (Finance 5), or "not given, values missing" when the limits or the budget do not exist yet (Procurement Advisory 2) | Pricing, budgeting & expense advisory (`bss:capability/budget-and-limit-guidance`) | no | when the draft is reviewed, before the team's consensus; the stage is not skipped and does not wait for missing values |
| The result of the limit check | Whether an item is above a limit, from the one check against the value in the service catalog (Finance 11) | *Proposed:* Open: which capability holds the one check is not recorded | no | when the draft holds outside buying, a contract or a credit |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The result of the check | Whether the planned hire fits the team's operating budget (fits / does not fit). The team's own check, not an approval; its result binds (guarantee 6) | The Product Team, for its consensus decision on opening the vacancy (stage 3), which can be taken only on a result of "fits"; Membership & hiring, where the vacancy is opened only on that result | no |
| The team's decision on an alternative | Which funding, phasing, pricing or cost alternative the team takes, if any. It does not by itself open the vacancy (guarantee 6) | The Product Team | no |
| A revised agreed budget, recorded by the team | The team's consensus decision | Team budget & P&L | no (when the team changes its budget. Not a way to open a vacancy for a hire that does not fit: changing the budget first so that the hire fits was not chosen, decision of 5 December 2026; guarantee 6; question 2) |
| The agreed budget, for the books | The operating budget, or a change to it, the team agreed by consensus (Finance 8) | Accounting & financial reporting (Management Team; `mgmt:capability/team-and-consolidated-bookkeeping`), as the event `pt:event/operating-budget-planning/agreed-budget-handed-over`, on the row "The team's agreed budget, registered", under `pt:catalog/contract/team-budget-pl-to-accounting-financial-reporting-agreed-budget` (pt2-027) | no |
| A funding request | A request for funding beyond the agreed budget (Finance 9) | Product portfolio management (Management Team), which decides with Capital planning, as the event `pt:event/operating-budget-planning/extra-funding-requested`, on the two-way row "Funding requests; the decision back", under the two-way cross-domain contract `pt:catalog/contract/team-budget-pl-to-product-portfolio-management-funding-requests` (pt2-027). The Management side is `mgmt:capability/investment-case-management`, which answers with Capital planning; the decision back, `mgmt:event/investment-case-management/funding-request-decided`, is received by Budget tracking and variance (`record-funding-decision`), not here (The Board's confirmation 9, 10 December 2026) | no |

The result is the only output of the check. No role, no other team and not the Management Team confirms or approves the budget for a hire; the team weighs the result in its consensus decision to open the vacancy (decision of 5 December 2026, Management domain map, Decisions from review). The result binds all the same: a result of "does not fit" stops the vacancy, and the consensus to open it can only be taken on a result of "fits" (later decision of 5 December 2026, same table). What is passed on is the result of the team's own check, never a confirmation.

## Preconditions

1. A membership need has been stated (spec scenario "The cost of a planned hire is set against the team's operating budget"; made true by `pt:capability/membership-need-identification`, stage 1). No consensus decision on the need is required: the only consensus before selection is the consensus to open the vacancy, at stage 3, after this check (decision of 5 December 2026, Management domain map, Decisions from review).
2. The cost of the planned hire has been supplied (spec scenario "The cost of a planned hire is set against the team's operating budget"; capability entry, Roles).
3. The team has an operating budget to set the cost against (same scenario; made true by this capability in `pt:journey/operating-budget-setting`). It is the agreed budget in force at the time of the check (pt2-024); before a first operating budget, the product's funding envelope (bss4-046).
4. To draft the operating budget: the Team finance steward has approved a revenue and cost forecast (scenarios "The team agrees its operating budget by consensus" and "The draft budget is not started without an approved forecast"; made true by `pt:capability/revenue-and-cost-forecasting`; Finance 6).

## Guarantees

1. The team knows whether the planned hire fits its operating budget, and has that result before the vacancy is opened (scenario "The cost of a planned hire is set against the team's operating budget").
2. A result of "does not fit" is an outcome of the check, not a failure of it: the check has ended and its result stands. The team may ask Business Support for advice, is given alternatives, and decides which, if any, to take (scenario "A planned hire does not fit the budget and Business Support helps find a path"). What the result means for the vacancy is guarantee 6.
3. The result never comes from Business Support as an approval or a refusal of the hire (same scenario; [`financial-advice-is-advisory`](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md)).
4. A budget, or a change to it, is agreed only by consensus and recorded by the team; never by a majority vote or a tie-breaker (scenarios "The team agrees its operating budget by consensus" and "The team cannot reach consensus on the budget").
5. It promises nothing about fit with the corporate personnel procedures (journey gap on stage 2; domain map open question 3). The budget half is decided (third open register, P-19, The Board, 10 December 2026; draft): the team checks a hire against its own agreed operating budget, counting full cost (published base pay, employer taxes and benefits) for the rest of the budget period; there is no corporate approval; if the hire does not fit, the vacancy is not opened. The check this capability gives is that check. The personnel half is P-48 (a short procedure with a transfer annex, `pt-management`'s), not yet written into the Management Team's policy.
6. The result binds. On a result of "does not fit" the vacancy cannot be opened until the hire fits the existing budget, and the team's consensus to open it can only be taken on a result of "fits". The check stays the team's own and nobody approves or confirms it. Opening the vacancy anyway by consensus, and changing the budget by consensus first so that the hire fits, do not open it (scenarios "A planned hire that does not fit the budget stops the vacancy", "A hire that does not fit is not opened by the team agreeing to open it anyway" and "A hire that does not fit is not opened by changing the budget first"; decision of 5 December 2026, Management domain map, Decisions from review). A revised draft budget the team agrees after a result of "does not fit" never opens the vacancy in the hiring journey that gave that result; that journey ends. A later check gives "fits" only in a new hiring journey restarted from the need, against the agreed budget in force at the time of that check (scenario 'A revised budget never opens the vacancy in the hiring journey that gave "does not fit"'; open register 2, pt2-024, Board answer 5). Guarantee 6 is a numbered point of the policy `mgmt:catalog/policy/hiring-within-corporate-procedures`, an application policy changeable by decision, not an invariant (pt2-024, Q11, as changed by The Board's confirmation 3 of 10 December 2026).

7. The draft is made from the forecast alone: cost, roadmap and people inputs reach it only through Revenue and cost forecasting (scenario "The draft budget is not started without an approved forecast"; Finance 6). Commercial plans reach it only as the revenue expectation carried in the forecast, never as sales targets (scenario "Sales targets never reach the budget"; Marketing & Analytics Enablement other 18).
8. Business Support's budget advice and limit guidance come on the draft, and the team's consensus is the last step; the guidance is an input and never an approval or a refusal (scenario "Business Support's advice and limit guidance come on the draft, before the team's consensus"; Finance 5; `bss:catalog/policy/financial-advice-is-advisory`). The team assembles its product results, forecast and recorded spend and shares them with its request for advice (Financial Advisory 7). The guidance stage is not skipped and does not wait: where the limits or the budget do not exist yet, it is recorded as "not given, values missing" and the team goes on to its consensus (scenario "Limit guidance with values missing does not hold up the budget"; Procurement Advisory 2).
9. Only the budget and any change to it are agreed by consensus. A plan that shapes spending stands on its accountable role's approval, and nothing commits spend until the agreed budget holds it (scenario "A plan that shapes spending commits no spend until the agreed budget holds it"; Finance 7).
10. The agreed budget, and each agreed change to it, is sent to Accounting & financial reporting as an agreed message (scenario "The team agrees its operating budget by consensus"; Finance 8). Actuals come back from the books to Budget tracking and variance, not here.
11. An item above a limit may stay in the plan, but is not committed until the Management Team has decided it, as for signature; the limit is checked once, against the value published in the service catalog (scenario "An item above a limit may be planned, and the Management Team decides it"; Finance 11). Extra funding is a separate request to Product portfolio management, and the agreed budget is unchanged until the team agrees a revision (scenario "Extra funding is a separate request to Product portfolio management"; Finance 9).

## Error behaviour

Codes are proposed in the notes for the team's `contracts/errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No membership need has been stated | `pt.not-ready.membership-need-not-stated` (replaces the earlier "need not agreed" code here: no consensus decision on the need is required) | No result is given; the budget is unchanged | Return to stage 1 and state the need |
| The cost of the planned hire has not been supplied | `pt.not-ready.hire-cost-not-supplied` | No result is given; the budget is unchanged | Supply the cost (Membership & hiring) and ask again |
| The team has no operating budget to set the cost against | `pt.not-ready.operating-budget-missing` | No result is given | Set the budget first (`pt:journey/operating-budget-setting`) |
| *Proposed.* The caller asks whether the hire fits the corporate personnel procedures | `pt.undecided.hire-budget-procedures-undefined` (to be narrowed to the personnel half: P-19 settles the budget half) | Only the result against the team's own budget, at full cost for the rest of the budget period, is given (P-19) | Raise the open question (domain map open question 3) |
| The result of the check is "does not fit" and the vacancy is to be agreed, defined or opened | `pt.declined.hire-does-not-fit-budget` (replaces the earlier `undecided` code for a hire that does not fit: the case is decided) | The result "does not fit" stands; the vacancy is not opened and no consensus to open it stands (guarantee 6) | Do not open the vacancy; this hiring journey ends. The team may start a new hiring journey from the need, whose own check is made against the agreed budget in force at that time (guarantee 6; pt2-024) |
| *Proposed.* The hire changes the budget and the team does not reach consensus on the change | Open: the code belongs to Consensus decision-making's contract | The budget is not agreed and stays as it was (scenario "The team cannot reach consensus on the budget") | Ask Business Support to coach and advise; an unresolved issue goes to the Management Team. Whether this row still applies to a hire is for the steward (question 2) |
| The operating budget is to be drafted and no approved forecast exists (precondition 4) | `pt.not-ready.forecast-not-approved` (existing; Revenue and cost forecasting) | No draft is made (guarantee 7) | Have the forecast approved first |
| Agreed sales targets are to be sent to the budget other than as the revenue expectation | `pt.not-permitted.sales-targets-sent-to-budget-directly` (new, proposed by `pt-go-to-market`) | Nothing is taken into the draft; the budget is unchanged (guarantee 7) | Bring the expectation through Revenue and cost forecasting |
| Spend is to be committed under an item above a limit that the Management Team has not decided | `pt.not-ready.above-limit-item-not-decided` (existing; third open register, pt3-019; fourth open register, pt4-025) | Nothing is committed for the item; it stays in the plan (guarantee 11) | Send the item to the Management Team for its decision |

Failures of the advice itself are defined by `bss:catalog/contract/budget-planning-advice`, not here.

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: guarantee 4. Precondition 1 no longer rests on it (the need is stated, not agreed by consensus).
- Guarantee 6 rests on the decision of 5 December 2026 (Management domain map, Decisions from review, "When a team's own check says a planned hire does not fit its operating budget, what can the team do?"), written as a numbered point of `mgmt:catalog/policy/hiring-within-corporate-procedures` (confirmation 3, 10 December 2026; not an invariant).
- `mgmt:catalog/policy/hiring-within-corporate-procedures`: the reason the check exists in this journey, and the home of guarantee 6. The corporate personnel and budget procedures it refers to are undefined, so they show only as guarantee 5 and the `undecided` code.
- `bss:catalog/policy/financial-advice-is-advisory` (Business Support's rule; honoured from the team's side): guarantees 3 and 8.
- Guarantees 7 to 11 rest on the steward survey decisions Finance 5 to 9 and 11 (Product Team, Decisions from review).

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/membership-need-identification` | precedes | `pt:capability/operating-budget-planning` | Stage 1 before stage 2; precondition 1: the check starts from a stated need (decision of 5 December 2026) |
| `pt:capability/operating-budget-planning` | precedes | `pt:capability/consensus-decision-making` | Stage 2 before stage 3: the team decides by consensus whether to open the vacancy knowing the result of the check, and can take that decision only on a result of "fits" (decisions of 5 December 2026; guarantee 6). Kept as `precedes`, as in the common contract: Consensus decision-making is used in other journeys, where it does not depend on a budget check |
| `pt:capability/vacancy-definition` | requires | `pt:capability/operating-budget-planning` | Guarantee 6: the vacancy cannot be opened until the team's own check gives "fits" against the existing budget (decision of 5 December 2026). It depends on the result of the check, not on a confirmation |
| `pt:capability/responsibility-allocation` | precedes | `pt:capability/operating-budget-planning` | Stage 1 comes before stage 2; no source shows the check uses its output |
| `pt:capability/operating-budget-planning` | precedes | `mgmt:capability/hiring-procedures` | Stage 2 before stage 3; the result is held "before the vacancy is opened". The vacancy needs a result of "fits" (guarantee 6); what the corporate procedures themselves need is Open (procedures undefined) |
| `pt:capability/operating-budget-planning` | precedes | `mgmt:capability/role-and-pay-frameworks` | Stage 2 before stage 3 |
| `pt:capability/operating-budget-planning` | precedes | `bss:capability/role-and-pay-framework-alignment` | Stage 2 before stage 3 |
| `pt:capability/operating-budget-planning` | precedes | `mgmt:capability/conditions-of-employment-publication` | Stage 2 before stage 3 |
| `pt:capability/operating-budget-planning` | requires | `pt:capability/revenue-and-cost-forecasting` | Precondition 4: the draft is made from the forecast alone (Finance 6) |
| `pt:capability/operating-budget-planning` | precedes | `bss:capability/budget-and-limit-guidance` | Guarantee 8: the guidance comes on the draft (Finance 5) |
| `pt:capability/operating-budget-planning` | triggers | `mgmt:capability/team-and-consolidated-bookkeeping` | Guarantee 10: the agreed budget is sent to the books (Finance 8), as the event `agreed-budget-handed-over` (pt2-027) |

Removed by the decision of 5 December 2026 (the need is not agreed by a consensus of its own before the check): the row in which this capability `requires` `pt:capability/consensus-decision-making`. No typed edge is reported to `bss:capability/budget-planning-advice` (same stage). The advice starts on the team's separate request, so it is not triggered; it works on this capability's draft, so the two are not parallel; and no source says the check cannot end without it. Left to Business Support's contract.

## Links

- Capability entry: [`../capabilities/operating-budget-planning.md`](../capabilities/operating-budget-planning.md)
- Specification: [`../specifications/operating-budget-planning.feature`](../specifications/operating-budget-planning.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md); [`hiring-within-corporate-procedures`](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md); [`financial-advice-is-advisory`](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md)
- Decisions (domain map "Decisions from review" row, ADR or DDR): Management domain map, Decisions from review, 5 December 2026 (the need is not a consensus decision of its own before the budget check; the budget check is self-managed by the hiring team, a check and not an approval; the vacancy cannot be opened until the hire fits the existing budget).
- Common contract of the slot this capability fills: [`common-operating-budget-planning`](../../../management/knowledge-catalog/contracts/common-operating-budget-planning.md).
- Cross-domain contracts it relies on: [`team-budget-pl-to-accounting-financial-reporting-agreed-budget`](team-budget-pl-to-accounting-financial-reporting-agreed-budget.md) and [`team-budget-pl-to-product-portfolio-management-funding-requests`](team-budget-pl-to-product-portfolio-management-funding-requests.md) (Product Team's; pt2-027). The advice is covered by Business Support's capability contract `bss:catalog/contract/budget-planning-advice` (expected id; `../../../business-support/knowledge-catalog/contracts/budget-planning-advice.md`), over the context-map row "Team budget & P&L | expense, budget and funding advice | Two-way" (Product Team context map, Business Support Team; narrowed from "pricing, expense, budget and funding advice" under open register 2, Q-089, 10 December 2026).

## Open questions

1. Settled; no longer open: a hire that does not fit stops the vacancy, whether or not an alternative is taken (guarantee 6; decision of 5 December 2026). The number is kept so that references to the questions below still hold. What is still open is in questions 8 to 10.
2. **Whether the check needs its own consensus decision** when the hire changes the agreed budget. Stage 2 lists no Consensus decision-making. Since guarantee 6 the hire must fit the existing budget, and changing the budget by consensus first so that the hire fits was not chosen; whether anything of this question remains is for the steward, as is the last error row (a hire that "changes the budget").
3. **How a planned hire is costed** (published base pay only, or with benefits, employer payroll taxes and equipment) and where the figures come from. Settled in part (P-19): full cost, published base pay, employer taxes and benefits, for the rest of the budget period; equipment is not recorded. Parked; needs agreement from `mgmt-human-resources` and `mgmt-finance-investor-relations`. The answer depends on US federal law and the state the hire works in (state unknown), and differs in Canada.
4. **No context-map row carries the cost of a planned hire** from Membership & hiring to Team budget & P&L, and stage 2 does not list the Membership coordinator, though the graph and the specification name that role as the source. The input is stated from the specification; no link is invented here. Parked.
5. **The corporate personnel procedures are not written** (domain map open question 3). The budget procedure is decided (P-19) and the personnel procedure's shape is decided (P-48); neither is yet in `mgmt:catalog/policy/hiring-within-corporate-procedures`. A product that does not yet make a profit gets its own funding envelope, set by the Management Team at the investment decision and released in phases (P-01; no figure). Settled in part (fourth open register, 11 December 2026; draft): before a first operating budget, "its budget" means the product's funding envelope (bss4-046, consent), so Team budget & P&L plans against the envelope until then, and extra funding stays the team's own request to Product portfolio management (guarantee 11). Capital planning sets the funding envelope for the whole portfolio; Product portfolio management sets each venture's envelope (amount, time box and milestones) within it at the investment decision (C-08 option A); the figures are set per venture, and a review (never automatic closure) opens when losses exceed the envelope for two consecutive quarters or a milestone is missed by more than one quarter, unless the authorization says otherwise (P-36 option A; no company-wide figure). How the envelope is carried into the first operating budget is not written. The outside-buying limit that items above a limit are tested against is one purchase up to 10% of the team's approved yearly budget (P-31).
6. **Whether the budget must be the agreed one for the current period**; the budget period is not recorded. Settled (pt2-024): the agreed budget in force at the time of the check. The budget period itself is not recorded.
7. None of the parked points in the Management domain map, open question 8, touches this contract.
8. **What the team does after a result of "does not fit":** settled in part (pt-123, 9 December 2026): Budget tracking records a deferral or refusal, a revised draft budget goes to the team's consensus, extra funding is a separate request to Product portfolio management, and the vacancy is not opened while the hire does not fit. Settled further (pt2-024, 10 December 2026, Board answer 5): the revised draft budget never opens the vacancy in the hiring journey that gave "does not fit", which ends; the check is made again only in a new hiring journey restarted from the need (guarantee 6). Still not recorded: which of the alternatives Business Support can set out may lead to a result of "fits" in that new journey (common contract, open question 9). The journey has no branch to `pt:journey/budget-revision` or `bss:journey/plan-does-not-fit`.
9. Settled (pt2-024, 10 December 2026): "the existing budget" means the agreed budget in force at the time of the check. A budget the team changed by consensus to make that hire fit does not open the vacancy in the same journey (decision of 5 December 2026); in a new hiring journey restarted from the need, the check is made against whatever agreed budget is then in force.
10. **How the binding result is held to.** **Proposal** (pt2-024, Q10; stays a Proposal, and how long a "fits" result stands is `pt-finance`'s to say): Operating budget planning records each result with its date and the agreed-budget version it was checked against; a result of "fits" stands until the vacancy is opened or that budget changes, whichever comes first; the consensus to open the vacancy cites the result, and a missing citation is noticed there. Not adopted; nothing in the tool design records it yet.
11. Settled (pt2-024, Q11; changed by The Board's confirmation 3, 10 December 2026): guarantee 6 is a numbered point of the policy `mgmt:catalog/policy/hiring-within-corporate-procedures` (an application policy, changeable by decision), written once in the Management catalog; the separate invariant entry and its graph node are removed, and the policy is linked to the common operating-budget-planning slot.
12. **Which capability holds the one limit check** against the value published in the service catalog (Finance 11) is not recorded, and the limits themselves are not defined. Needs agreement from `mgmt-strategy-governance` and `bss-service-management`.
13. Settled (pt2-027, 10 December 2026): the agreed budget travels as the event `pt:event/operating-budget-planning/agreed-budget-handed-over`, consumed by `mgmt:capability/team-and-consolidated-bookkeeping`, under one cross-domain contract on the row "The team's agreed budget, registered"; the funding requests travel as the events `pt:event/operating-budget-planning/extra-funding-requested` and `pt:event/budget-tracking-and-variance/extra-funding-requested`, under a two-way cross-domain contract on the row Team budget & P&L to Product portfolio management, "Funding requests; the decision back", which `mgmt-strategy-governance` accepts. Both contracts are written. Settled (The Board's confirmation 9, 10 December 2026): Product portfolio management answers with Capital planning through `mgmt:capability/investment-case-management`; the decision back is the event `mgmt:event/investment-case-management/funding-request-decided`, and its Product Team receiver is `pt:operation/budget-tracking-and-variance/record-funding-decision`, for the request of either capability (draft names, confirmation 17). The operations `hand-over-agreed-budget` and `request-extra-funding` in the tool design send them (pt-089, pt-055); this capability sends the funding request for a new product's first budget, Budget tracking and variance for a running team's shortfall. Settled (conflict 6): the books are the one register of the agreed budget, and Payables reads it there. Settled (conflict 16): the funding request is handed off to Product portfolio management and is not a stage of the budget-revision journey.
