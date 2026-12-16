---
id: mgmt:catalog/contract/common-operating-budget-planning
status: accepted
steward: mgmt:role/management-budget-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/common-operating-budget-planning
graph_nodes: [mgmt:capability/common-operating-budget-planning]
sources:
  - mgmt:catalog/capability/common-operating-budget-planning
  - mgmt:catalog/specification/common-operating-budget-planning
  - pt:catalog/contract/operating-budget-planning
  - bss:catalog/contract/operating-budget-management
  - pt:catalog/invariant/consensus-not-voting
  - mgmt:catalog/policy/hiring-within-corporate-procedures
  - bss:catalog/policy/financial-advice-is-advisory
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-024)
---

# Operating budget planning (common): capability contract

Promises the team (any of the four) that the cost of a planned hire is set against its own operating budget, so that the team knows whether the hire fits before the vacancy is opened, that the vacancy can be opened only on a result of "fits", and that its budget changes only by its own consensus. Written for `mgmt:journey/common-member-hiring`, stage 2 ("Check of the hire against the team budget"); setting the budget itself in each team's own budget journey was not examined. It is the contract of a **slot**: written once, derived from the Product Team's and the Business Support Team's contracts; each team adds only its bindings (its filler, its subdomain, its roles) and its recorded differences. Roles are named generically and are bound per team. It sits in each team's Team Management domain (in the Product Team, Finance), in the subdomain the filler is `part_of`.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The membership need | A stated need for a new member (stage 1); not a consensus decision | The team's Membership & hiring subdomain (the filler of `mgmt:capability/common-need-identification`) | no | always (scenario "The cost of a planned hire is set against the team's operating budget") |
| The cost of the planned hire | A cost for a planned position, not for a person. *Proposed:* Open: how it is made up | The team's membership role (bound per team) | no | always (same scenario) |
| The team's operating budget | The budget the cost is set against | The team's budget subdomain; the team's budget role (bound per team) | no | always (same scenario) |
| Budget advice | Advice, or alternatives when the hire does not fit; defined by Business Support's contract for `bss:capability/budget-planning-advice` | Pricing, budgeting & expense advisory (Business Support Team) | no | when the team asks for it |
| The team's consensus decision on a budget change | A decision of the team | The team's Consensus decisions & escalation subdomain | no | when the team changes its budget. Not a way to open a vacancy for a hire that does not fit: changing the budget first so that the hire fits was not chosen (decision of 5 December 2026; guarantee 7) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The result of the check | Whether the planned hire fits the team's operating budget (it fits, or it does not, with what would have to change). The team's own check, not an approval; its result binds (guarantee 7) | The team, for its consensus decision on opening the vacancy (stage 3), which can be taken only on a result of "fits"; its Membership & hiring subdomain, where the vacancy is opened only on that result | no |
| The team's decision on an alternative | Which funding, phasing, pricing or cost alternative the team takes, if any. It does not by itself open the vacancy (guarantee 7) | The team | no |
| A revised agreed budget, recorded by the team | The team's consensus decision | The team's budget subdomain | no |

The result is the only output of the check. There is no budget confirmation: no role, no other team and not the Management Team confirms or approves the budget for a hire; the team weighs the result in its consensus decision to open the vacancy (decision of 5 December 2026, Management domain map, Decisions from review; entry, Differences, 2). The result binds all the same: a result of "does not fit" stops the vacancy, and the consensus to open it can only be taken on a result of "fits" (later decision of 5 December 2026, same table; entry, Differences, 4). What is passed on is the result of the team's own check, never a confirmation.

## Preconditions

1. A membership need has been stated (scenario "The cost of a planned hire is set against the team's operating budget"; made true by the team's filler of `mgmt:capability/common-need-identification`). No consensus decision on the need is required: the only consensus before selection is the consensus to open the vacancy, at stage 3, after this check. Settled by the decision of 5 December 2026 (Management domain map, Decisions from review); the two fillers' contracts, written earlier, required a consensus decision here and were brought into line on 5 December 2026 (entry, Differences, 1).
2. The cost of the planned hire has been supplied (same scenario).
3. The team has an operating budget to set the cost against (same scenario; made true by this capability in the team's own budget journey). It is the agreed budget in force at the time of the check (second open register, pt2-024).

## Guarantees

1. The team knows whether the planned hire fits its operating budget, and has that result before the vacancy is opened ("The cost of a planned hire is set against the team's operating budget").
2. The result concerns a planned position; it names no candidate and no person's pay ("The cost set against the budget is that of a planned position, never of a person").
3. A result of "does not fit" is an outcome of the check, not a failure of it: the check has ended and its result stands. The team may ask Business Support for advice, is given alternatives, and decides which, if any, to take ("A planned hire does not fit the budget and Business Support helps find a path"). What the result means for the vacancy is guarantee 7. *Proposed:* The advice part is open for the Business Support Team's own budget (entry, Differences, 4).
4. The result never comes from Business Support as an approval or a refusal of the hire (same scenario; [`financial-advice-is-advisory`](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md)).
5. A budget, or a change to it, is agreed only by the team's consensus and recorded by the team; a draft or a proposed change alters nothing, and nothing is settled by a majority vote or a tie-breaker ("The team agrees its operating budget by consensus"; "The team cannot reach consensus on the budget or on a change to it").
6. It promises nothing about fit with the corporate personnel and budget procedures: they are not defined (entry, Exceptions; no scenario).
7. The result binds. On a result of "does not fit" the vacancy cannot be opened until the hire fits the existing budget, and the team's consensus to open it can only be taken on a result of "fits". The check stays the team's own and nobody approves or confirms it. Opening the vacancy anyway by consensus, and changing the budget by consensus first so that the hire fits, do not open it ("A planned hire that does not fit the budget stops the vacancy"; "A hire that does not fit is not opened by the team agreeing to open it anyway"; "A hire that does not fit is not opened by changing the budget first"; decision of 5 December 2026, Management domain map, Decisions from review). It promises nothing about what the team does next (Open questions, 9 to 11).

## Error behaviour

New codes are proposed in the run's notes for `contracts/errors.md`. The teams' equivalent codes are named there.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No membership need has been stated | `mgmt.not-ready.membership-need-not-agreed` (the code is kept; its meaning is now "not stated", see `errors.md`) | No result is given; the budget is unchanged | Return to stage 1 and state the need |
| The cost of the planned hire has not been supplied | `mgmt.not-ready.hire-cost-not-supplied` | No result is given; the budget is unchanged | Supply the cost (the team's membership role) and ask again |
| The team has no operating budget to set the cost against | `mgmt.not-ready.operating-budget-missing` | No result is given | Set the budget first (the team's own budget journey) |
| *Proposed.* The caller asks whether the hire fits the corporate personnel and budget procedures | `mgmt.undecided.corporate-budget-procedures-not-defined` | Only the result against the team's own budget is given (guarantee 6) | Raise the open question |
| The result of the check is "does not fit" and the vacancy is to be agreed, defined or opened | `mgmt.declined.hire-does-not-fit-budget` (replaces the earlier `undecided` code for a hire that does not fit: the case is decided) | The result "does not fit" stands; the vacancy is not opened and no consensus to open it stands (guarantee 7) | Do not open the vacancy. It can be opened only when the team's own check gives "fits" against the existing budget; what the team does to get there is not recorded (Open questions, 9 to 11) |
| *Proposed.* The hire changes the budget and the team does not reach consensus on the change | Open: the code belongs to the contract of `mgmt:capability/common-consensus-decision-making` | The budget stays as it was (guarantee 5) | Ask Business Support to coach and advise; an unresolved issue goes to the Management Team; for the Management Team's own budget, to the CEO or the CTO, whose answer on finance is direction, then to the board of directors (Team Management 2; D-02; E-1) |

Failures of the advice itself are defined by Business Support's contract for Budget planning advice, not here.

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting` (as each team's domain map and the operating model extend it to that team): guarantee 5.
- Guarantee 7 rests on the decision of 5 December 2026 (Management domain map, Decisions from review, "When a team's own check says a planned hire does not fit its operating budget, what can the team do?"). Point 6 of `mgmt:catalog/policy/hiring-within-corporate-procedures` states it (Confirmation 3, 10 December 2026).
- `mgmt:catalog/policy/hiring-within-corporate-procedures`: the reason the check exists in this journey; its content is undefined, so it shows only as guarantee 6 and the `undecided` code.
- `bss:catalog/policy/financial-advice-is-advisory` (Business Support's rule, honoured from the team's side): guarantee 4.

## Related capabilities

Only edges between capabilities of `mgmt:journey/common-member-hiring`, and only where a filler's contract shows them.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `mgmt:capability/common-need-identification` | precedes | `mgmt:capability/common-operating-budget-planning` | Stage 1 before stage 2; precondition 1: the check starts from a stated need (decision of 5 December 2026) |
| `mgmt:capability/common-operating-budget-planning` | precedes | `mgmt:capability/common-consensus-decision-making` | Stage 2 before stage 3: the team decides by consensus whether to open the vacancy knowing the result of the check, and can take that decision only on a result of "fits" (decisions of 5 December 2026; guarantee 7). Kept as `precedes`: the consensus slot is used in other journeys, where it does not depend on a budget check (that slot's contract) |
| `mgmt:capability/common-vacancy-definition` | requires | `mgmt:capability/common-operating-budget-planning` | Guarantee 7: the vacancy cannot be opened until the team's own check gives "fits" against the existing budget (decision of 5 December 2026; that slot's contract, precondition 5). It depends on the result of the check, not on a confirmation |
| `mgmt:capability/common-operating-budget-planning` | precedes | `mgmt:capability/hiring-procedures` | Stage 2 before stage 3; the result is held "before the vacancy is opened" (Product Team contract) |
| `mgmt:capability/common-operating-budget-planning` | precedes | `mgmt:capability/role-and-pay-frameworks` | Stage 2 before stage 3 (Product Team contract). The Business Support contract has the opposite order (entry, Differences, 9) |
| `mgmt:capability/common-operating-budget-planning` | precedes | `bss:capability/role-and-pay-framework-alignment` | Stage 2 before stage 3 (Product Team contract) |
| `mgmt:capability/common-operating-budget-planning` | precedes | `mgmt:capability/conditions-of-employment-publication` | Stage 2 before stage 3 (Product Team contract) |

Removed by the decision of 5 December 2026 (no budget confirmation): the row in which the hand-over `requires` this capability, and the `requires` edge from `mgmt:capability/common-vacancy-definition` that that slot's contract reported. Neither the hand-over nor the vacancy depends on a confirmation from here. The edge from the vacancy slot was restored the same day on another basis (the row above): the later decision makes the vacancy depend on the result of the check. The hand-over row stays removed: the hand-over depends on the vacancy having been opened, not on this capability directly. No typed edge is reported to `bss:capability/budget-planning-advice` (same stage, optional): the advice starts on the team's separate request, and no source says the check cannot end without it (Product Team contract).

## Links

- Capability entry: [`../capabilities/common-operating-budget-planning.md`](../capabilities/common-operating-budget-planning.md)
- Specification: [`../specifications/common-operating-budget-planning.feature`](../specifications/common-operating-budget-planning.feature)
- Rules: [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md); [`hiring-within-corporate-procedures`](../policies/hiring-within-corporate-procedures.md); [`financial-advice-is-advisory`](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md)
- Decisions: Management domain map, Decisions from review, 4 and 5 December 2026 (abstract and concrete journeys; a slot's entry, specification and contract are written once; the need is not a consensus decision of its own before the budget check; there is no budget confirmation; the vacancy cannot be opened until the hire fits the existing budget).
- Fillers' contracts: [Product Team](../../../product-team/knowledge-catalog/contracts/operating-budget-planning.md); [Business Support Team](../../../business-support/knowledge-catalog/contracts/operating-budget-management.md). Technical and Management Teams: none yet.
- Cross-domain contracts it relies on: none written. The advice runs over the Product Team context-map row "Team budget & P&L | pricing, expense, budget and funding advice | Two-way"; whether the same row exists for the other three teams' own budgets was not established.

## Open questions

1. Settled; no longer open (precondition 1). The number is kept so that references to the questions below still hold.
2. Settled; no longer open: the check gives a result only, and there is no budget confirmation (Outputs). The number is kept so that references to the questions below still hold.
3. Settled; no longer open: a hire that does not fit stops the vacancy, whether or not an alternative is taken (guarantee 7; decision of 5 December 2026). The number is kept so that references to the questions below still hold. Still open here: whether the advice part of guarantee 3 holds for the Business Support Team's own budget.
4. Whether the check needs its own consensus decision when the hire changes the agreed budget. Since guarantee 7 the hire must fit the existing budget; whether anything of this question remains is for the steward, as is the last error row (a hire that "changes the budget").
5. How a planned hire is costed, and where the figures come from. Parked.
6. *Settled in part (pt2-024):* the budget checked against is the agreed budget in force at the time of the check. The budget period is not recorded. Parked.
7. No context-map row carries the cost of a planned hire from a team's Membership & hiring to its budget subdomain (Product Team contract, open question 4). Parked.
8. Guarantee 6 has no scenario.
9. What the team does after a result of "does not fit": whether the need is dropped, kept or restated, whether and when the check may be made again, and which of the alternatives Business Support can set out may still lead to a result of "fits" against the existing budget. Not recorded (entry, open question 9). *Narrowed (second open register, pt2-024, Board answer 5):* a revised draft budget never opens the vacancy for the hire that gave "does not fit"; a later check gives "fits" only in a new hiring journey restarted from the need, against the agreed budget in force at the time of that check.
10. *Settled (second open register, pt2-024, 10 December 2026):* "the existing budget" is the agreed budget in force at the time of the check (entry, open question 10). The number is kept so that references to the questions below still hold.
11. *Closed in part (second open register, pt2-024):* guarantee 7 rests on point 6 of the application policy, changeable by decision and not an invariant (Confirmation 3, 10 December 2026; [point 6 of Hiring within corporate procedures](../policies/hiring-within-corporate-procedures.md)). Still open: where the result is recorded, for how long a result of "fits" stands, and where it is noticed that a vacancy was opened without one (entry, open question 11). **Proposal, not a decision:** the budget planning capability records each result with its date and the agreed-budget version; a "fits" result stands until the vacancy is opened or that budget changes; the consensus to open the vacancy cites it. How long a "fits" result stands is for Product Team Finance to say. Nobody approves or confirms the check.
12. *Settled (second open register, pt2-024):* guarantee 7 is written as point 6 of the policy `mgmt:catalog/policy/hiring-within-corporate-procedures`, not as an invariant (Confirmation 3, 10 December 2026, which removed the separate invariant entry).
