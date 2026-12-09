---
id: bss:catalog/capability/operating-budget-management
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/operating-budget-management]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/contract/hiring-under-corporate-procedures
  - pt:catalog/capability/operating-budget-planning
  - mgmt:rag/organizational-operating-model
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 9)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 10)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 11)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 12)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 9)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 1)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-040)
---

# Operating budget management

Setting and managing the Business Support Team's own operating budget. This entry is written for the hiring journey, where the capability sets the cost of a planned vacancy against that budget, so that the team knows whether the planned hire fits before a vacancy is opened; setting the budget itself and managing spending through the period belong to other journeys and are not examined here.

The check is the team's own: a check, not an approval. It gives a result only (the hire fits, or it does not). There is no budget confirmation: no role, no other team and not the Management Team confirms or approves the budget for a hire (decision of 5 December 2026, Management domain map, Decisions from review). The result binds all the same: the vacancy cannot be opened until the hire fits the existing budget (later decision of the same day, same table). The common version of this capability is [Operating budget planning (common)](../../../management/knowledge-catalog/capabilities/common-operating-budget-planning.md), in the Management catalog.

## Where it sits

Subdomain **Team budget & profit-share allocation**, in the Business Support Team's **Team Management** domain. (A subdomain says where the responsibility sits; it does not act.) The domain map: "The team's operating budget, and allocating its agreed percentage of total company profits". Business Support is funded by an agreed percentage of total company profits and does not charge teams (domain map, Service Management and Scope decisions, "Funding").

The graph gives the capability no `relates_to` edge to another subdomain. It is the own-team counterpart of the Product Team's Operating budget planning.

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Business Support budget steward (`bss:role/bss-budget-steward`): "preparing and tracking the Business Support Team's operating budget". The steward keeps the budget and sets the cost against it; the steward approves and confirms nothing for a hire.
- **Contributing:** the graph lists no contributing role for this capability.
- **In the hiring journey, stage 2:** Business Support budget steward and Business Support membership coordinator (the cost of the planned vacancy).

The graph still makes the budget steward a contributor to Vacancy definition ("Confirmation of the budget for the vacancy") and to Hiring under corporate procedures ("Confirmation of the team budget for the hire"). Those two edges describe a budget confirmation, which the decision of 5 December 2026 removed; they are to be brought into line in the graph.

## How it is done

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "AI can prepare figures and scenarios; setting the budget is a judgement the team makes and answers for."

## Starts when

In the hiring journey: a staffing need has been stated (stage 1), and the cost of the planned hire is then checked against the team budget (stage 2, "Check of the hire against the team budget"). The need is not agreed by a consensus decision of its own before the check (decision of 5 December 2026, Management domain map, Decisions from review).

In its own journey (`bss:journey/operating-budget-cycle`): a budget period begins, or the team's funding changes. Not examined here.

## Ends when

In the hiring journey: the team knows whether the planned vacancy fits its operating budget. On a result of "fits" the journey moves to the consensus on opening the vacancy and the definition of the vacancy (stage 3), where the team decides knowing the need and the result of the check. On a result of "does not fit" the journey does not move to stage 3: the vacancy cannot be opened until the hire fits the existing budget (decision of 5 December 2026).

## Exceptions

Settled by a recorded decision:

- **The planned vacancy does not fit the team's operating budget.** The result binds: the vacancy cannot be opened until the hire fits the existing budget, and the team's consensus to open it can only be taken on a result of "fits". The check stays the team's own and nobody approves or confirms it. Opening the vacancy anyway by consensus, and changing the budget by consensus first so that the hire fits, were put to the steward and not chosen (decision of 5 December 2026, Management domain map, Decisions from review, "When a team's own check says a planned hire does not fit its operating budget, what can the team do?"). What the team does next is open (open question 3).
- **A change to the budget.** A budget, or a change to it, is a collective matter of the team and is agreed by its consensus (same decisions; journey `bss:journey/operating-budget-cycle`, stage 2, "Consensus on the budget"; candidate). It is not a way to open a vacancy for a hire that does not fit. When spending diverges from the budget, Project management adjusts the work plan under the team's usual planning agreement, and any change to the operating budget itself is agreed by the team's consensus here, in Team budget & profit-share allocation (steward survey, Team Management 10, 7 December 2026).
- **A budget check before a staffing need or outside help.** When no present member can cover a responsibility or the team is short of capacity, the team checks its own budget first, then decides by consensus between a staffing need and outside help within its limits (steward survey, Team Management 9). The check is the same self-managed check as for a hire: a result, not an approval.
- **The agreed budget reaches the books as a fact the team owns.** The agreed operating budget goes to the Management Team's books as a fact the team owns, not as something the books approve; profit share stays outside the operating budget, in its own allocation (steward survey, Team Management 11).
- **The team buys as a Product Team does.** The Business Support Team places its own orders; this capability confirms the team's own orders, expense claims and card spend against its operating budget, and does not place an order itself; Payables (Management Team) pays (steward survey, Team Management 12; open register, bss-040).
- **No consensus for each purchase within the budget.** A role that owns a Business Support service buys within the agreed operating budget and the Management Team's limits without a consensus decision per purchase: the people-practice trainer decides fit and buys an outside training programme (steward survey, People Enablement 9, 7 December 2026).
- **Outside help in a shortfall comes from the team's own budget.** When the team lacks coaching or legal capacity, it buys outside help itself, from its own operating budget and within its limits, after its own budget check and through a purchase stage (sourcing advice, contract, signature routing) (steward survey, Service Management 1, 7 December 2026; Team Management 9). Confirming the spend for outside help against the team's own budget sits in this capability ("spend confirmed in `bss:capability/operating-budget-management`"); it does not place the order, which is placed in the purchase stage by the capability that owns the affected service, per Service Management 1 and 2 (open register, bss-040).

Not settled; each is an open question:

- The fit of the hire with the corporate personnel and budget procedures. They are not defined (operating model, "To define"), and this capability speaks for the team's own budget only.
- The team has no agreed operating budget yet. How the team's funding becomes its operating budget, and who confirms it, is not recorded (journey map, gap on the operating budget cycle, stage 1).

## Rules it depends on

No new rule is written for this capability.

- [Hiring within corporate procedures](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md) (Management Team, draft): the reason the check exists in this journey. Its content is undefined.
- [Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md) (Management Team, draft): the vacancy is for a published role with a published base pay rate.
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft), as the Business Support domain map and the operating model extend it to this team: the decision to open the vacancy (stage 3, after this check), and any change to the budget.
- [Financial advice is advisory](../policies/financial-advice-is-advisory.md) (draft) concerns advice to Product Teams. Whether the Business Support Team takes budget advice from its own Financial Advisory domain for its own budget is not recorded.
- The binding result rests on the decision of 5 December 2026 only; no policy or invariant in a catalog states it yet.

## Used by

- `bss:journey/member-hiring`, "Hiring a Business Support Team member", stage 2, Check of the hire against the team budget.
- `bss:journey/operating-budget-cycle`, "Setting and managing the team's operating budget" (stages 1 and 3), which is this capability's own journey; and `bss:journey/demand-and-capacity-planning`, `bss:journey/budget-planning-advice` and `bss:journey/external-training-programme-adoption`. None is taken through phase 5 yet.

## Specification

[`../specifications/operating-budget-management.feature`](../specifications/operating-budget-management.feature)

## Contract

[`../contracts/operating-budget-management.md`](../contracts/operating-budget-management.md) (draft)

## Personal data

None in this journey. The cost set against the budget is the cost of a planned vacancy for a published role, never of a person: at stage 2 nobody has been selected. A member's pay is held in Human Resources (Management Team) and is not an input here.

## Open questions

1. Settled; no longer open: there is no budget confirmation. The check is the team's own and gives a result only; no role, no other team and not the Management Team confirms or approves the budget for a hire, and none is a condition of opening the vacancy or of the hand-over (decision of 5 December 2026, Management domain map, Decisions from review). The number is kept so that references to the questions below still hold.
2. Settled; no longer open: with no budget confirmation there is neither one confirmation nor two (same decision). The operation that recorded one in the tool design of Hiring under corporate procedures, and the one in this capability's own tool design, were removed. The number is kept so that references to the questions below still hold.
3. Settled; no longer open: a vacancy that does not fit the budget cannot be opened until the hire fits the existing budget (decision of 5 December 2026; Exceptions). Still open: what the team does after a result of "does not fit" (whether the need is dropped, kept or restated, and whether and when the check may be made again); what "the existing budget" covers when the budget later changes for another reason or a new period begins; and where the result is recorded, for how long a result of "fits" stands and where it is noticed that a vacancy was opened without one. Nobody approves or confirms the check, so the last may not be answered with an approval (Operating budget planning (common), open questions 9 to 11).
4. **How a planned vacancy is costed** (published base pay only, or with benefits, employer payroll taxes and equipment) and where the figures come from. Needs agreement from `mgmt-human-resources` and `mgmt-finance-investor-relations`. The answer depends on US federal law and on the state the hire works in (not known), and differs in Canada; no source is in the RAG. The cost is supplied before the vacancy is defined (stage 2 comes before stage 3), so which published role it rests on at that point is also not recorded.
5. **How the team's funding becomes its operating budget** and what the budget period is. This is the journey map's gap on the operating budget cycle and concerns the budget itself, not a hire's fit with it. Partly settled: the budget is agreed by the team's consensus and goes to the books as a fact the team owns (steward survey, Team Management 10 and 11); how it reaches the books (no context-map row) is open.
6. **Whether a budget change in this journey needs its own consensus decision.** Since the decision of 5 December 2026 the hire must fit the existing budget, and changing the budget by consensus first so that the hire fits was not chosen; whether anything of this question remains is for the steward.
7. **Corporate personnel and budget procedures are not defined.**
8. **No Business Support capability names the team's own spending decisions** (journey map, gap on the operating budget cycle, stage 3). Where they sit is settled: the team places its own orders, this capability confirms its own orders, claims and card spend against this budget, and Payables pays (steward survey, Team Management 12); the capability for it is still to be added to the graph.
9. **Role question, parked:** who holds the Business Support budget steward role is a role question for the Management domain map's open questions.
