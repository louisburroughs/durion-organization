---
id: mgmt:catalog/capability/corporate-capital-spending-planning
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/corporate-capital-spending-planning]
sources:
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/role-map.md
  - mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/capability/team-spending-decisions
  - mgmt:catalog/capability/board-reporting
  - mgmt:catalog/capability/corporate-purchasing
  - mgmt:catalog/capability/capital-allocation
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 9)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-39; E-1)
---

# Corporate capital spending planning

Planning the corporation's own capital spending within the Management Team's own budget, deciding routine spending inside the team and taking larger items to the board, apart from the portfolio capital allocated in Capital planning.

## Where it sits

Subdomain **Team budget & profit-share allocation** (`mgmt:subdomain/team-budget`), in the Management Team's **Team Management** domain: the corporation's own capital spending is planned here "like any team's budget" (Management domain map, Decisions from review, "Who plans the corporation's own capital spending?"). A subdomain says where the responsibility sits; it does not act.

The graph relates the capability to two other subdomains:

- **Capital planning** (Finance & Investor Relations): "capital allocation and funding envelopes for the portfolio, and cash flow and treasury". No context-map row links the two subdomains (Open questions, 5).
- **Procurement** (Shared Operations): "buying, for the corporation, of what the plan provides for". No context-map row either.

The board connects as an external party: "Larger items of the corporation's own capital spending, for approval" (Management context map, External parties, Board of directors & advisors and Team budget & profit-share allocation; two-way).

What it is not:

- **Not portfolio capital and not corporate retained funds.** Both belong to Capital planning ([portfolio capital policy](../policies/portfolio-capital-apart-from-corporate-own-spending.md), points 1 and 4).
- **Not the team's operating spending.** That is [Team spending decisions](team-spending-decisions.md), same subdomain; the split by size is recorded for capital spending only.
- **Not buying.** What the plan provides for is bought in Procurement ([corporate buying policy](../policies/corporate-buying-sits-in-procurement.md)).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Management Team budget steward (`mgmt:role/management-budget-steward`).
- **Contributing:** Management Team consensus facilitator (`mgmt:role/management-consensus-facilitator`), "Facilitation of the team's decision on routine items and on items for the board"; Board member (`mgmt:role/board-member`), "Approval by the board as a group of the corporation's larger capital items".
- The members of the Management Team decide routine items; the graph has no role for a team member as such.

## How it is done

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "AI can prepare cases and compare options, but members judge priorities and take larger items to the board."

## Starts when

The corporation needs a capital item for itself, not portfolio capital (trigger of `mgmt:journey/mgmt-corporate-capital-spending`). In `mgmt:journey/corporate-purchase` that is stage 1, "Confirmation of need and budget", when a Management Team function or the workplace technology plan needs something bought for the corporation and the item is capital spending.

What makes an item "capital" rather than operating spending is not recorded (Open questions, 2).

## Ends when

The item is in the corporation's capital spending plan and is decided at its level: a routine item by the team, a larger item by the board's approval, brought back as the board gave it. What the plan provides for then passes to Procurement to be bought (`mgmt:journey/mgmt-corporate-capital-spending`, stages 3 to 5). Tracking spend against the plan is [Budget spend tracking](budget-spend-tracking.md), a separate capability.

## Exceptions

Settled by a source:

- **A larger item is not decided inside the team.** It goes to the board (domain map, Decisions from review, "Where does approval of the corporation's own capital spending sit?").
- **A larger item the board has not approved is not approved.** The board's approval comes back as the board gave it, never as an approval it has not given ([Board reporting](board-reporting.md) contract, guarantees 3 and 4).
- **Portfolio capital, retained funds, another team's funding.** Not planned here; taken to Capital planning (portfolio capital policy).
- **No consensus on a routine item.** It is not a decision of the team; the route for the Management Team's own deadlocks applies ([Own-deadlock handling](own-deadlock-handling.md)): Business Support's coaching, then the CEO or the CTO, whose answer is direction, then the board of directors if there is still no consensus (third open register, E-1).
- **Routine or larger.** An item is routine only if it is in the board-approved annual budget, is not a single commitment above 5% of the annual operating budget, and does not commit the corporation for longer than 12 months; anything else goes to the board (third open register, P-39, mgmt3-079).

Not settled; each is an open question:

- Whether the annual operating budget the 5% is taken of includes the corporation's own capital spending.
- The item does not fit the team's budget, or the cash forecast.
- The board does not approve a larger item: what the team may then do.
- A member has a personal stake in the item.

## Rules it depends on

No new rule is written.

- [Portfolio capital is planned apart from the corporation's own capital spending](../policies/portfolio-capital-apart-from-corporate-own-spending.md) (Management Team, draft): points 2 and 3 state where this planning sits and the split by size.
- [Buying for the corporation sits in Procurement and is paid through Payables](../policies/corporate-buying-sits-in-procurement.md) (Management Team, draft).
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft), through the Management Team's [Consensus decision-making](consensus-decision-making.md), for routine items.

## Used by

- `mgmt:journey/corporate-purchase`, "Buying for the corporation", stage 1, Confirmation of need and budget.
- `mgmt:journey/mgmt-corporate-capital-spending`, "Planning and approving the corporation's own capital spending", stages 1 (planning) and 3 (decision inside the team for routine items).
- `mgmt:journey/workplace-technology-planning-cycle`, stage 4.
- `mgmt:journey/board-reporting-cycle`, stage 2.

Only the first has been taken through this run. All are candidates.

## Specification

[`../specifications/corporate-capital-spending-planning.feature`](../specifications/corporate-capital-spending-planning.feature)

## Contract

[`../contracts/corporate-capital-spending-planning.md`](../contracts/corporate-capital-spending-planning.md) (draft)

## Personal data

None expected: the plan is about items and their cost.

## Open questions

1. **Routine or larger.** *Settled (third open register, P-39, mgmt3-079):* see Exceptions. Still open: whether the 5% is taken of an operating budget that includes capital spending (open question 2), and whether the portfolio capital policy and the gap at stage 3 of `mgmt:journey/mgmt-corporate-capital-spending` are updated to carry the line (for `mgmt-finance-investor-relations` and the steward).
2. **Capital or operating.** No source says what makes spending "capital"; the same stage of `mgmt:journey/corporate-purchase` uses Team spending decisions for the operating budget. Whether that follows an accounting rule is a question for Accounting & financial reporting; needs agreement from `mgmt-finance-investor-relations`.
3. **"Confirmation of need and budget".** *Settled (steward survey decision, Shared Operations 9):* Corporate purchasing waits for a recorded capital decision, this capability's for a routine item and the board's, through Board reporting, for a larger one; the recorded decision goes to Procurement with what the plan provides for. Whether it and the Corporate buyer's approval are one or two is for `mgmt-shared-operations`.
4. **The route to the board.** The context map links the board to this subdomain directly; `mgmt:journey/mgmt-corporate-capital-spending`, stage 4, takes larger items through Board reporting (Governance). No context-map row links this subdomain with Governance for it. How a larger item is put between board meetings is open in Board reporting.
5. **No rows** to Capital planning (the check against funding and cash, stage 2 of that journey) or to Procurement (what the plan provides for). Both cross a domain boundary; no cross-domain contract was written.
6. **Does not fit.** What follows when an item does not fit the team's budget or the cash forecast is not recorded; and whether the corporation's own capital spending is a part of the team's operating budget or a plan beside it ("within the Management Team's own budget", graph description).
7. **The outside-buying limit** Governance sets is not defined (gap at stage 1 of `mgmt:journey/corporate-purchase`); whether it binds the corporation's own purchases is not recorded.
8. **How often the plan is made**, and whether it is a yearly plan with items added between rounds, is not recorded.
9. **Law.** Whether corporate law or the corporation's own documents require board approval of some spending (United States: Delaware for the entity; Canada would differ) is not in the RAG. No law is stated here.
10. **Role question, parked:** who holds the budget steward role (Management domain map, open question 7).
