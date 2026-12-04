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
---

# Operating budget management

Setting and managing the Business Support Team's own operating budget. This entry is written for the hiring journey, where the capability sets the cost of a planned vacancy against that budget and gives the budget confirmation for the vacancy; setting the budget itself and managing spending through the period belong to other journeys and are not examined here.

## Where it sits

Subdomain **Team budget & profit-share allocation**, in the Business Support Team's **Team Management** domain. (A subdomain says where the responsibility sits; it does not act.) The domain map: "The team's operating budget, and allocating its agreed percentage of total company profits". Business Support is funded by an agreed percentage of total company profits and does not charge teams (domain map, Service Management and Scope decisions, "Funding").

The graph gives the capability no `relates_to` edge to another subdomain. It is the own-team counterpart of the Product Team's Operating budget planning.

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Business Support budget steward (`bss:role/bss-budget-steward`): "preparing and tracking the Business Support Team's operating budget".
- **Contributing:** the graph lists no contributing role for this capability.
- **In the hiring journey, stage 3:** Business Support membership coordinator (the vacancy), Business Support budget steward, and the Management Team's People and pay framework steward (the published role and its base pay).

The graph makes the budget steward a contributor to Vacancy definition ("Confirmation of the budget for the vacancy") and to Hiring under corporate procedures ("Confirmation of the team budget for the hire").

## How it is done

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "AI can prepare figures and scenarios; setting the budget is a judgement the team makes and answers for."

## Starts when

In the hiring journey: the team has agreed by consensus to open a vacancy (stage 2) and the vacancy is being defined (stage 3, "Definition of the vacancy and budget confirmation").

In its own journey (`bss:journey/operating-budget-cycle`): a budget period begins, or the team's funding changes. Not examined here.

## Ends when

In the hiring journey: the team knows whether the planned vacancy fits its operating budget, and the budget steward's confirmation of the team budget for the vacancy has been given to Membership & hiring; or it has not been given and the vacancy goes no further on budget grounds (what then follows is open).

## Exceptions

No recorded decision settles an exception for this capability. Each of these is an open question:

- The planned vacancy does not fit the team's operating budget.
- The vacancy would need the budget to change. A budget, or a change to it, is a collective matter of the team (journey `bss:journey/operating-budget-cycle`, stage 2, "Consensus on the budget"; candidate), so a change goes to Consensus decision-making.
- The fit of the hire with the corporate personnel and budget procedures. They are not defined (operating model, "To define"), and this capability speaks for the team's own budget only.
- The team has no agreed operating budget yet. How the team's funding becomes its operating budget, and who confirms it, is not recorded (journey map, gap on the operating budget cycle, stage 1).

## Rules it depends on

No new rule is written for this capability.

- [Hiring within corporate procedures](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md) (Management Team, draft): the reason a budget confirmation exists in this journey. Its content is undefined.
- [Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md) (Management Team, draft): the vacancy is for a published role with a published base pay rate.
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft), as the Business Support domain map and the operating model extend it to this team: the decision to open the vacancy, and any change to the budget.
- [Financial advice is advisory](../policies/financial-advice-is-advisory.md) (draft) concerns advice to Product Teams. Whether the Business Support Team takes budget advice from its own Financial Advisory domain for its own budget is not recorded.

## Used by

- `bss:journey/member-hiring`, "Hiring a Business Support Team member", stage 3, Definition of the vacancy and budget confirmation.
- `bss:journey/operating-budget-cycle`, "Setting and managing the team's operating budget" (stages 1 and 3), which is this capability's own journey; and `bss:journey/demand-and-capacity-planning`, `bss:journey/budget-planning-advice` and `bss:journey/external-training-programme-adoption`. None is taken through phase 5 yet.

## Specification

[`../specifications/operating-budget-management.feature`](../specifications/operating-budget-management.feature)

## Contract

[`../contracts/operating-budget-management.md`](../contracts/operating-budget-management.md) (draft)

## Personal data

None in this journey. The cost set against the budget is the cost of a planned vacancy for a published role, never of a person: at stage 3 nobody has been selected. A member's pay is held in Human Resources (Management Team) and is not an input here.

## Open questions

1. **What "confirmed" means** for the team budget for a vacancy or a hire, and whether the confirmation is a condition of opening the vacancy or of the hand-over (Hiring under corporate procedures, entry open question 3). The confirmation rests on the graph and a candidate journey stage only.
2. **One confirmation or two.** The graph names a confirmation "of the budget for the vacancy" (Vacancy definition, stage 3) and "of the team budget for the hire" (Hiring under corporate procedures, stage 7). Whether they are the same fact, and whether it is recorded here or there, is not recorded; the tool design of Hiring under corporate procedures already has an operation that records it.
3. **A vacancy that does not fit the budget.** No rule says whether the vacancy stops, waits or goes to a change of budget.
4. **How a planned vacancy is costed** (published base pay only, or with benefits, employer payroll taxes and equipment) and where the figures come from. Needs agreement from `mgmt-human-resources` and `mgmt-finance-investor-relations`. The answer depends on US federal law and on the state the hire works in (not known), and differs in Canada; no source is in the RAG.
5. **How the team's funding becomes its operating budget**, who confirms it, and what the budget period is.
6. **Whether a budget change in this journey needs its own consensus decision.** Stage 3 lists no Consensus decision-making.
7. **Corporate personnel and budget procedures are not defined.**
8. **No Business Support capability names the team's own spending decisions** (journey map, gap on the operating budget cycle, stage 3).
9. **Role question, parked:** who holds the Business Support budget steward role is a role question for the Management domain map's open questions.
