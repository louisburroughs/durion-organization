---
id: mgmt:catalog/contract/team-spending-decisions
status: draft
steward: TBD
version: 0.1.0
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
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-39; E-1)
---

# Team spending decisions: capability contract

Promises the Management Team's members that what the team spends its own operating budget on is the team's own decision, and promises everyone else that nothing but that budget is decided here: not corporate retained funds, not portfolio capital and not another team's funding. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The spending need | What the Management Team needs to buy or pay for from its own budget, and its expected cost | A member of the Management Team, through the Management Team budget steward | no | always |
| The team's operating budget and what is left of it | The agreed budget and the spend against it | Team budget & profit-share allocation (`mgmt:capability/operating-budget-planning`; `mgmt:capability/budget-spend-tracking`) | no | always for the budget; what must be shown of the remaining room is Open |
| The team's consensus on the item | That the team has, or has not, reached consensus to spend | Consensus decisions & escalation (`mgmt:capability/consensus-decision-making`), same domain | no | when the item is a collective decision; which items are is Open (open question 1) |
| The limits for routine items | Limits within which an item needs no collective decision | Open: none is set; the limit for outside buying sits in Governance and is not defined | no | Open |
| A case prepared with the help of AI | Options and their cost, binding nobody | Management Team budget steward | no | optional |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The spending decision | That the team has decided to spend, or not, on the item from its operating budget | Team budget & profit-share allocation (the budget and its tracking); the member who stated the need | no |
| What the team has decided to purchase | The need for a purchase for the corporation | Procurement (`mgmt:capability/corporate-purchasing`; graph, "buying, for the corporation, of what the team decides to purchase"). No context-map row (open question 4) | no |
| The matter, returned as not for this capability | That the request concerns money other than the team's operating budget | The requester; Capital planning is where it is taken | no |

## Preconditions

1. The Management Team has an operating budget (`mgmt:capability/operating-budget-planning`; specification, Background).
2. A spending need has been stated for the Management Team's own budget (trigger of `mgmt:journey/mgmt-team-spending`; "The team decides an item of its own operating spending", Given).

## Guarantees

1. A spending item the team has agreed is decided from the Management Team's own operating budget ("The team decides an item of its own operating spending").
2. What the team has decided to purchase is passed on to be bought for the corporation in Procurement; the capability places no order and pays nothing ("The team decides an item of its own operating spending"; `mgmt:catalog/policy/corporate-buying-sits-in-procurement`, points 1 and 3).
3. Without the team's consensus on an item it takes as a collective decision, no spending is decided and nothing is passed on to be bought ("An item the team has not agreed is not decided").
4. Corporate retained funds and portfolio capital are never spent by a team spending decision; such a request is taken to Capital planning ("Corporate retained funds are not spent by a team spending decision"; `mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending`, points 1 and 4).
5. Another team's funding is never decided here: a Product Team's request for funding beyond its budget is not decided from the Management Team's operating budget and is taken to Capital planning ("Another team's funding is not a team spending decision"; domain map, Capital planning row).
6. A case prepared with the help of AI decides nothing; the choice of what to spend on remains the team's ("An AI agent prepares the case and does not decide"; graph mode and mode reason, candidates).
7. A member with a personal stake in an item declares it and stands aside, in Decision conflict handling (`mgmt:capability/decision-conflict-handling`); anyone may raise a stake, and the stake is judged only if disputed, outside the team; the item is still decided by the team's consensus (steward survey decision, Team Management 10; second open register, Confirmation 16). What standing aside covers is raised there, not here.

## Error behaviour

Codes marked (exists) are in the team's [`errors.md`](errors.md); the others are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has no operating budget | `mgmt.not-ready.operating-budget-missing` (exists) | Nothing is decided | Sets the budget first, in the team's own budget journey |
| A decision is asked for and no spending need has been stated | `mgmt.not-ready.spending-need-not-stated` | Nothing is decided | States the need and its expected cost |
| The team does not reach consensus on the item | `mgmt.declined.consensus-not-reached` (exists) | Guarantee 3 | Keeps working on it; for a deadlock, Business Support's coaching, then the CEO or the CTO, whose answer is direction, then The Board if there is still no consensus (third open register, E-1) |
| What the team would purchase is to be passed to Procurement and the team has not decided | `mgmt.not-ready.spending-decision-not-made` | Nothing is passed on | Takes the item to the team's decision |
| The request is to spend corporate retained funds or portfolio capital | `mgmt.not-permitted.spending-outside-team-operating-budget` | Guarantee 4 | Takes it to Capital planning. A capital item of the corporation's own goes to corporate capital spending planning, in this subdomain |
| The request is for another team's funding (for example a Product Team's request beyond its budget) | `mgmt.not-permitted.other-team-funding-not-a-team-spending-decision` | Guarantee 5 | Takes it to Capital planning; how a team asks for a change to its funding envelope between rounds is open there (`mgmt.undecided.funding-envelope-change-between-rounds`) |
| It must be known whether an item is routine or needs the team's consensus | `mgmt.undecided.team-spending-limits-not-set` | Open; no item is treated as routine on an assumed limit | Stops and raises the open question (open question 1) |
| The item does not fit what is left of the operating budget | `mgmt.undecided.spending-beyond-operating-budget` | Open | Stops and raises the open question (open question 2) |

## Rules enforced

- `mgmt:catalog/policy/corporate-buying-sits-in-procurement`: guarantee 2 (points 1 and 3); a Product Team's own purchase is not decided here (point 2).
- `mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending`: guarantees 4 and 5 and the two not-permitted errors.
- `pt:catalog/invariant/consensus-not-voting`, through `mgmt:catalog/contract/common-consensus-decision-making`: guarantees 1 and 3.
- `mgmt:catalog/policy/spend-reported-back-to-each-team`: not enforced here; it is how the spend that follows a decision is later seen against the budget.

Guarantee 6 rests on the graph's mode and mode reason, which are candidates.

## Related capabilities

Edges to capabilities of `pt:journey/budget-revision` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Team spending decisions | (none) | | |

None is reported. The journey places this capability in stage 4 beside capital allocation (`mgmt:capability/capital-allocation`) and product results reporting (`pt:capability/product-results-reporting`). By guarantee 5 this capability decides nothing in that stage, so no source shows that anything it produces is needed by, starts or is ordered with another capability of the journey.

## Links

- Capability entry: [`../capabilities/team-spending-decisions.md`](../capabilities/team-spending-decisions.md)
- Specification: [`../specifications/team-spending-decisions.feature`](../specifications/team-spending-decisions.feature)
- Rules: [`../policies/corporate-buying-sits-in-procurement.md`](../policies/corporate-buying-sits-in-procurement.md), [`../policies/portfolio-capital-apart-from-corporate-own-spending.md`](../policies/portfolio-capital-apart-from-corporate-own-spending.md), [`../policies/spend-reported-back-to-each-team.md`](../policies/spend-reported-back-to-each-team.md)
- Decisions: Management domain map, Decisions from review: "Who plans the corporation's own capital spending?"; "Where does approval of the corporation's own capital spending sit?"; "Who runs workplace technology and buys for the corporation?"; "How are the Management Team's own deadlocks resolved?"
- Cross-domain contracts it relies on: none exists, and none was written. No context-map row links Team budget & profit-share allocation with Procurement or with Capital planning.

## Open questions

1. Which items are routine and need no collective decision, and within which limits (entry, open question 1). Until decided, input 3 cannot say when the team's consensus is needed. The Board's line in the third open register (P-39, mgmt3-079) separates spending the team decides from spending that goes to the board; it does not say which items need no collective decision at all, so it does not settle this question.
2. What follows when an item does not fit what is left of the operating budget (entry, open question 3).
3. Whether `pt:journey/budget-revision`, stage 4, should use this capability at all (entry, open question 2). Guarantee 5 follows the graph description and the domain map.
4. No context-map row carries what the team has decided to purchase to Procurement; corporate purchasing has the same question from its side (its contract, open questions 1 and 2), including whether this decision is the "confirmation of need and budget" it lists as an open input.
5. Whether the capability also decides uses of the profit share other than payments to members (entry, open question 6).
6. How a decision is recorded: the Management Team's [team decision recording](../capabilities/team-decision-recording.md) records consensus decisions; whether every spending decision is recorded there is not stated.
