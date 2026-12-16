---
id: bss:catalog/contract/operating-budget-management
status: accepted
steward: bss:role/bss-budget-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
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
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 9)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 10)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 11)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 12)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 9)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 1)
---

# Operating budget management: capability contract

Promises the Business Support Team that the cost of a planned vacancy is set against its own operating budget, so that the team knows whether the planned hire fits before the vacancy is opened, that the vacancy can be opened only on a result of "fits", and that its budget changes only by its own consensus. Written for `bss:journey/member-hiring`, stage 2 ("Check of the hire against the team budget"); the capability's other journeys, including setting the budget itself, were not examined, except where the steward survey (Team Management 9 to 12, People Enablement 9 and Service Management 1, 7 December 2026) settled a point, carried in guarantees 7 to 12. It sits in **Team budget & profit-share allocation** (Business Support Team, Team Management). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The staffing need | A stated need for a new member (stage 1); not a consensus decision | Membership & hiring (Staffing needs identification) | no | always |
| The cost of the planned vacancy | A cost for a planned vacancy for a published role, not for a person. *Proposed:* Open: how it is made up | Membership & hiring; Business Support membership coordinator. The published role and base pay rate come from Talent acquisition, Management Team | no | always |
| The team's operating budget | The budget the cost is set against | Team budget & profit-share allocation; Business Support budget steward | no | always |
| The team's consensus decision on a budget change | A decision of the team | Consensus decisions & escalation | no | when the team changes its budget. Not a way to open a vacancy for a hire that does not fit: changing the budget first so that the hire fits was not chosen (decision of 5 December 2026; guarantee 6) |
| The cost of a staffing need or of outside help | The cost of the option the team weighs when no present member can cover a responsibility or the team is short of capacity | Project management (Team capacity planning); Responsibilities & TMLUs (Responsibility cover planning) (steward survey, Team Management 9) | no | when the team weighs a staffing need against outside help |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The result of setting the cost against the budget | Whether the planned vacancy fits the team's operating budget (fits / does not fit). The team's own check, not an approval; its result binds (guarantee 6) | The team, for its consensus decision on opening the vacancy (stage 3), which can be taken only on a result of "fits"; Membership & hiring, where the vacancy is opened only on that result | no |
| A proposed change to the operating budget | A change put to the team for its consensus decision | Consensus decisions & escalation | no |
| The agreed operating budget, as changed | The team's consensus decision, recorded | Team budget & profit-share allocation | no |
| The agreed operating budget, for the books | The agreed budget as a fact the team owns, not for approval; profit share not included (steward survey, Team Management 11) | Accounting & financial reporting, Finance & Investor Relations (Management Team), on the context-map row "The agreed operating budget, as a fact the team owns, to Accounting & financial reporting" | no |
| The result of the budget check for a staffing need or outside help | Whether the option fits the team's operating budget; a result, not an approval (steward survey, Team Management 9) | The team, for its consensus decision between a staffing need and outside help | no |

The result is the only output of the check. There is no budget confirmation: no role, no other team and not the Management Team confirms or approves the budget for a hire; the team weighs the result in its consensus decision to open the vacancy (decision of 5 December 2026, Management domain map, Decisions from review). The result binds all the same: a result of "does not fit" stops the vacancy, and the consensus to open it can only be taken on a result of "fits" (later decision of 5 December 2026, same table). What is passed on is the result of the team's own check, never a confirmation.

## Preconditions

1. A staffing need has been stated ("The cost of a planned vacancy is set against the team's operating budget"; made true by `bss:capability/staffing-needs-identification`, stage 1). No consensus decision on the need or on opening a vacancy is required: the only consensus before selection is the consensus to open the vacancy, at stage 3, after this check (decision of 5 December 2026, Management domain map, Decisions from review). This number first held "the team has agreed by consensus to open a vacancy".
2. The cost of the planned vacancy has been supplied ("The cost of a planned vacancy is set against the team's operating budget"; supplied from Membership & hiring).
3. The team has an operating budget to set the cost against (specification, Background; made true by this capability in `bss:journey/operating-budget-cycle`). Open: whether it must be the agreed budget for the current period.

## Guarantees

1. The team knows whether the planned vacancy fits its operating budget, and has that result before the vacancy is opened ("The cost of a planned vacancy is set against the team's operating budget").
2. Removed by the decision of 5 December 2026 (no budget confirmation: this guarantee promised that a budget confirmation was given only by the Business Support budget steward). The number is kept so that references to the guarantees below still hold.
3. The result names the planned vacancy and its published role, never a candidate or a person's pay ("The cost set against the budget is that of a planned vacancy, never of a person").
4. The operating budget changes only by the team's consensus; a proposed change alters nothing ("A change to the operating budget is the team's decision").
5. It promises nothing about fit with the corporate personnel and budget procedures beyond the result against the team's own agreed operating budget: the procedures say only what is decided (third open register, P-19; entry, Exceptions; no scenario).
6. The result binds. On a result of "does not fit" the vacancy cannot be opened until the hire fits the existing budget, and the team's consensus to open it can only be taken on a result of "fits". The check stays the team's own and nobody approves or confirms it. Opening the vacancy anyway by consensus, and changing the budget by consensus first so that the hire fits, do not open it ("A planned vacancy that does not fit the budget stops the vacancy"; "A vacancy that does not fit is not opened by the team agreeing to open it anyway"; "A vacancy that does not fit is not opened by changing the budget first"; decision of 5 December 2026, Management domain map, Decisions from review). It promises nothing about what the team does next (Open questions, 3).
7. When no present member can cover a responsibility or the team is short of capacity, the team's own budget check comes before its consensus decision between a staffing need and outside help, in both cases; the check gives a result and approves nothing ("A budget check comes before a staffing need or outside help"; steward survey, Team Management 9).
8. When spending diverges from the budget, the operating budget itself changes only by the team's consensus here; adjusting the work plan is Project management's, under the team's usual planning agreement, and changes no budget ("Spending that diverges changes the budget only by consensus"; steward survey, Team Management 10).
9. The agreed operating budget is passed to the Management Team's books as a fact the team owns, and the books do not approve it; profit share stays outside the operating budget, in its own allocation (steward survey, Team Management 11; no scenario).
10. The team's own orders, expense claims and card spend are confirmed by the team against this budget, as a Product Team's are; Payables, Management Team, pays (steward survey, Team Management 12; no scenario; no Business Support capability for the confirmation exists yet, Open questions, 11).
11. A role that owns a Business Support service buys within the agreed operating budget and the Management Team's limits without a consensus decision for each purchase: the people-practice trainer buys an outside training programme it judges fit from the agreed budget, and Payables pays ("A purchase within the agreed budget needs no consensus of its own"; steward survey, People Enablement 9).
12. When the team lacks coaching or legal capacity, it buys outside help itself, from its own operating budget and within its limits, after its own budget check (guarantee 7) and through a purchase stage (sourcing advice, contract, signature routing) before the engagement ("Outside help in a shortfall is bought from the team's own budget"; steward survey, Service Management 1).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No staffing need has been stated | `bss.not-ready.staffing-need-not-identified` | No result is given; the budget is unchanged | Return to stage 1 and state the need (Staffing needs identification) |
| The cost of the planned vacancy has not been supplied | `bss.not-ready.own-vacancy-cost-not-supplied` | No result is given; the budget is unchanged | Supply the cost (Membership & hiring), then ask again |
| The team has no operating budget to set the cost against | `bss.not-ready.own-operating-budget-missing` | No result is given | Set the budget first (`bss:journey/operating-budget-cycle`) |
| The result of the check is "does not fit" and the vacancy is to be agreed, defined or opened | `bss.declined.own-hire-does-not-fit-budget` (replaces the earlier `undecided` code for a vacancy that does not fit: the case is decided) | The result "does not fit" stands; the vacancy is not opened and no consensus to open it stands (guarantee 6) | Do not open the vacancy. It can be opened only when the team's own check gives "fits" against the existing budget; what the team does to get there is not recorded (Open questions, 3) |
| The caller asks whether the hire fits the corporate personnel and budget procedures | None: not an error. The procedures say only what is decided (third open register, P-19): the team checks the hire against its own agreed operating budget at full cost, with no corporate approval. It replaces `bss.undecided.corporate-budget-procedures-not-defined`, which retires | Only the result against the team's own budget is given (guarantee 5); if the hire does not fit, the vacancy is not opened | The team's own check decides whether the vacancy is opened |
| The team does not reach consensus on a change to the budget | `bss.declined.own-consensus-not-reached` | The budget stays as it was (guarantees 4 and 8) | See the Consensus decision-making contract |
| *Proposed.* A staffing need or outside help is to be decided on and the team's own budget check has not been made | Open: no code is defined yet (listed for the error vocabulary) | No decision between the two is taken (guarantee 7) | Make the budget check first |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting` (as extended to this team): guarantee 4.
- Guarantee 6 rests on the decision of 5 December 2026 (Management domain map, Decisions from review, "When a team's own check says a planned hire does not fit its operating budget, what can the team do?"). No policy or invariant in a catalog states it yet.
- `mgmt:catalog/policy/hiring-within-corporate-procedures`: the reason the check exists in this journey; its content is only what is decided (P-19), so it shows as guarantee 5.
- `mgmt:catalog/policy/published-roles-and-base-pay`: precondition 2 and guarantee 3 (the cost is that of a published role, not of a person).

## Related capabilities

Edges to capabilities of `bss:journey/member-hiring`, and three edges that rest on the steward survey (Team Management 9 and Service Management 1), at the end of the table.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Staffing needs identification (`bss:capability/staffing-needs-identification`) | precedes | Operating budget management | Stage 1 before stage 2; precondition 1: the check starts from a stated need (decision of 5 December 2026) |
| Operating budget management | precedes | Consensus decision-making (`bss:capability/consensus-decision-making`) | Stage 2 before stage 3: the team decides by consensus whether to open the vacancy knowing the result of the check, and can take that decision only on a result of "fits" (decisions of 5 December 2026; guarantee 6). `precedes`, not `requires`: Consensus decision-making is used in other journeys, where it does not depend on a budget check |
| Vacancy definition (`bss:capability/vacancy-definition`) | requires | Operating budget management | Guarantee 6: the vacancy cannot be opened until the team's own check gives "fits" against the existing budget (that contract's precondition 5; decision of 5 December 2026). It depends on the result of the check, not on a confirmation |
| Role and pay frameworks (`mgmt:capability/role-and-pay-frameworks`) | precedes | Operating budget management | The published role and base pay rate the cost rests on (precondition 2). Mere order: how a vacancy is costed is open. The Product Team's contract has the opposite order (Operating budget planning (common), entry, Differences, 9); not decided |
| Operating budget management | precedes | Sourcing options advice (`bss:capability/sourcing-options-advice`) | Guarantee 12: outside help in a shortfall is bought from the team's own budget, within its limits and after its own budget check, through a purchase stage that starts with sourcing advice (steward survey, Service Management 1; graph edge resting on it). Mere order |
| Team capacity planning (`bss:capability/team-capacity-planning`) | precedes | Operating budget management | Guarantee 7: when the team is short of capacity, its own budget check comes before its consensus between a staffing need and outside help (steward survey, Team Management 9; graph edge resting on it). Mere order |
| Responsibility cover planning (`bss:capability/responsibility-cover-planning`) | precedes | Operating budget management | Guarantee 7: when no present member can cover a responsibility, the same budget check comes before the same consensus (steward survey, Team Management 9; graph edge resting on it). Mere order |

Removed by the decisions of 5 December 2026: the row in which this capability `requires` Consensus decision-making (the check no longer starts from a consensus decision); the row in which it is `parallel_with` Vacancy definition (the check is at stage 2, the vacancy at stage 3, and no confirmation is contributed to it); and the row in which Hiring under corporate procedures `requires` this capability (the hand-over has no budget condition; it depends on the vacancy having been opened, not on this capability directly).

## Links

- Capability entry: [`../capabilities/operating-budget-management.md`](../capabilities/operating-budget-management.md)
- Specification: [`../specifications/operating-budget-management.feature`](../specifications/operating-budget-management.feature)
- Rules: [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md), [`hiring-within-corporate-procedures`](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md), [`published-roles-and-base-pay`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md)
- Decisions: Business Support domain map, Decisions from review, "How does Business Support run itself?"; Scope decisions, "Funding"; Management domain map, Decisions from review, 5 December 2026 (the need is not a consensus decision of its own before the budget check; there is no budget confirmation; the vacancy cannot be opened until the hire fits the existing budget).
- Common version: [`common-operating-budget-planning`](../../../management/knowledge-catalog/contracts/common-operating-budget-planning.md) (Management catalog), the slot this capability fills.
- Cross-domain contracts it relies on: none. Everything in this journey stays inside Team Management. The context-map row "Team budget & profit-share allocation | Supplier, expense and company-card spend reported against the team's budget | Into Business Support" belongs to tracking spending, outside this journey, and is the Management Team's to realize. The Product Team counterpart is [`operating-budget-planning`](../../../product-team/knowledge-catalog/contracts/operating-budget-planning.md).

## Open questions

1. Settled; no longer open: there is no budget confirmation; the check gives a result only, and no confirmation is a condition of opening the vacancy or of the hand-over (Outputs; decision of 5 December 2026). The number is kept so that references to the questions below still hold.
2. Settled; no longer open: no budget confirmation is recorded anywhere, for the vacancy or for the hire (same decision). The number is kept so that references to the questions below still hold.
3. Settled; no longer open: a planned vacancy that does not fit the budget stops the vacancy (guarantee 6; decision of 5 December 2026). Still open: what the team does after a result of "does not fit" (whether the need is dropped, kept or restated, and whether and when the check may be made again); what "the existing budget" covers; and how the binding result is held to (where it is recorded, for how long a result of "fits" stands, where it is noticed that a vacancy was opened without one). Nobody approves or confirms the check (Operating budget planning (common) contract, open questions 9 to 11).
4. How a planned vacancy is costed, and where the figures come from. The cost is supplied at stage 2, before the vacancy is defined at stage 3; which published role it rests on at that point is not recorded.
5. Whether the budget must be the agreed one for the current period; how the team's funding becomes its operating budget; the budget period. Partly settled: the budget is agreed by consensus and goes to the books as a fact the team owns (guarantee 9); it reaches the books on its own context-map row, to Accounting & financial reporting.
6. Whether a budget change in this journey needs its own consensus decision. Since guarantee 6 the hire must fit the existing budget; whether anything of this question remains is for the steward.
7. Corporate personnel and budget procedures are not defined (guarantee 5).
8. Guarantee 5 has no scenario in the specification.
9. Guarantee 6 rests on a recorded decision only; whether it is to be written as a policy or an invariant in a catalog is not decided.
10. Whether the Business Support Team takes budget advice from its own Financial Advisory domain for its own budget, as a Product Team may, is not recorded (entry, Rules).
11. Where the team's confirmation of its own orders, claims and card spend sits as a capability (steward survey, Team Management 12): no Business Support capability names it; the graph needs one, or this capability takes it.
12. Guarantees 9 and 10 have no scenario; guarantee 7 has no error code.
13. Guarantees 11 and 12 (steward survey, People Enablement 9 and Service Management 1) are written as promises only: no operation of this capability records a purchase, for the same reason as open question 11. What the Management Team's limits on outside buying are is not defined.
