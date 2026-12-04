---
id: bss:catalog/contract/operating-budget-management
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/operating-budget-management
graph_nodes: [bss:capability/operating-budget-management]
sources:
  - bss:catalog/capability/operating-budget-management
  - bss:catalog/specification/operating-budget-management
  - bss:catalog/contract/hiring-under-corporate-procedures
  - pt:catalog/contract/operating-budget-planning
  - pt:catalog/invariant/consensus-not-voting
  - mgmt:catalog/policy/hiring-within-corporate-procedures
  - mgmt:catalog/policy/published-roles-and-base-pay
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
---

# Operating budget management: capability contract

Promises the Business Support Team that the cost of a planned vacancy is set against its own operating budget, and that a budget confirmation reaches Membership & hiring only from the Business Support budget steward and only about the vacancy. Written for `bss:journey/member-hiring`, stage 3 ("Definition of the vacancy and budget confirmation"); the capability's other journeys, including setting the budget itself, were not examined. It sits in **Team budget & profit-share allocation** (Business Support Team, Team Management). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The decision to open a vacancy | That the team has agreed to open a vacancy for the staffing need | Consensus decisions & escalation | no | always |
| The cost of the planned vacancy | A cost for a planned vacancy for a published role, not for a person. Open: how it is made up | Membership & hiring (Vacancy definition); Business Support membership coordinator. The published role and base pay rate come from Talent acquisition, Management Team | no | always |
| The team's operating budget | The budget the cost is set against | Team budget & profit-share allocation; Business Support budget steward | no | always |
| The team's consensus decision on a budget change | A decision of the team | Consensus decisions & escalation | no | when the vacancy would change the budget |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The result of setting the cost against the budget | Whether the planned vacancy fits the team's operating budget (fits / does not fit) | Membership & hiring; the team | no |
| The budget confirmation | That the team budget for the vacancy is confirmed (Business Support glossary, "Budget confirmation (for a hire)"). Open: what "confirmed" means | Membership & hiring (Vacancy definition; Hiring under corporate procedures) | no |
| A proposed change to the operating budget | A change put to the team for its consensus decision | Consensus decisions & escalation | no |
| The agreed operating budget, as changed | The team's consensus decision, recorded | Team budget & profit-share allocation | no |

## Preconditions

1. The team has agreed by consensus to open a vacancy (specification, Background; made true by `bss:capability/consensus-decision-making`, stage 2).
2. The cost of the planned vacancy has been supplied ("The cost of a planned vacancy is set against the team's operating budget"; the vacancy and its published role come from `bss:capability/vacancy-definition`).
3. The team has an operating budget to set the cost against (specification, Background; made true by this capability in `bss:journey/operating-budget-cycle`). Open: whether it must be the agreed budget for the current period.

## Guarantees

1. The team knows whether the planned vacancy fits its operating budget ("The cost of a planned vacancy is set against the team's operating budget").
2. A budget confirmation is given to Membership & hiring only by the Business Support budget steward, for a planned vacancy that fits the budget ("The budget steward confirms the team budget for the vacancy").
3. A budget confirmation names the vacancy and its published role, never a candidate or a person's pay ("The budget confirmation concerns a planned vacancy, never a person").
4. The operating budget changes only by the team's consensus; a proposed change alters nothing ("A change to the operating budget is the team's decision").
5. It promises nothing about fit with the corporate personnel and budget procedures: they are not defined (entry, Exceptions; no scenario).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has not agreed by consensus to open a vacancy | `bss.not-ready.own-vacancy-not-agreed` | No result and no confirmation is given; the budget is unchanged | Take the staffing need to the team's consensus decision |
| The cost of the planned vacancy has not been supplied | `bss.not-ready.own-vacancy-cost-not-supplied` | No result and no confirmation is given | Supply the cost (Membership & hiring), then ask again |
| The team has no operating budget to set the cost against | `bss.not-ready.own-operating-budget-missing` | No result is given | Set the budget first (`bss:journey/operating-budget-cycle`) |
| The planned vacancy does not fit the team's operating budget | `bss.undecided.own-vacancy-not-fitting-budget` | The result "does not fit" stands and no confirmation is given; no rule says whether the vacancy stops, waits or goes to a change of budget | Stops and raises the open question (entry, open question 3) |
| A confirmation is asked for and it cannot be told what it must establish | `bss.undecided.budget-confirmation-meaning` | Open: what "confirmed" means is not decided | Stops and raises the open question (entry, open question 1) |
| The caller asks whether the hire fits the corporate personnel and budget procedures | `bss.undecided.corporate-budget-procedures-not-defined` | Only the result against the team's own budget is given (guarantee 5) | Raises the open question |
| The vacancy would change the budget and the team does not reach consensus on the change | `bss.declined.own-consensus-not-reached` | The budget stays as it was (guarantee 4) | See the Consensus decision-making contract |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting` (as extended to this team): precondition 1 and guarantee 4.
- `mgmt:catalog/policy/hiring-within-corporate-procedures`: the reason the confirmation exists in this journey; its content is undefined, so it shows only as guarantee 5 and the `undecided` code.
- `mgmt:catalog/policy/published-roles-and-base-pay`: precondition 2 and guarantee 3 (the cost is that of a published role, not of a person).

## Related capabilities

Edges to capabilities of `bss:journey/member-hiring`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Operating budget management | requires | Consensus decision-making (`bss:capability/consensus-decision-making`) | Precondition 1 holds only because the team reached consensus on opening the vacancy (stage 2). Holds in this journey; in the capability's own journey the budget is drafted before the consensus on it |
| Operating budget management | parallel_with | Vacancy definition (`bss:capability/vacancy-definition`) | Same stage, each feeding the other: the vacancy supplies the published role the cost rests on (precondition 2), and the graph gives the budget steward's "Confirmation of the budget for the vacancy" as a contribution to Vacancy definition. Written by another run |
| Hiring under corporate procedures (`bss:capability/hiring-under-corporate-procedures`) | requires | Operating budget management | Its precondition 3 (the budget steward has confirmed the team budget for the hire) holds only through the confirmation given here; its contract leaves this edge to this journey |
| Role and pay frameworks (`mgmt:capability/role-and-pay-frameworks`) | precedes | Operating budget management | The published role and base pay rate the cost rests on (precondition 2). Mere order: how a vacancy is costed is open |

## Links

- Capability entry: [`../capabilities/operating-budget-management.md`](../capabilities/operating-budget-management.md)
- Specification: [`../specifications/operating-budget-management.feature`](../specifications/operating-budget-management.feature)
- Rules: [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md), [`hiring-within-corporate-procedures`](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md), [`published-roles-and-base-pay`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md)
- Decisions: Business Support domain map, Decisions from review, "How does Business Support run itself?"; Scope decisions, "Funding".
- Cross-domain contracts it relies on: none. Everything in this journey stays inside Team Management. The context-map row "Team budget & profit-share allocation | Expense and company-card spend reported against the team's budget | Into Business Support" belongs to tracking spending, outside this journey, and is the Management Team's to realize. The Product Team counterpart is [`operating-budget-planning`](../../../product-team/knowledge-catalog/contracts/operating-budget-planning.md); the other side of the confirmation is [`hiring-under-corporate-procedures`](hiring-under-corporate-procedures.md).

## Open questions

1. What "confirmed" means, and whether the confirmation is a condition of opening the vacancy or of the hand-over. Guarantee 2 assumes only that a confirmation is not given for a vacancy that does not fit.
2. Whether the confirmation for the vacancy (stage 3) and the confirmation for the hire (stage 7) are one fact, and where it is recorded: Hiring under corporate procedures already records a budget confirmation.
3. What follows when the planned vacancy does not fit the budget.
4. How a planned vacancy is costed, and where the figures come from.
5. Whether the budget must be the agreed one for the current period; how the team's funding becomes its operating budget; the budget period.
6. Whether a budget change in this journey needs its own consensus decision at stage 3, which lists none.
7. Corporate personnel and budget procedures are not defined (guarantee 5).
8. Guarantee 5 has no scenario in the specification.
