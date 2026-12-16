---
id: mgmt:catalog/contract/corporate-capital-spending-planning
status: accepted
steward: mgmt:role/management-budget-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/corporate-capital-spending-planning
graph_nodes: [mgmt:capability/corporate-capital-spending-planning]
sources:
  - mgmt:catalog/capability/corporate-capital-spending-planning
  - mgmt:catalog/specification/corporate-capital-spending-planning
  - mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/contract/team-spending-decisions
  - mgmt:catalog/contract/board-reporting
  - mgmt:catalog/contract/corporate-purchasing
  - mgmt:catalog/contract/common-consensus-decision-making
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 9)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 10)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-39; E-1)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-044)
---

# Corporate capital spending planning: capability contract

Promises whoever needs a capital item for the corporation that the item is planned in the Management Team's own budget and decided at its level, inside the team when routine and by the board when larger; and promises everyone else that portfolio capital and corporate retained funds are never planned here. The line between routine and larger items is the one The Board chose (third open register, P-39, mgmt3-079): an item in the board-approved annual budget is routine; anything outside it, any single commitment above 5% of the annual operating budget, and any commitment longer than 12 months goes to the board. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The capital need | What the corporation needs as a capital item for itself, and its expected cost | A Management Team function or the workplace technology plan (trigger of `mgmt:journey/corporate-purchase`), through the Management Team budget steward | no | always |
| The Management Team's own budget | The budget the plan is made within | Team budget & profit-share allocation (`mgmt:capability/operating-budget-planning`) | no | always. The board-approved annual operating budget includes the corporation's own capital spending (mgmt4-044 (a)) |
| *Proposed.* The check against funding and cash | Whether funding and cash allow the item | Capital planning (`mgmt:journey/mgmt-corporate-capital-spending`, stage 2). No context-map row | no | Open |
| The line between routine and larger items | What makes an item one the team decides or one for the board: whether it is in the board-approved annual budget, whether it is a single commitment above 5% of the annual operating budget, and whether it commits the corporation for longer than 12 months | The Board's choice (third open register, P-39); the annual budget and its total from Team budget & profit-share allocation (`mgmt:capability/operating-budget-planning`) | no | always |
| The team's consensus on the item | That the team has, or has not, agreed a routine item, or agreed to put a larger item forward | Consensus decisions & escalation (`mgmt:capability/consensus-decision-making`), same domain | no | when the item is decided |
| The board's approval, brought back | What the board decided on a larger item, as the board gave it | Board of directors & advisors (external party, through an anti-corruption layer; context map, "Larger items of the corporation's own capital spending, for approval"); in the journey map, through Board reporting in Governance | no | for a larger item |
| *Proposed.* A case prepared with the help of AI | Options and their cost, binding nobody | Management Team budget steward | no | optional |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The capital spending plan | The corporation's own planned capital items and their expected cost | Team budget & profit-share allocation (Budget spend tracking) | no |
| The decision on a routine item | That the team has decided to spend, or not, on the item | Team budget & profit-share allocation; whoever stated the need | no |
| A larger item, for approval | The item and its case, put to the board | Board of directors & advisors (same row); in the journey map, through Board reporting in Governance | no |
| What the plan provides for, with the recorded capital decision | The need for a purchase for the corporation, for a decided or approved item, with the recorded decision: the team's, for a routine item; the board's, through Board reporting, for a larger item. Corporate purchasing waits for it (steward survey decision, Shared Operations 9) | Procurement (`mgmt:capability/corporate-purchasing`; graph relation). No context-map row | no |
| The matter, returned as not for this capability | That the request concerns portfolio capital, corporate retained funds or another team's funding | The requester; Capital planning is where it is taken | no |

## Preconditions

1. The Management Team has a budget of its own (graph description, "within the Management Team's own budget"; `mgmt:capability/operating-budget-planning`).
2. A capital need of the corporation's own has been stated (trigger of `mgmt:journey/mgmt-corporate-capital-spending`; "A capital item for the corporation itself is planned in the Management Team's own budget", Given).
3. For anything to pass to Procurement: the item has been decided inside the team (routine) or approved by the board (larger) ("A routine item is decided inside the team"; "A larger item goes to the board for approval").

## Guarantees

1. A capital item of the corporation's own is planned in the Management Team's own budget; it is not allocated in Capital planning and no funding envelope is set for it ("A capital item for the corporation itself is planned in the Management Team's own budget"; `mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending`, point 2).
2. A routine item is decided inside the Management Team ("A routine item is decided inside the team"; same policy, point 3).
3. A larger item is taken to the board for approval and is not decided inside the team; it is not approved until the board has approved it, and the board's approval is brought back as the board gave it ("A larger item goes to the board for approval"; same policy, point 3; `mgmt:catalog/contract/board-reporting`, guarantees 3 and 4).
4. What the plan provides for is passed on to be bought for the corporation in Procurement only for an item decided or approved at its level; the capability places no order and pays nothing ("A routine item is decided inside the team"; "A larger item goes to the board for approval"; `mgmt:catalog/policy/corporate-buying-sits-in-procurement`).
5. Portfolio capital, corporate retained funds and another team's funding are never planned here; such a request is taken to Capital planning ("Portfolio capital and corporate retained funds are not planned here"; portfolio capital policy, points 1 and 4).
6. *Proposed.* A case prepared with the help of AI decides nothing; the members judge the priorities and whether an item is taken to the board ("An AI agent prepares the case and does not decide"; graph mode and mode reason, candidates).
7. An item is routine only if it is in the board-approved annual budget, is not a single commitment above 5% of the annual operating budget, and does not commit the corporation for longer than 12 months; any other item is a larger item and goes to the board (third open register, P-39, mgmt3-079; "An item outside the approved budget, above 5% or longer than 12 months goes to the board").
8. The decision on a routine item is recorded here, and that recorded capital decision is what Corporate purchasing waits for before it buys; for a larger item, the board's approval recorded through Board reporting is ("A recorded capital decision reaches Procurement"; steward survey decision, Shared Operations 9).
9. A member with a personal stake in an item declares it and stands aside, in Decision conflict handling (`mgmt:capability/decision-conflict-handling`); anyone may raise a stake, and the stake is judged only if disputed, outside the team; the item is still decided by the team's consensus (steward survey decision, Team Management 10; second open register, Confirmation 16). What standing aside covers is raised there, not here.

## Error behaviour

Codes marked (exists) are in the team's [`errors.md`](errors.md); the others are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The Management Team has no budget of its own to plan within | `mgmt.not-ready.operating-budget-missing` (exists) | Nothing is planned | Sets the budget first, in the team's own budget journey |
| A plan or a decision is asked for and no capital need has been stated | `mgmt.not-ready.capital-need-not-stated` | Nothing is planned or decided | States the need and its expected cost |
| The request concerns portfolio capital, corporate retained funds or another team's funding | `mgmt.not-permitted.not-corporate-own-capital-spending` | Guarantee 5 | Takes it to Capital planning |
| *Proposed.* It must be known whether an item is capital or operating spending | `mgmt.undecided.capital-or-operating-spending` | Open | Stops and raises the open question (open question 2) |
| The team does not reach consensus on a routine item, or on putting a larger item forward | `mgmt.declined.consensus-not-reached` (exists) | Nothing is decided or put to the board | Keeps working on it; for a deadlock, Business Support's coaching, then the CEO or the CTO, whose answer is direction, then the board of directors if there is still no consensus (third open register, E-1) |
| A larger item was put to the board and the board has not yet decided | `mgmt.not-ready.board-decision-not-given` (exists) | Guarantee 3; nothing is passed to Procurement | Waits for the board's decision |
| The board did not approve a larger item | `mgmt.declined.board-approval-not-given` (exists) | The item is not approved; nothing is passed to Procurement | *Proposed:* Open: what the team may then do is not recorded |
| What the plan provides for is to be passed to Procurement and the item is not decided or approved at its level | `mgmt.not-ready.capital-item-not-decided` | Nothing is passed on (guarantee 4) | Takes the item to the team's decision or to the board |
| *Proposed.* The item does not fit the team's budget, or the check against funding and cash | `mgmt.undecided.capital-item-beyond-budget-or-cash` | Open | Stops and raises the open question (open question 4) |

## Rules enforced

- `mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending`: guarantees 1, 2, 3 and 5.
- `mgmt:catalog/policy/corporate-buying-sits-in-procurement`: guarantee 4.
- `pt:catalog/invariant/consensus-not-voting`, through `mgmt:catalog/contract/common-consensus-decision-making`: the team's decision in guarantees 2 and 3.

Guarantee 6 rests on the graph's mode and mode reason, which are candidates.

## Related capabilities

Edges to capabilities of `mgmt:journey/corporate-purchase` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Corporate capital spending planning | precedes | Vendor sourcing and selection (`mgmt:capability/vendor-sourcing-and-selection`) | Stage 1, confirmation of need and budget, before stage 2, choice of supplier. Mere order |
| Corporate purchasing (`mgmt:capability/corporate-purchasing`) | requires | Corporate capital spending planning | Corporate purchasing waits for a recorded capital decision; for routine spending it is this capability's (guarantee 8; steward survey decision, Shared Operations 9). Replaces the earlier `precedes` from this capability; the graph edge is for the steward |

No edge to Team spending decisions (`mgmt:capability/team-spending-decisions`), in the same stage: one decides operating spending and the other plans capital spending, and no source orders them or says they run together.

## Links

- Capability entry: [`../capabilities/corporate-capital-spending-planning.md`](../capabilities/corporate-capital-spending-planning.md)
- Specification: [`../specifications/corporate-capital-spending-planning.feature`](../specifications/corporate-capital-spending-planning.feature)
- Rules: [`../policies/portfolio-capital-apart-from-corporate-own-spending.md`](../policies/portfolio-capital-apart-from-corporate-own-spending.md), [`../policies/corporate-buying-sits-in-procurement.md`](../policies/corporate-buying-sits-in-procurement.md)
- Decisions: Management domain map, Decisions from review: "Who plans the corporation's own capital spending?"; "Where does approval of the corporation's own capital spending sit?"
- Cross-domain contracts it relies on: none exists, and none was written. The one context-map row is with an external party (the board); no row links Team budget & profit-share allocation with Governance (Board reporting), Capital planning or Procurement.

## Open questions

1. *Settled (third open register, P-39, mgmt3-079):* the line is in guarantee 7. Settled (mgmt4-044 (a)): the 5% is taken of the board-approved annual operating budget, which includes the corporation's own capital spending. Still open: whether the portfolio capital policy and the gap at stage 3 of `mgmt:journey/mgmt-corporate-capital-spending` are updated to carry the line.
2. What makes an item capital rather than operating spending, and so which of this capability and Team spending decisions takes an item at stage 1.
3. *Settled (steward survey decision, Shared Operations 9):* the recorded capital decision (here for a routine item; the board's through Board reporting for a larger one) is what Corporate purchasing waits for (guarantee 8). Whether it and the Corporate buyer's approval are one or two is for `mgmt-shared-operations`.
4. What follows when an item does not fit the team's budget or the cash forecast.
5. The route to the board: directly (context map) or through Board reporting in Governance (journey map); and what the team may do when the board does not approve.
6. No context-map rows to Capital planning or Procurement; the tool design has no event.
7. Whether the outside-buying limit Governance sets binds the corporation's own purchases; its value is not defined.
8. Whether any law or corporate document requires board approval of some spending (United States: Delaware; Canada would differ) is not in the RAG.
