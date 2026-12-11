---
id: mgmt:catalog/capability/team-spending-decisions
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/team-spending-decisions]
sources:
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md (Team Management, Team budget & profit-share allocation; Finance & Investor Relations, Capital planning; Decisions from review, "Who plans the corporation's own capital spending?" and "Where does approval of the corporation's own capital spending sit?")
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending
  - mgmt:catalog/policy/spend-reported-back-to-each-team
  - mgmt:catalog/capability/operating-budget-planning
  - mgmt:catalog/capability/consensus-decision-making
  - mgmt:catalog/capability/capital-allocation
  - mgmt:catalog/capability/corporate-purchasing
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 17)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-07, mgmt4-037)
---

# Team spending decisions

Deciding what the Management Team spends its own operating budget on, as distinct from corporate retained funds, which belong to Capital planning.

**Proposal.** The capability is in the graph as a candidate (`basis: proposal`) and is not agreed.

## Where it sits

Team budget & profit-share allocation subdomain (`mgmt:subdomain/team-budget`), Team Management domain, Management Team: the team's own self-management, not its reserved authority over other teams' money. (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to Team purchase payment (Payables): payment of the team's own purchases made within its limits (fifth open register mgmt5-005 and X13, option A; the graph relation is still to be changed, it reads "Procurement: buying, for the corporation, of what the team decides to purchase"). The Management Team's own team purchase is recorded here and paid through [Team purchase payment](team-purchase-payment.md), as every team's own purchase; [Corporate purchasing](corporate-purchasing.md) does not record it. Above the P-31 limit it goes to [Above-limit purchase decision](above-limit-purchase-decision.md) (P-05).

What it is not, from the domain map:

- **Not other teams' budgets or funding.** Capital allocation and funding envelopes for the portfolio sit in Capital planning.
- **Not corporate retained funds.** They belong to Capital planning.
- **Not the corporation's own capital spending.** That is planned in the same subdomain, in corporate capital spending planning (`mgmt:capability/corporate-capital-spending-planning`, no catalog entry yet), where routine spending is decided inside the team and larger items go to the board. That split by size is recorded for capital spending only; it is not recorded for the operating budget.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Management Team budget steward (`mgmt:role/management-budget-steward`).
- Contributing: Management Team consensus facilitator (`mgmt:role/management-consensus-facilitator`), "Facilitation of the team's consensus on spending".
- The members of the Management Team decide; the graph has no role for a team member as such.

## How it is done

Candidate. Mode: AI-assisted, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: "Routine items within set limits can follow rules, but choosing what to spend on is the team's accountable judgement." The short list of P-07 now says which items need no collective decision (open question 1).

## Starts when

A member identifies something the Management Team needs to buy or pay for from its own budget (trigger of `mgmt:journey/mgmt-team-spending`, candidate).

## Ends when

The team has decided whether to spend on the item from its operating budget. Where the decision is to buy, the team's own purchase, made within its limits, is paid through Team purchase payment in Payables, and the report of the spend against the budget follows there (fifth open register mgmt5-005) (`mgmt:journey/mgmt-team-spending`, stages 2 to 4).

## Exceptions

Settled by the sources:

- **Money that is not the team's operating budget.** A request to spend corporate retained funds, or to fund a product or another team, is not decided here: it belongs to Capital planning (domain map; [portfolio capital policy](../policies/portfolio-capital-apart-from-corporate-own-spending.md), points 1 and 4).
- **A Product Team's own purchase.** It is not decided here and not placed in Procurement; a Product Team buys for itself within its limits ([corporate buying policy](../policies/corporate-buying-sits-in-procurement.md), point 2).
- **No consensus.** A spending matter the team takes as a collective decision and cannot agree is not a decision of the team; the route for the Management Team's own deadlocks applies (domain map, Decisions from review, "How are the Management Team's own deadlocks resolved?").

Open:

- The item does not fit what is left of the operating budget.
- A member has a personal stake in the item.

Settled: which items need no collective decision (fourth open register P-07; open question 1).

## Rules it depends on

- [Buying for the corporation sits in Procurement and is paid through Payables](../policies/corporate-buying-sits-in-procurement.md) (Management Team, draft): purchases for the corporation are bought in Procurement. The Management Team's own team purchase is not one of them: it is paid through Team purchase payment (fifth open register mgmt5-005).
- [Portfolio capital is planned apart from the corporation's own capital spending](../policies/portfolio-capital-apart-from-corporate-own-spending.md) (Management Team, draft): what this capability may not decide.
- [Spend is reported back to each team against its budget](../policies/spend-reported-back-to-each-team.md) (Management Team, draft): how the team later sees the spend; the policy notes that no context-map row carries the report to the Management Team's own budget.
- [Consensus, not voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft), through the Management Team's [consensus decision-making](consensus-decision-making.md).

## Used by

- `pt:journey/budget-revision`, "Revising the budget for an unplanned need", stage 4, Request for additional funding from the Management Team. The journey records the gap: "Whether mgmt:capability/team-spending-decisions applies to Product Teams is unconfirmed." Decided that it does not: the stage uses only capital allocation (steward survey decision, Team Management 17); the graph is still to be changed.
- `mgmt:journey/mgmt-team-spending`, "Spending the Management Team's operating budget", stage 1, Decision on the spending.
- `mgmt:journey/corporate-purchase`, stage 1; `mgmt:journey/vendor-renewal`, stage 3; `mgmt:journey/mgmt-profit-share-allocation`, stage 4.
- `bss:journey/over-limit-purchase-advice`, stage 3.

Only the first has been taken through this run. All are candidates.

## Specification

[`../specifications/team-spending-decisions.feature`](../specifications/team-spending-decisions.feature)

## Contract

[`../contracts/team-spending-decisions.md`](../contracts/team-spending-decisions.md) (draft)

## Personal data

None expected: a spending decision is about an item and its cost. A reimbursement to a member is handled in Payables, not here.

## Open questions

1. *Settled (The Board, fourth open register P-07, mgmt4-067, 11 December 2026; draft):* an item needs no collective decision if it is in a line of the board-approved operating budget the team already agreed, and is (1) a renewal of an agreed commitment on unchanged or cheaper terms, (2) an expense under the corporation's published rules, or (3) a single item at or below a dollar figure set when the first operating budget is approved (The Board, fifth open register P-07, mgmt5-047, 11 December 2026: the 0.5% is dropped; until that budget is approved there is no figure, so no item is on the short list under (3)); and no member declared a personal stake, and it commits no money for over 12 months. The budget steward records it. Every other item is the team's consensus (contract guarantee 8). An item wrongly treated as on the short list raises `mgmt.not-permitted.item-not-on-short-list` (fifth open register mgmt5-037). *Settled (fourth open register mgmt4-037):* P-31's team limits do not bind purchases for the corporation, which P-39 governs; a purchase the Management Team makes as a team from its own team budget is bound by P-31, as for every team (P-05) (contract guarantee 9).
2. *Settled (steward survey decision, Team Management 17):* `pt:journey/budget-revision` stage 4 stops using this capability and uses only [capital allocation](capital-allocation.md) in Capital planning. Still open there: how a team asks for a change between planning rounds. The graph change needs agreement from `pt-finance` and `mgmt-finance-investor-relations`.
3. **An item beyond the budget.** For a hire, a recorded decision says the vacancy cannot be opened until the hire fits the existing budget. No decision says the same for other spending.
4. **One confirmation or two.** [Corporate purchasing](corporate-purchasing.md) lists "that the need and budget are confirmed" as an open input from this subdomain, and asks whether it and the Corporate buyer's approval are one approval or two. Needs agreement from `mgmt-shared-operations`.
5. *Settled (fifth open register mgmt5-005, X13):* the team's own purchases go to Team purchase payment (Payables), not to Procurement; the row to Procurement stays for corporate capital spending only (Corporate capital spending planning). Still open: no context-map row links Team budget & profit-share allocation with Payables for the team's own purchases (listed for the cartographer).
6. **Other uses of the profit share.** `mgmt:journey/mgmt-profit-share-allocation`, stage 4, sends allocations to uses other than payments to members through this capability; the description speaks of the operating budget only.
7. **Personal stake.** How the conflict-of-interest rule set in Governance applies to a spending item is not recorded.
8. **Role question, parked:** who holds the budget steward role (Management domain map, open question 7).
