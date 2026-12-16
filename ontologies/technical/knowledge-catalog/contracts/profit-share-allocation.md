---
id: tech:catalog/contract/profit-share-allocation
status: accepted
steward: tech:role/team-budget-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/profit-share-allocation
graph_nodes: [tech:capability/profit-share-allocation]
sources:
  - tech:catalog/capability/profit-share-allocation
  - tech:catalog/specification/profit-share-allocation
  - mgmt:catalog/policy/profit-sharing-follows-team-membership
  - mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
  - mgmt:catalog/policy/published-roles-and-base-pay
  - pt:catalog/invariant/consensus-not-voting
  - mgmt:catalog/contract/common-consensus-decision-making
  - mgmt:catalog/contract/bonus-payout
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 2)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 3)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 13)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 11)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-044, mgmt4-009, bss4-044, C52)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-08, P-12, C-04)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-23)
  - tech:catalog/contract/team-budget-profit-share-allocation-to-payroll-benefits-bonus-allocations
---

# Profit-share allocation: capability contract

Promises the Technical Team's members that the team's share of total company profits is allocated among them only as they have agreed by consensus, from the share calculated for the team, and promises whoever pays it out that what is passed on is the team's agreed allocation and nothing else. It sits in **Team budget & profit-share allocation** (Technical Team, Team Management domain) and is used at stage 2 of `mgmt:journey/profit-share-bonus-payout`. The grouping of inputs and outputs is *Proposed*. It states no law and no figure.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's calculated share | The Technical Team's share of total company profits for a period, as calculated under the profit participation rules ("Calculated allocation", Business Support glossary). Its base is company-wide distributable profit, the same base as the Management Team's share: all products' distributable profit minus corporate costs not allocated to a product, measured once before any team's participation is deducted (P-12, The Board, 11 December 2026). Paid once a year, after the year-end close and the outside audit (P-23, option A, fifth open register, 11 December 2026; draft). The percentage is set when the first audited yearly accounts are known (P-23) | Product economics & profit participation (Business Support Team); Profit participation calculator. Business Support's map carries it ("profit participation", out to the Technical Team); the mirror row is agreed (second confirmation cycle, Q-054) and the cross-domain contract exists (`bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-share-allocation-profit-participation`; open question 6) | no | always |
| The period the share is for | Which period | With the calculated share | no | always. The period is the year (P-23, option A, fifth open register) |
| Who the team's members are | Which people are members of the Technical Team for the period | Membership & hiring (Technical Team) | yes; held in Membership & hiring | always. Open: whom the allocation covers when membership changed within the period (open question 4) |
| The allocation proposal | How the share would be allocated among the members | Team budget steward, who prepares it | yes; a member's proposed share. Held in Team budget & profit-share allocation, the team's own records | always |
| That the team has reached consensus on the allocation | A fact about the team's decision | Consensus decisions & escalation (Technical Team), Consensus decision-making; Consensus facilitator | no | always, unless the Management Team's binding decision stands in its place (next row) |
| The Management Team's binding decision on the allocation | The allocation the Management Team set because the team and Business Support's facilitation both failed to reach consensus (K-03, K-06), as recorded by the team's Consensus facilitator in `tech:operation/escalation-to-management/record-escalation-outcome` (E-3) | Consensus decisions & escalation (Technical Team), Escalation to Management | yes; a member's allocation | only when the team and facilitation have both failed (fourth open register, tech4-044) |
| *Proposed.* The basis for allocating among members | Open: none is decided (open question 1) | Open | Open | Open |
| The effect of a profit-rule change | How a change to the profit participation rules affects the team, explained before the effective date on a modelled figure that states the date, with a calculated participation | Financial Advisory, Business Support Team (Financial Advisory 11). No row in the Technical Team's map carries it | no | when a profit rule changes |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The agreed allocation | What each member is allocated from the team's share, as the team agreed by consensus | The team's members; Team budget & profit-share allocation (the team's own records) | yes; a member's allocation, held in Team budget & profit-share allocation |
| The agreed allocation, for payout | The same fact, stating the person, the amount and the allocating team, with its recorded basis: "team consensus" or "Management Team decision, K-03, K-06" (tech4-044) | Bonus payout in Payroll & benefits (Management Team), which takes every team's allocation by one route (Human Resources 13). The row is drawn (tech3-040); cross-domain contract `team-budget-profit-share-allocation-to-payroll-benefits-bonus-allocations` and event `tech:event/profit-share-allocation/bonus-allocations-agreed` (mgmt4-009) | yes; held in Payroll & benefits once received |
| That no allocation is agreed | That the matter is undecided in the team | Team budget steward; Consensus facilitator | no |

## Preconditions

1. The team's calculated share for the period has reached the team (scenario "The team's share is allocated among its members by consensus"; trigger of `tech:journey/profit-share-allocation-cycle`; made true by `bss:capability/profit-participation-calculation`, under the rules of `mgmt:capability/profit-participation-rule-setting`).
2. For the team's agreement: an allocation proposal has been prepared (same scenario; `tech:journey/profit-share-allocation-cycle`, stage 2 before stage 3; the Team budget steward's responsibility in the graph).
3. For anything to stand as the team's allocation or to be passed on for payout: the team's members have reached consensus on the allocation (scenario "A prepared proposal is not an allocation until the team has agreed it"; made true by `tech:capability/consensus-decision-making`, whose contract is `mgmt:catalog/contract/common-consensus-decision-making`, guarantee 1), or, only after the team and Business Support's facilitation have both failed, the Management Team's binding decision on the allocation is recorded by the team's Consensus facilitator (K-03, K-06; fourth open register, tech4-044).

## Guarantees

1. The team's allocation for a period is what its members agreed by consensus, and nothing else ("The team's share is allocated among its members by consensus").
2. A prepared proposal is never the team's allocation: until the team has agreed it, nothing stands as the allocation and nothing is passed on to be paid; no vote and no tie-breaker settles it ("A prepared proposal is not an allocation until the team has agreed it"; `pt:catalog/invariant/consensus-not-voting`).
3. The allocation is made from the share calculated for the team. The capability never calculates the share and never sets or changes the profit participation rules ("The team allocates the share it is given and does not set it").
4. *Proposed.* How members share is proposed, weighed and agreed by the team's members themselves; no AI agent proposes or agrees a member's share ("No AI agent settles how members share"; graph mode human-only, candidate). It promises nothing about the arithmetic, which the graph calls rule-based and for which no rule is recorded (open question 7).
5. The capability pays nothing and changes no base pay: paying sits in Payroll & benefits, and base pay stays the published rate for the role ("Allocating pays nothing and changes no base pay").
6. A member's proposed or agreed allocation stays in the team's own records, in Team budget & profit-share allocation, and leaves them only for payout (entry, opening paragraph; Human Resources 13). Who within the team may see it is open (open question 9).
7. The allocation goes to Bonus payout by the one route every team's allocation takes, stating its basis: the team's recorded consensus decision ("team consensus"), or the Management Team's binding decision recorded by the team's Consensus facilitator after the team and facilitation both failed ("Management Team decision, K-03, K-06"). Nothing is passed on while neither the team's consensus nor a binding Management Team decision exists (Human Resources 13; fourth open register, tech4-044, C52). Payroll checks the recorded decision, payroll status and total on its side (`mgmt:catalog/contract/bonus-payout`, precondition 1 and guarantee 1 as `mgmt-human-resources` rewords them). The allocation set by the Management Team is recorded as its decision, never as the team's own consensus.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A proposal or an allocation is asked for and the team's calculated share for the period has not reached the team | `tech.not-ready.calculated-share-not-received` | Nothing is proposed, agreed or passed on | Wait for the calculation (Business Support, Product economics & profit participation) |
| An allocation is to be agreed and no allocation proposal has been prepared | `tech.not-ready.allocation-proposal-not-prepared` | Nothing is agreed | The Team budget steward prepares a proposal |
| A proposal is to be read, recorded or passed on as the team's allocation and the team has not agreed it by consensus | `tech.not-ready.profit-share-allocation-not-agreed` | Guarantee 2 holds: nothing stands as the allocation and nothing is passed on | Take the proposal to the team's consensus decision (Consensus decision-making) |
| The team does not reach consensus on the allocation | `mgmt.declined.consensus-not-reached` | The matter is undecided; no option stands | Take it to Business Support's consensus facilitation, then to the Management Team for a decision, which binds the team only on a decision that belongs to it, once facilitation has also failed (The Board, K-03; an allocation the team agrees needs no outside approval, so the Management Team decides only when the team and facilitation cannot agree, K-06) (Team Management 3; The Board's escalation answers E-0 and E-2, 10 December 2026; Escalation to management). The decision is recorded as the Management Team's and passed on for payout by the same route, with the basis "Management Team decision, K-03, K-06" (guarantee 7; tech4-044) |
| A vote or tie-breaker is proposed to settle the allocation | `mgmt.declined.vote-or-tie-breaker` | The allocation is not decided | Return to seeking consensus |
| *Proposed.* An AI agent is to propose or agree a member's share, or to record the team's agreement | `tech.not-permitted.profit-share-allocation-by-ai-agent` | Nothing is proposed, agreed or recorded | The team's members act themselves |
| The capability is asked to calculate or change the team's share, to change the profit participation rules, to pay a member or to change base pay | `tech.declined.outside-profit-share-allocation` | Guarantees 3 and 5 hold: none of it is done | Product economics & profit participation for the calculation; Accounting & financial reporting for the rules; Payroll & benefits for pay |
| *Proposed.* An allocation is asked about and none exists for the period | `tech.not-found.no-profit-share-allocation` | Nothing is given | Check which period is meant |
| *Proposed.* A proposal is to rest on a basis, and no basis for allocating among members is decided | `tech.undecided.profit-share-allocation-basis-not-defined` | Open: no source says what a basis may be; the members' own consensus is the only test (guarantee 1) | Stop and raise the open question (open question 1) |
| *Proposed.* Part of the share is to go to something other than the members | `tech.undecided.profit-share-use-not-defined` | Open; nothing is allocated outside the members on an assumption | Stop and raise the open question (open question 3) |
| *Proposed.* A person's membership changed within the period, or the person is no longer a member or an employee | `tech.undecided.profit-share-coverage-on-membership-change` | Open on the team's side: how the team allocates to such a person is not decided. For a person who leaves mid-period, the payout side counts calendar days as both employed and a member (P-08, The Board, 11 December 2026; Bonus payout) | Stop and raise the open question (open question 4) |
| *Proposed.* The allocation does not add up to the team's calculated share | `tech.undecided.allocation-total-against-calculated-share` | Open: no rule says whether it must, or what happens to a part left over | Stop and raise the open question (open question 7) |
| *Proposed.* Every member has a personal stake in the allocation | `mgmt.undecided.personal-stake-in-decision` | Open: the one shape (declare and stand aside; Management Team Management 10) does not say what happens when every member is interested; parked as open by The Board (open register 2, confirmation 19) | Stop and raise the open question (open question 8) |
| *Proposed.* The team changes or withdraws an allocation after passing it on | `mgmt.withdrawn.bonus-allocation-withdrawn` | Open; see the bonus payout contract | Open |

## Rules enforced

- `mgmt:catalog/policy/profit-sharing-follows-team-membership` (point 4): the capability exists at all; (point 1): guarantee 5.
- `mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support`: precondition 1 and guarantee 3.
- `pt:catalog/invariant/consensus-not-voting` (as far as the sources extend it to every team): precondition 3, guarantees 1 and 2.
- `mgmt:catalog/policy/published-roles-and-base-pay`: guarantee 5.
- "Paying the bonuses teams allocate from their profit participation" (Management domain map, Payroll & benefits; no catalog rule): guarantee 5.
- Graph mode human-only (candidate, not a rule): guarantee 4.

## Related capabilities

Edges to capabilities of `mgmt:journey/profit-share-bonus-payout` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Profit-share allocation | requires | Profit participation calculation (`bss:capability/profit-participation-calculation`) | The share allocated is the one calculated for the team (precondition 1) |
| Profit-share allocation | precedes | Bonus payout (`mgmt:capability/bonus-payout`) | Stage 2 before stages 3 and 4; Bonus payout takes every team's allocation by one route, with a recorded decision (Human Resources 13; guarantee 7) |
| Profit-share allocation | requires | Consensus decision-making (`tech:capability/consensus-decision-making`) | Precondition 3: the allocation requires the team's consensus, and stage 2 uses each team's Consensus decision-making (Team Management 2) |

## Links

- Capability entry: [`../capabilities/profit-share-allocation.md`](../capabilities/profit-share-allocation.md)
- Specification: [`../specifications/profit-share-allocation.feature`](../specifications/profit-share-allocation.feature)
- Rules: [`profit-sharing-follows-team-membership`](../../../management/knowledge-catalog/policies/profit-sharing-follows-team-membership.md); [`profit-participation-rules-set-by-management-applied-by-business-support`](../../../management/knowledge-catalog/policies/profit-participation-rules-set-by-management-applied-by-business-support.md); [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md); [`published-roles-and-base-pay`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md)
- Decisions: Management domain map, Decisions from review, "How can team members earn more than base pay?", "Who owns the profit participation rules?", "How do the Management, Business Support and Technical Teams run themselves?"; Technical domain map, "How does the Technical Team run itself?". None speaks of how the Technical Team shares among its members.
- Cross-domain contracts it relies on: `bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-share-allocation-profit-participation` (the calculated share in); [`team-budget-profit-share-allocation-to-payroll-benefits-bonus-allocations.md`](team-budget-profit-share-allocation-to-payroll-benefits-bonus-allocations.md) (the allocation out to Payroll & benefits; fourth open register, mgmt4-009). Related: [`bonus-payout`](../../../management/knowledge-catalog/contracts/bonus-payout.md), [`common-consensus-decision-making`](../../../management/knowledge-catalog/contracts/common-consensus-decision-making.md).

## Open questions

1. The basis for allocating among members is not decided (entry, open question 1).
2. *Closed (Team Management 3, 7 December 2026):* a failed consensus on the allocation takes the same route as hiring: Business Support's consensus facilitation, then the Management Team, whose decision binds the team only on a decision that belongs to it, once facilitation has also failed (The Board, K-03) (unlike on a hiring decision; The Board's escalation answers E-0 and E-2, 10 December 2026).
3. Whether the Technical Team's share may or must go to something other than its members (entry, open question 2).
4. Whom the allocation covers when membership changed within the period (entry, open question 5). P-08 (11 December 2026) settles only how the payout side counts a leaver's part (calendar days); it does not say how the team allocates.
5. *Closed (fourth open register, tech4-044 and mgmt4-009):* one route to Bonus payout for every team (Human Resources 13), carrying the team's consensus or the Management Team's binding decision as its stated basis; the cross-domain contract `team-budget-profit-share-allocation-to-payroll-benefits-bonus-allocations` and the event `tech:event/profit-share-allocation/bonus-allocations-agreed` are written, so `tech.undecided.allocation-hand-over-to-payroll-not-defined` is no longer raised here.
6. The Technical Team's context map does not mirror Business Support's "profit participation" row (entry, open question 8). *Answered, left as work (second confirmation cycle, 10 December 2026, Q-054):* the mirror row "Team budget & profit-share allocation | the team's calculated share of company profits for a period, from Profit participation calculation | Into the Technical Team" is to be drawn; the same event, `bss:event/profit-participation-calculation/profit-participation-issued`, is issued for the Technical Team's share (one per team per period), and `record-allocation-proposal` consumes it; Business Support has written the cross-domain contract and the consumes entry is in the tool design.
7. Whether the allocation must add up to the calculated share, and the rule for the arithmetic (entry, open question 6).
8. How a personal stake is handled when every member has one (entry, open question 4). Parked as open by The Board (open register 2, confirmation 19): Technical Team Management 8 is superseded by Management Team Management 10, whose one shape does not cover it. Kept parked by The Board's answer C-03 (second confirmation cycle, 10 December 2026), so `mgmt.undecided.personal-stake-in-decision` stays cited here.
9. Who within the team may see a member's allocation, and for how long the record is kept (entry, open question 10).
10. Whether the team is told that its allocation has been paid; the bonus payout contract leaves the receiver open.
11. *Settled in part (P-23, option A, fifth open register, 11 December 2026; draft):* the Technical share is paid once a year after the year-end close and the outside audit, on company-wide distributable profit (P-12). Still open: the percentage, set when the first audited yearly accounts are known.
