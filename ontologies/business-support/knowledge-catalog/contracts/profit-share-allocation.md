---
id: bss:catalog/contract/profit-share-allocation
status: accepted
steward: bss:role/bss-budget-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/profit-share-allocation
graph_nodes: [bss:capability/profit-share-allocation]
sources:
  - bss:catalog/capability/profit-share-allocation
  - bss:catalog/specification/profit-share-allocation
  - bss:catalog/contract/consensus-decision-making
  - bss:catalog/contract/team-decision-log
  - bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-share-allocation-bss-profit-participation
  - mgmt:catalog/contract/bonus-payout
  - mgmt:catalog/policy/profit-sharing-follows-team-membership
  - mgmt:catalog/policy/published-roles-and-base-pay
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 11)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 11)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 13)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 2)
---

# Profit-share allocation: capability contract

Promises the Business Support Team that its calculated share of total company profits is allocated among its members only by the team's own consensus, that a proposal allocates nothing, and that the allocation changes no base pay. Written for `mgmt:journey/profit-share-bonus-payout`, stage 2 ("Allocation of bonuses by the team"), with the capability's own journey `bss:journey/profit-share-allocation` read beside it. It sits in **Team budget & profit-share allocation** (Business Support Team, Team Management). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's calculated profit participation | The Business Support Team's share of total company profits for a period, as calculated under the Management Team's rules | Product economics & profit participation (`bss:capability/profit-participation-calculation`), on the internal row Product economics & profit participation to Team budget & profit-share allocation, issued once confirmed against the books (fifth open register, bss5-052); the profit is company-wide distributable profit for the financial year, the same base as the Management and Technical Teams' shares, paid once a year after the year-end close and the outside audit (P-12, fourth open register; fifth open register, bss5-052). A portion held back stays in the team's profit share and is carried into the team's next allocation, which the team splits by consensus as usual; it is not recalculated and does not change the next period's participation; *Proposed:* the time limit after which it lapses back to the company is not set (P-28, option A, fifth open register) | no | always |
| The team's members for the period | Who is a member of the team and so shares in the allocation | Membership & hiring (same domain). For a person who joined or left during the period, P-08 applies (fourth open register, The Board): what the team allocates to a person who joined or left during the period is paid by Bonus payout pro rata by calendar days of employment and membership in the period, and the unpaid rest stays in the team's share (fifth open register, bss5-052) | yes; held in Membership & hiring | always |
| The allocation proposal | A proposed division of the share among the members | Business Support budget steward | yes; held in Team budget & profit-share allocation | always |
| The team's consensus decision on the allocation | That the team has reached consensus on the allocation, or has not | Consensus decisions & escalation (`bss:capability/consensus-decision-making`); convened by the Business Support consensus steward | no | always, before an allocation stands |
| The effect of a profit-rule change | The effect on the team's profit participation of a change to the profit rules, explained before the change's effective date on a modelled figure that states the date | Product economics & profit participation (Financial Advisory; steward survey, Financial Advisory 11). *Proposed:* Open: no context-map row carries it to this subdomain (open question 2) | no | when a profit-rule change is to apply |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The allocation proposal, put to the team | A proposed division of the share, for the team's consensus decision | Consensus decisions & escalation; the team's members | yes |
| The agreed allocation | Which member is allocated which part of the team's share for the period | Team budget & profit-share allocation, the team's own records; the team's members | yes; held in Team budget & profit-share allocation |
| The agreed allocation, for payout | The same, with the allocating team named and the team's recorded decision (Team decision log) | Bonus payout, Payroll & benefits (Management Team), by the one route every team's allocation takes (Management steward survey, Human Resources 13), on the context-map row "Bonus allocations, to Payroll & benefits" | yes |

## Preconditions

1. The team's profit participation for the period has been calculated (specification, Background; made true by `bss:capability/profit-participation-calculation`; journey stage 1).
2. A proposal for allocating the share among the team's members has been prepared (specification, Background; graph, description of the Business Support budget steward).
3. For an allocation to stand: the team has reached consensus on it ("The team allocates its profit share among its members by consensus"; made true by `bss:capability/consensus-decision-making`, guarantee 1).

## Guarantees

1. An allocation the team reached by consensus is the team's allocation of its profit share for the period, and it is kept in the team's own records ("The team allocates its profit share among its members by consensus").
2. A proposal allocates nothing: until the team reaches consensus no member is allocated any part of the share and nothing is passed on for payout ("A proposal allocates nothing until the team agrees it").
3. A majority never decides the allocation, and no vote or tie-breaker settles it ("A majority does not decide the allocation").
4. The allocation is the team's own: the Business Support budget steward does not decide it for the team, and it stands without the approval of another team ("The allocation is the team's own and nobody outside the team approves it"; domain map, Team budget & profit-share allocation; graph, role description). Whether it is later tested against corporate bonus rules, which are not defined, is open (open question 7).
5. An allocation changes no base pay: each member's base pay stays the published rate for the role ("An allocation leaves base pay unchanged").
6. *Proposed.* Nobody, and no AI, agrees for a member or decides the division (graph, mode human-only and its reason; a candidate; no scenario).
7. It promises nothing about the payout: paying, withholding and the charge to the team's books sit in the Management Team (journey stages 3 to 5).
8. The profit share stays outside the team's operating budget, in its own allocation: the allocation neither draws on nor adds to the operating budget ("The profit share stays outside the operating budget"; steward survey, Team Management 11).
9. The agreed allocation reaches Bonus payout in Payroll & benefits by the one route every team's allocation takes, with the team's recorded decision; the allocation stays in the team's own records, and nothing is passed on, or paid, while consensus fails ("The agreed allocation goes to Bonus payout with the team's recorded decision"; Management steward survey, Human Resources 13).
10. When the team cannot reach consensus on the allocation, the matter goes to facilitation by a Coaching & Advice member who steps outside the debate, and then the Business Support consensus steward sends it to the Management Team for a decision. That decision binds the team, because an allocation is not a hiring decision, and it is recorded as the Management Team's decision, not as the team's consensus. The team sends nothing to the board of directors ("A failed consensus on the allocation goes to facilitation, then to the Management Team for a decision"; The Board, E-0 to E-3, 10 December 2026, which change the outcome of the common route of Technical steward survey, Team Management 2, and Coaching & Advice 1). Whether a bound allocation is passed to Bonus payout with the Management Team's recorded decision in place of the team's is open (open question 6).
11. The team is told the effect of a profit-rule change before its effective date, on a modelled figure that states the date; this capability changes no rule ("A profit-rule change is explained before it applies"; steward survey, Financial Advisory 11).

## Error behaviour

All codes are new with this contract, except where marked (exists). The `undecided` ones stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A proposal is to be prepared and the team's profit participation for the period has not been calculated | `bss.not-ready.own-profit-participation-not-calculated` | No proposal is put to the team | Wait for the calculation (`bss:capability/profit-participation-calculation`) |
| An allocation is to be recorded or passed on and the team has not reached consensus on it | `bss.not-ready.own-profit-share-allocation-not-agreed` | Nothing is allocated and nothing is passed on (guarantee 2) | Bring the proposal to the team's consensus decision |
| The team does not reach consensus on the allocation | `bss.declined.own-consensus-not-reached` (exists) | There is no allocation and nothing is passed on for payout (guarantees 2, 3 and 9) | Ask for facilitation; then the consensus steward sends the matter to the Management Team for a binding decision (guarantee 10) |
| A vote or tie-breaker is proposed to settle the allocation | `bss.declined.own-vote-or-tie-breaker` (exists) | The allocation is not decided | Return to seeking consensus |
| *Proposed.* An AI agent is asked to prepare the division, to agree for a member or to decide it | `bss.not-permitted.own-profit-share-allocation-by-ai-agent` | Nothing is proposed or allocated by it (guarantee 6) | A member or the Business Support budget steward does it in person |
| *Proposed.* An agreed allocation is asked for and none is recorded for the period | `bss.not-found.own-profit-share-allocation-not-found` | Nothing is returned as an allocation | Check whether the team has decided |
| *Proposed.* A member's personal stake in the allocation is raised | `bss.undecided.own-personal-stake-in-decision` (exists) | Open: no source says how this changes the decision | Stops and raises the open question (open question 5) |
| *Proposed.* Part of the share is to be used for something other than payments to members | `bss.undecided.own-profit-share-uses` | Open: only an allocation among members is described | Stops and raises the open question (open question 3) |
| *Proposed.* The allocation adds up to more, or less, than the team's calculated share | `bss.undecided.own-profit-share-allocation-not-equal-to-share` | Open | Stops and raises the open question (open question 8) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting` (as extended to this team): precondition 3, guarantees 1 to 3.
- `mgmt:catalog/policy/profit-sharing-follows-team-membership`: point 4 (the share that is allocated; precondition 1) and point 1 (guarantee 5).
- `mgmt:catalog/policy/published-roles-and-base-pay`: guarantee 5.
- `mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support`: precondition 1 (the calculation is made under the Management Team's rules; this capability sets and changes none).
- Guarantees 9 to 11 rest on the steward survey of 7 December 2026: Management, Human Resources 13; Technical, Team Management 2; Business Support, Coaching & Advice 1 and Financial Advisory 11. `bss.undecided.own-profit-share-allocation-handover-to-payroll` is no longer used here.

## Related capabilities

Edges to capabilities of `mgmt:journey/profit-share-bonus-payout`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Profit-share allocation | requires | Profit participation calculation (`bss:capability/profit-participation-calculation`) | Precondition 1: the share allocated is the one that capability calculated (stage 1; graph `relates_to` Product economics & profit participation, "calculation of the team's profit participation") |
| Profit-share allocation | precedes | Bonus payout (`mgmt:capability/bonus-payout`) | Stage 2 before stage 3; graph `relates_to` Payroll & benefits, "payout of what the team allocates". Bonus payout takes every team's allocation by one route (Management steward survey, Human Resources 13); whether the edge becomes `requires` on the payout's side is for the Bonus payout contract, and the context-map row "Bonus allocations, to Payroll & benefits" carries this team's allocation |

Not reported: edges to the other teams' Profit-share allocation capabilities in the same stage (each team allocates its own share and no source relates them), and to Bonus structure design (`pt:capability/bonus-structure-design`), which is the Product Team's own. Consensus decision-making and Team decision log (`bss:journey/profit-share-allocation`, stages 3 and 4) are not capabilities of this journey; precondition 3 depends on the first.

## Links

- Capability entry: [`../capabilities/profit-share-allocation.md`](../capabilities/profit-share-allocation.md)
- Specification: [`../specifications/profit-share-allocation.feature`](../specifications/profit-share-allocation.feature)
- Rules: [`profit-sharing-follows-team-membership`](../../../management/knowledge-catalog/policies/profit-sharing-follows-team-membership.md), [`published-roles-and-base-pay`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md), [`profit-participation-rules-set-by-management-applied-by-business-support`](../../../management/knowledge-catalog/policies/profit-participation-rules-set-by-management-applied-by-business-support.md), [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md)
- Decisions: Management domain map, Decisions from review, "How can team members earn more than base pay?", "How do the Management, Business Support and Technical Teams run themselves?"; Business Support domain map, Scope decisions, "Funding".
- Cross-domain contracts it relies on: [`product-economics-profit-participation-to-team-budget-profit-share-allocation-bss-profit-participation`](product-economics-profit-participation-to-team-budget-profit-share-allocation-bss-profit-participation.md), for the calculated participation (bss5-052). The agreed allocation goes to Payroll & benefits on the row "Bonus allocations, to Payroll & benefits"; no cross-domain contract is written for it yet.
- Related: [Bonus payout contract](../../../management/knowledge-catalog/contracts/bonus-payout.md) (Management Team).

## Open questions

1. Settled in part: the agreed allocation, with the team's recorded decision, reaches Bonus payout by the one route every team's allocation takes (guarantee 9; Management steward survey, Human Resources 13). Still open: no cross-domain contract carries it yet.
2. Settled in part: the calculated participation reaches this subdomain on a new internal row from Product economics & profit participation, as a fourth `emits` entry of `bss:event/profit-participation-calculation/profit-participation-issued` under its own contract (fifth open register, bss5-052). The contract is [`product-economics-profit-participation-to-team-budget-profit-share-allocation-bss-profit-participation`](product-economics-profit-participation-to-team-budget-profit-share-allocation-bss-profit-participation.md), consumed by `propose-allocation`. Still open: whether the explained effect of a profit-rule change (guarantee 11) travels on the same row.
3. Whether the share may be used for anything other than payments to members (entry, open question 1).
4. Settled; no longer open: P-08 applies (fourth open register, The Board): what the team allocates to a person who joined or left during the period is paid by Bonus payout pro rata by calendar days of employment and membership in the period, and the unpaid rest stays in the team's share (fifth open register, bss5-052). No scenario: the pro rata payment is Bonus payout's.
5. A member's personal stake in an allocation that includes the member's own part.
6. Partly settled: a failed consensus on the allocation goes to facilitation, then to the Management Team, whose decision binds the team (guarantee 10; The Board, E-0 to E-3, 10 December 2026). Still open: the steward survey (Management, Human Resources 13) has the allocation go to Bonus payout with the team's recorded decision; whether a Management Team decision on the allocation travels the same route in its place is not recorded. Settled (The Board, K-06, 10 December 2026): the Management Team decides only when the team and facilitation cannot agree; an allocation the team agrees needs no outside approval.
7. Whether the allocation is tested against corporate bonus rules; they are not defined.
8. Whether the allocation must add up to the calculated share, and what happens to a part left unallocated.
9. What the Team decision log holds of the allocation (the amounts, or only that the team decided), and how long the allocation record is kept.
10. Guarantees 6 and 7 have no scenario. Guarantee 4's "without the approval of another team" rests on the domain map placing the allocation in the team's own subdomain; no "Decisions from review" row states it for this team.
11. Settled in part: the profit is company-wide distributable profit for the financial year, the same base as the Management and Technical Teams' shares, paid once a year after the year-end close and the outside audit (P-12, fourth open register; fifth open register, bss5-052). Still open: the percentage; no percentage is proposed until the first audited yearly accounts (P-12).
