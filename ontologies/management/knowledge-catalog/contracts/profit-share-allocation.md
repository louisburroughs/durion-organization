---
id: mgmt:catalog/contract/profit-share-allocation
status: accepted
steward: mgmt:role/management-budget-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/profit-share-allocation
graph_nodes: [mgmt:capability/profit-share-allocation]
sources:
  - mgmt:catalog/capability/profit-share-allocation
  - mgmt:catalog/specification/profit-share-allocation
  - mgmt:catalog/policy/profit-sharing-follows-team-membership
  - mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
  - mgmt:catalog/policy/published-roles-and-base-pay
  - mgmt:catalog/contract/common-consensus-decision-making
  - mgmt:catalog/contract/board-reporting
  - mgmt:catalog/contract/bonus-payout
  - mgmt:catalog/contract/profit-participation-rule-setting
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 13)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 2)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 2)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 11)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 10)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (points 16 and 19)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-42, R-23, bss3-035, E-1)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-047, P-12, C-04)
  - bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-participation
---

# Profit-share allocation: capability contract

Promises the Management Team's members that how their share of corporate profits is used is their own decision, and promises the board and everyone else that no allocation stands, and nothing is paid out or applied, without the board's approval. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The Management Team's share of corporate profits for the period | An amount for the team, calculated in Profit participation calculation under the same rules as every team's, approved by a different person (R-01) and confirmed by Accounting & financial reporting; event `bss:event/profit-participation-calculation/profit-participation-issued` (fourth open register bss4-047) | Product economics & profit participation, Business Support (`bss:capability/profit-participation-calculation`), under the cross-domain contract `bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-participation` | no | always |
| Options for the allocation | Modelled options, binding nobody | Management Team budget steward, with the help of AI | no | optional |
| The effect of a profit-rule change | An explanation of how a change to the profit rules affects the team, on a modelled figure that states the effective date, with a calculated participation, given before the change applies (steward survey decision, Financial Advisory 11) | Product economics & profit participation, Business Support (Financial Advisory) | no | when a profit rule changes |
| The team's consensus on the allocation | That the team has, or has not, reached consensus on how the share is used | Consensus decisions & escalation (`mgmt:capability/consensus-decision-making`), same domain | no | always |
| The board's decision on the allocation | Approved, not approved, or not yet decided | *Proposed:* The board of directors, as a group (`mgmt:role/board-member`). Open: how it is put to the board and comes back; the board's approvals cross at Governance (`mgmt:capability/board-reporting`) (open question 2) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The allocation put forward for approval | How the team decided its share is used | The board of directors. Open: by which route (open question 2) | yes, where it names members; held in Team budget & profit-share allocation |
| The bonuses allocated to members, with the recorded decision | Which member is allocated which bonus, from the Management Team's share, with the team's recorded consensus decision and the board's approval | Payroll & benefits (`mgmt:capability/bonus-payout`), by the one route Bonus payout takes for every team's allocation (steward survey decision, Human Resources 13), on the context-map row "Team budget & profit-share allocation -> Payroll & benefits: Bonus allocations". No cross-domain contract yet (open question 3) | yes; held in Payroll & benefits once received |
| *Proposed.* The part allocated to other uses | A use and an amount | Open: no named path beyond team spending (open question 5) | no |
| *Proposed.* That the allocation is not decided, awaiting the board, approved or not approved | A fact about the allocation | Management Team budget steward; the team's members | no |

## Preconditions

1. The Management Team's share of corporate profits for the period has been calculated (specification, Background; `mgmt:journey/profit-share-bonus-payout`, stage 1).
2. The team has reached consensus on how the share is allocated, before the allocation is put to the board ("The team allocates its share and the board approves", Given).

## Guarantees

1. With the board's approval, the share is allocated as the team decided ("The team allocates its share and the board approves"; domain map, Team budget & profit-share allocation row).
2. An allocation the board has not approved does not stand, and nothing is paid out or applied from it ("An allocation the board has not approved does not stand").
3. The share may be allocated to uses other than payments to members; the capability refuses no use on that ground ("The share may be allocated to uses other than payments to members"; `mgmt:catalog/policy/profit-sharing-follows-team-membership`, point 3).
4. Bonuses allocated to members under an approved allocation are passed to Payroll & benefits to be paid; the capability pays nothing itself, and a bonus changes no base pay ("Bonuses the team allocates to its members are paid through payroll"; domain map, Payroll & benefits row; `mgmt:catalog/policy/published-roles-and-base-pay`).
5. No AI agent decides, proposes as decided, or records the allocation or the board's decision; modelled options bind nobody ("No AI agent decides the allocation"; graph mode and mode reason, candidates).
6. Only the Management Team's own share is allocated here; another team's share is that team's to allocate (`mgmt:catalog/policy/profit-sharing-follows-team-membership`; the other teams' own capabilities in the same journey stage).
7. The allocation is the team's consensus decision, and it is recorded; nothing is passed to Payroll & benefits while consensus fails ("Nothing is passed on while the team has not reached consensus"; steward survey decision, Human Resources 13; the Technical Team's decision Team Management 2 states the same consensus for that team's allocation).
8. Approved bonuses go to Bonus payout by the one route it takes for every team's allocation, with the recorded decision; the allocation itself stays with the team, and the Management Team's bonuses are paid only under board-approved profit rules ("Approved bonuses go to Bonus payout by the one route, with the recorded decision"; steward survey decision, Human Resources 13).
9. A deadlock on the allocation follows the Management Team's own route: Business Support's coaching, then the CEO or the CTO; because the allocation is a finance matter, what the CEO or the CTO says is direction back to the team, and the team must still reach consensus ("A deadlock on the allocation gets direction only"; Management steward survey decision, Team Management 2, Board decision; `mgmt:catalog/capability/own-deadlock-handling`). If the team still cannot reach consensus after direction, the matter goes to the board of directors, whose answer binds the team (D-02, C-02; kept by The Board's escalation answer E-1, 10 December 2026; Own-deadlock handling, guarantee 17).
10. When a profit rule changes, the team is told the effect before the effective date, on a modelled figure that states the date ("The team is told the effect of a profit-rule change before it applies"; steward survey decision, Financial Advisory 11); the explanation binds nothing in the team's allocation.
11. A member with a personal stake in the allocation declares it and stands aside, in Decision conflict handling (`mgmt:capability/decision-conflict-handling`); anyone may raise a stake, and it is judged only if disputed, outside the team (steward survey decision, Team Management 10; second open register, Confirmation 16). A stake every member shares is not settled by that shape and stays open (Confirmation 19).
12. The share allocated here is a percentage of company-wide distributable profit for the financial year: all products' distributable profit minus corporate costs not allocated to a product, measured once, before any team's participation is deducted, on the same base as the Business Support and Technical Teams' shares. It is paid once a year, after the year-end close and the outside audit. No percentage is proposed until the first audited yearly accounts (fourth open register P-12, mgmt4-072, The Board, 11 December 2026). Profit is Business Support Financial Advisory's definition: the product P&L's operating profit less a reserve share, with losses carried forward (C-04). Nothing is calculated until P-42's percentage and the profit definitions are set, and until then `mgmt.not-ready.management-profit-share-not-calculated` stands (bss4-047). Draft; no scenario.

## Error behaviour

Codes marked (exists) are in the team's [`errors.md`](errors.md); the others are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The share for the period has not been calculated (it is not calculated until P-42's percentage and the profit definitions are set, bss4-047; and not before the first audited yearly accounts, P-12) | `mgmt.not-ready.management-profit-share-not-calculated` | Nothing is allocated | Waits for the calculation |
| *Proposed.* The Management Team's share is needed and the board has not set its percentage (the method is set: a percentage of distributable profit the team proposes yearly and the board sets, P-42; no percentage until the profit definitions are agreed) | `mgmt.undecided.management-profit-share-not-set` (exists; raised by profit participation rule-setting, passed on; to be narrowed to the percentage) | Open | Stops and raises the open question |
| The team does not reach consensus on the allocation | `mgmt.declined.consensus-not-reached` (exists) | Nothing is put to the board | Keeps working on it; for a deadlock, Business Support's coaching, then the CEO or the CTO, whose answer is direction only (guarantee 9). Nothing is passed to Payroll & benefits (guarantee 7) |
| *Proposed.* Every member has a personal stake in the allocation, so no member can stand aside without leaving no one to decide (a stake of one or some members is declared and they stand aside in Decision conflict handling; guarantee 11) | `mgmt.undecided.personal-stake-in-decision` (exists) | Open | Stops and raises the open question with Governance (open question 4; parked as open by the second open register, Confirmation 19) |
| *Proposed.* The allocation is to be put to the board and no route is modelled | `mgmt.undecided.profit-share-allocation-route-to-board` | Open; the allocation does not stand meanwhile (guarantee 2) | Stops and raises the open question (open question 2) |
| The board has not yet decided | `mgmt.not-ready.board-decision-not-given` (exists; raised by board reporting, passed on) | Guarantee 2 | Waits for the board's decision |
| *Proposed.* The board does not approve | `mgmt.declined.board-approval-not-given` (exists; passed on) | Guarantee 2. Open: what the team may then do | Open (open question 6) |
| A payout or an application is asked for and the board has not approved the allocation | `mgmt.not-ready.profit-share-allocation-not-approved-by-board` | Nothing is passed to Payroll & benefits or applied | Takes the allocation to the board |
| *Proposed.* An approved part is allocated to a use other than payments to members and no path carries it out | `mgmt.undecided.profit-share-use-other-than-payments` | Guarantee 3 holds: the use is not refused. How it is carried out is open | Stops and raises the open question (open question 5) |
| An AI agent is to decide or record the allocation or the board's decision | `mgmt.not-permitted.profit-share-allocation-by-ai-agent` | Nothing is decided or recorded | The members act themselves |
| Another team's share is put forward to be allocated here | `mgmt.not-permitted.another-teams-profit-share` | Nothing is allocated | The share's own team allocates it |

## Rules enforced

- `mgmt:catalog/policy/profit-sharing-follows-team-membership` (point 3): guarantees 3 and 6.
- "With the board's approval" (Management domain map, Team budget & profit-share allocation row; no catalog rule for the allocation itself): guarantees 1 and 2 and the board errors.
- `mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support`: precondition 1 (the share is calculated by Business Support under rules set in Accounting & financial reporting).
- `pt:catalog/invariant/consensus-not-voting`, through `mgmt:catalog/contract/common-consensus-decision-making`: precondition 2.
- `mgmt:catalog/policy/published-roles-and-base-pay` (point 6): the second half of guarantee 4.
- `mgmt:catalog/policy/tax-withholding-on-a-bonus` and `mgmt:catalog/policy/bonus-and-the-regular-rate-of-pay` (external constraints; US federal, and Canada federal for withholding): bind the payout in Payroll & benefits, not this decision; no guarantee here states them.

Guarantee 5 rests on the graph's mode and mode reason, which are candidates.

## Related capabilities

Edges to capabilities of `mgmt:journey/profit-share-bonus-payout` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Profit-share allocation | requires | Profit participation calculation (`bss:capability/profit-participation-calculation`) | Precondition 1 holds only because the calculation produced the team's share (stage 1; graph, "calculation of the team's profit participation under Management's rules") |
| Profit-share allocation | precedes | Bonus payout (`mgmt:capability/bonus-payout`) | Stage 2 before stage 3. Order only. Approved bonuses reach Bonus payout by the one route every team's allocation takes, on the context-map row Team budget & profit-share allocation -> Payroll & benefits (Human Resources 13); no cross-domain contract carries it yet |

Not reported: an edge to profit participation rule-setting (`mgmt:capability/profit-participation-rule-setting`, stage 1): the rules reach this capability only through the calculation. Edges to the other teams' profit-share allocations in the same stage: each team allocates its own share and no source orders or joins them. Board reporting is not a capability of this journey; the journey's stage names the board member's role without it.

## Links

- Capability entry: [`../capabilities/profit-share-allocation.md`](../capabilities/profit-share-allocation.md)
- Specification: [`../specifications/profit-share-allocation.feature`](../specifications/profit-share-allocation.feature)
- Rules: [`../policies/profit-sharing-follows-team-membership.md`](../policies/profit-sharing-follows-team-membership.md), [`../policies/profit-participation-rules-set-by-management-applied-by-business-support.md`](../policies/profit-participation-rules-set-by-management-applied-by-business-support.md), [`../policies/published-roles-and-base-pay.md`](../policies/published-roles-and-base-pay.md)
- Decisions: Management domain map, Decisions from review: "Is the Management Team included in corporate profit sharing?"; "What may the Management Team's profit share be used for?"; "The Management Team sets the profit rules it is paid under. Is there a check?"; "How can team members earn more than base pay?"
- Cross-domain contracts it relies on: [`product-economics-profit-participation-to-team-budget-profit-participation`](../../../business-support/knowledge-catalog/contracts/product-economics-profit-participation-to-team-budget-profit-participation.md) (Business Support; the Management Team's share, bss4-047). The context-map row "Team budget & profit-share allocation -> Payroll & benefits: Bonus allocations" (Human Resources 13) has no cross-domain contract yet. No context-map row links Team budget & profit-share allocation with Accounting & financial reporting; the row with the board names capital spending only.

## Open questions

1. *Settled (fourth open register bss4-047, closing C5):* the share is calculated in Profit participation calculation, confirmed by Accounting & financial reporting, and issued to Team budget & profit-share allocation on `profit-participation-issued` under Business Support's cross-domain contract; `record-allocation-decision` consumes it. Whether the context-map row from Product economics & profit participation to Team budget & profit-share allocation is drawn is the cartographer's (apply notes).
2. How the allocation is put to the board and how its decision comes back (entry, open question 2). Until decided, input 4 and output 1 have no route.
3. *Settled (steward survey decision, Human Resources 13; second open register, Confirmation 16):* Bonus payout covers the Management Team's allocations by the same one route as every team's, with the recorded decision (guarantee 8), on the context-map row "Team budget & profit-share allocation -> Payroll & benefits: Bonus allocations"; `mgmt.undecided.profit-share-allocation-route-to-payroll` is no longer raised. Still open: no cross-domain contract and no event carry it (entry, open question 3).
4. How the conflict-of-interest rule applies when every member has a stake (entry, open question 4). Parked as open by the second open register, Confirmation 19; a stake of one or some members follows Team Management 10 (guarantee 11).
5. The path for uses other than payments to members (entry, open question 5).
6. What the team may do after the board declines (entry, open question 6).
7. *Partly settled (The Board, 10 December 2026):* how the share is set: a percentage of distributable profit, which the Management Team proposes yearly and the board sets; no percentage is proposed until the profit definitions are agreed (third open register P-42, mgmt3-082). Who agrees it: the board; the Management Team budget steward prepares and the Financial controller supplies the figures (role answer R-23, mgmt3-100). *Settled (The Board, fourth open register P-12 and C-04, 11 December 2026):* the base (company-wide distributable profit, before any team's participation), the timing (yearly, after the year-end close and the outside audit) and what profit means (guarantee 12). Still open: which capability holds the team's yearly proposal (no source places it; Strategy & Governance recommended P-42), and the percentage itself, which is not proposed until the first audited yearly accounts, so `mgmt.undecided.management-profit-share-not-set` is still raised until the board sets it (narrowed to the percentage).
8. Whether the decision "The board approves" (recorded as the check on the profit rules) and the domain-map wording "with the board's approval" (of the allocation) are one approval or two.
9. *Decided (third open register bss3-035, option B, 10 December 2026):* a Management Team question about its own share of profits is a profit participation query to Business Support (`bss:capability/profit-participation-query`), not a product results explanation. No context-map row yet carries it from Team budget & profit-share allocation to Business Support's Pricing, budgeting & expense advisory (FINAL-SET R2-4.5), and no operation here sends it.
