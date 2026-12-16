---
id: mgmt:catalog/contract/team-spending-decisions
status: accepted
steward: mgmt:role/management-budget-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/team-spending-decisions
graph_nodes: [mgmt:capability/team-spending-decisions]
sources:
  - mgmt:catalog/capability/team-spending-decisions
  - mgmt:catalog/specification/team-spending-decisions
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending
  - mgmt:catalog/policy/spend-reported-back-to-each-team
  - mgmt:catalog/contract/common-consensus-decision-making
  - mgmt:catalog/contract/common-operating-budget-planning
  - mgmt:catalog/contract/corporate-purchasing
  - mgmt:catalog/contract/capital-allocation
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 10)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 17)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-39; E-1)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-07, mgmt4-037, mgmt4-044)
---

# Team spending decisions: capability contract

Promises the Management Team's members that what the team spends its own operating budget on is the team's own decision, and promises everyone else that nothing but that budget is decided here: not corporate retained funds, not portfolio capital and not another team's funding. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The spending need | What the Management Team needs to buy or pay for from its own budget, and its expected cost | A member of the Management Team, through the Management Team budget steward | no | always |
| The team's operating budget and what is left of it | The agreed budget and the spend against it | Team budget & profit-share allocation (`mgmt:capability/operating-budget-planning`; `mgmt:capability/budget-spend-tracking`) | no | always for the budget; *Proposed:* what must be shown of the remaining room is Open |
| The team's consensus on the item | That the team has, or has not, reached consensus to spend | Consensus decisions & escalation (`mgmt:capability/consensus-decision-making`), same domain | no | when the item is a collective decision, that is, every item not on the short list of guarantee 8 |
| Whether the item is on the short list | That the item is in a line of the board-approved operating budget the team already agreed and is one of the three kinds of guarantee 8, that no member declared a personal stake, and that it commits no money for over 12 months | Management Team budget steward, from the team's operating budget (`mgmt:capability/operating-budget-planning`) and Decision conflict handling | no | always |
| A case prepared with the help of AI | Options and their cost, binding nobody | Management Team budget steward | no | optional |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The spending decision | That the team has decided to spend, or not, on the item from its operating budget | Team budget & profit-share allocation (the budget and its tracking); the member who stated the need | no |
| What the team has decided to purchase | The Management Team's own team purchase, made within its limits, for payment | Payables (`mgmt:capability/team-purchase-payment`, "payment of the team's own purchases made within its limits"; fifth open register mgmt5-005, X13), on the context-map row Team budget & profit-share allocation -> Payables (mgmt5-005, X13); no cross-domain contract yet | no |
| The matter, returned as not for this capability | That the request concerns money other than the team's operating budget | The requester; Capital planning is where it is taken | no |

## Preconditions

1. The Management Team has an operating budget (`mgmt:capability/operating-budget-planning`; specification, Background).
2. A spending need has been stated for the Management Team's own budget (trigger of `mgmt:journey/mgmt-team-spending`; "The team decides an item of its own operating spending", Given).

## Guarantees

1. A spending item the team has agreed is decided from the Management Team's own operating budget ("The team decides an item of its own operating spending").
2. What the team has decided to purchase is the Management Team's own team purchase: it is recorded here and paid through Team purchase payment in Payables, as every team's own purchase; Corporate purchasing does not record it, and above the P-31 limit it goes to Above-limit purchase decision (P-05). The capability places no order and pays nothing ("The team decides an item of its own operating spending"; fifth open register mgmt5-005, option A, and X13).
3. Without the team's consensus on an item it takes as a collective decision, no spending is decided and nothing is passed on to be bought ("An item the team has not agreed is not decided").
4. Corporate retained funds and portfolio capital are never spent by a team spending decision; such a request is taken to Capital planning ("Corporate retained funds are not spent by a team spending decision"; `mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending`, points 1 and 4).
5. Another team's funding is never decided here: a Product Team's request for funding beyond its budget is not decided from the Management Team's operating budget and is taken to Capital planning ("Another team's funding is not a team spending decision"; domain map, Capital planning row).
6. A case prepared with the help of AI decides nothing; the choice of what to spend on remains the team's ("An AI agent prepares the case and does not decide"; graph mode and mode reason, candidates).
7. A member with a personal stake in an item declares it and stands aside, in Decision conflict handling (`mgmt:capability/decision-conflict-handling`); anyone may raise a stake, and the stake is judged only if disputed, outside the team; the item is still decided by the team's consensus (steward survey decision, Team Management 10; second open register, Confirmation 16). What standing aside covers is raised there, not here.
8. An item needs no collective decision only if it is in a line of the board-approved operating budget the team already agreed, and is (1) a renewal of an agreed commitment on unchanged or cheaper terms, (2) an expense under the corporation's published rules, or (3) a single item at or below a dollar figure set when the first operating budget is approved (The Board, fifth open register P-07, mgmt5-047, 11 December 2026: the 0.5% is dropped; until that budget is approved there is no figure, so no item is on the short list under (3)); and no member declared a personal stake in it, and it commits no money for over 12 months. The budget steward records each such item. Every other item is decided by the team's consensus, and P-39's line still sends larger items to the board (fourth open register P-07, mgmt4-067, The Board, 11 December 2026; draft) ("An item on the short list needs no collective decision"; "An item off the short list goes to the team's consensus").
9. The team limits of P-31 do not apply to purchases for the corporation, which P-39 governs; a purchase the Management Team makes as a team, from its own team budget, is bound by P-31 as for every team (P-05) (fourth open register mgmt4-037; how this reads beside "for its own working needs" is reconciled in Procurement's corporate-purchasing note, `mgmt-shared-operations`). No scenario.

## Error behaviour

Codes marked (exists) are in the team's [`errors.md`](errors.md); the others are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has no operating budget | `mgmt.not-ready.operating-budget-missing` (exists) | Nothing is decided | Sets the budget first, in the team's own budget journey |
| A decision is asked for and no spending need has been stated | `mgmt.not-ready.spending-need-not-stated` | Nothing is decided | States the need and its expected cost |
| The team does not reach consensus on the item | `mgmt.declined.consensus-not-reached` (exists) | Guarantee 3 | Keeps working on it; for a deadlock, Business Support's coaching, then the CEO or the CTO, whose answer is direction, then the board of directors if there is still no consensus (third open register, E-1) |
| What the team would purchase is to be passed to Team purchase payment and the team has not decided | `mgmt.not-ready.spending-decision-not-made` | Nothing is passed on | Takes the item to the team's decision |
| The request is to spend corporate retained funds or portfolio capital | `mgmt.not-permitted.spending-outside-team-operating-budget` | Guarantee 4 | Takes it to Capital planning. A capital item of the corporation's own goes to corporate capital spending planning, in this subdomain |
| The request is for another team's funding (for example a Product Team's request beyond its budget) | `mgmt.not-permitted.other-team-funding-not-a-team-spending-decision` | Guarantee 5 | Takes it to Capital planning; how a team asks for a change to its funding envelope between rounds is open there (`mgmt.undecided.funding-envelope-change-between-rounds`) |
| An item is treated as needing no collective decision and is not on the short list (guarantee 8) | `mgmt.not-permitted.item-not-on-short-list` (new; fifth open register mgmt5-037, candidate wording; defined in errors.md by the Management steward) | Nothing is decided without the team's consensus | Takes the item to the team's consensus |
| *Proposed.* The item does not fit what is left of the operating budget | `mgmt.undecided.spending-beyond-operating-budget` | Open | Stops and raises the open question (open question 2) |

## Rules enforced

- `mgmt:catalog/policy/corporate-buying-sits-in-procurement`: a Product Team's own purchase is not decided here (point 2). Guarantee 2 rests on the fifth open register's mgmt5-005 (option A), not on points 1 and 3, which concern purchases for the corporation.
- `mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending`: guarantees 4 and 5 and the two not-permitted errors.
- `pt:catalog/invariant/consensus-not-voting`, through `mgmt:catalog/contract/common-consensus-decision-making`: guarantees 1 and 3.
- `mgmt:catalog/policy/spend-reported-back-to-each-team`: not enforced here; it is how the spend that follows a decision is later seen against the budget.

Guarantee 6 rests on the accepted specification.

## Related capabilities

No typed edge is in the graph for this capability.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Team spending decisions | (none) | | |

`pt:journey/budget-revision` no longer uses it (Team Management 17).

## Links

- Capability entry: [`../capabilities/team-spending-decisions.md`](../capabilities/team-spending-decisions.md)
- Specification: [`../specifications/team-spending-decisions.feature`](../specifications/team-spending-decisions.feature)
- Rules: [`../policies/corporate-buying-sits-in-procurement.md`](../policies/corporate-buying-sits-in-procurement.md), [`../policies/portfolio-capital-apart-from-corporate-own-spending.md`](../policies/portfolio-capital-apart-from-corporate-own-spending.md), [`../policies/spend-reported-back-to-each-team.md`](../policies/spend-reported-back-to-each-team.md)
- Decisions: Management domain map, Decisions from review: "Who plans the corporation's own capital spending?"; "Where does approval of the corporation's own capital spending sit?"; "Who runs workplace technology and buys for the corporation?"; "How are the Management Team's own deadlocks resolved?"
- Cross-domain contracts it relies on: none exists, and none was written. The context-map row Team budget & profit-share allocation -> Payables (mgmt5-005, X13) carries what the team has decided to purchase; the row to Procurement carries corporate capital spending only. No context-map row links Team budget & profit-share allocation with Capital planning.

## Open questions

1. *Settled (The Board, fourth open register P-07, mgmt4-067, 11 December 2026):* the short list of guarantee 8; `mgmt.undecided.team-spending-limits-not-set` is no longer raised. *Settled (The Board, fifth open register P-07, mgmt5-047, 11 December 2026):* the 0.5% is dropped; the dollar figure is set when the first operating budget is approved.
2. What follows when an item does not fit what is left of the operating budget (entry, open question 3).
3. *Settled (Team Management 17):* `pt:journey/budget-revision` stage 4 uses only capital allocation; guarantee 5 stands.
4. *Settled (fifth open register mgmt5-005, X13):* the team's own purchase goes to Team purchase payment (Payables), not to Procurement; corporate purchasing's open question 5 closes "here, in Team spending decisions". The context-map row Team budget & profit-share allocation -> Payables (mgmt5-005, X13) carries it. Still open: no cross-domain contract or event is written.
5. Whether the capability also decides uses of the profit share other than payments to members (entry, open question 6).
6. How a decision is recorded: the Management Team's [team decision recording](../capabilities/team-decision-recording.md) records consensus decisions; whether every spending decision is recorded there is not stated.
