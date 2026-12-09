---
id: pt:catalog/capability/trade-off-reporting
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/trade-off-reporting]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md (Management, "Project management")
  - ontologies/product-team/domain-models/context-map.md (Project management to Consensus decisions & escalation, "progress & trade-offs")
  - ontologies/product-team/domain-models/journey-map.md
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/consensus-decision-making
  - pt:catalog/contract/commitment-and-capacity-matching
  - pt:catalog/contract/operating-budget-planning
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 9)
---

# Trade-off reporting

Setting out progress and trade-offs in scope, time and capacity for the team to decide on by consensus.

The report informs; it decides nothing. The team manages its own projects and there is no project manager role above it (domain map), so a trade-off is settled only by the team's own consensus decision.

## Where it sits

Subdomain **Project management**, in the Product Team's **Management** domain (the team's own self-management, not the Management Team): "tracking progress and trade-offs for the team's decisions" (domain map). A subdomain says where the responsibility sits; it does not act.

The graph relates the capability to Consensus decisions & escalation, in the same domain: "destination of progress and trade-offs". The context map carries it: "Project management | Consensus decisions & escalation | progress & trade-offs | Progress and trade-offs inform collective decisions".

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Work coordinator (`pt:role/work-coordinator`).
- **Contributing:** Consensus facilitator (`pt:role/consensus-facilitator`; "Placement of the trade-offs on the team's decision agenda"); Team finance steward (`pt:role/team-finance-steward`; "Budget effect of the trade-offs").

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI can set out options and consequences; a member checks each report is fair and complete before the team decides on it."

## Starts when

A trade-off in scope, time or capacity is before the team, from the journeys that use it:

- A trade-off in scope, time or capacity calls for the team's decision. A budget revision no longer starts it (steward survey, Finance 9).
- Planned work has been matched and tracked and trade-offs remain (`pt:journey/work-planning-cycle`, stage 5); a member's long absence changes planned work (`pt:journey/long-absence-cover`, stage 3); a mandatory change must be planned against other commitments; binding decisions in an emergency must be fitted into planned work; reliability work competes with other work (journeys not taken through phase 5 yet).

## Ends when

A report the Work coordinator has checked as fair and complete and approved is before the team for its consensus decision (`pt:journey/work-planning-cycle`, outcome: "decides trade-offs by consensus"); or the draft was declined and does not stand.

## Exceptions

Settled by a source:

- **The report decides nothing.** A trade-off is a decision of the team only by consensus ([consensus, never voting](../invariants/consensus-not-voting.md); context map: trade-offs "inform collective decisions").
- **A draft is not the report.** A member checks each report is fair and complete before the team decides on it (graph mode reason, a candidate).
- **It changes no plan, roadmap, budget, TMLU or allocation.** Each sits elsewhere: Work planning, Roadmap prioritization, Operating budget planning, Responsibilities & TMLUs.
- **The budget effect is the Team finance steward's contribution** (graph), not a figure the report sets.

Not settled; each is an open question:

- What a report must contain, and what "fair and complete" is checked against.
- What a member's capacity is and where it is read from.
- How the budget effect reaches the report: no context-map row links Project management and Team budget & P&L.
- A trade-off the team cannot agree on.

## Rules it depends on

- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team, draft).
- [The team keeps its own TMLU records](../policies/team-keeps-its-own-tmlu-records.md) (Product Team, draft): a report that speaks of capacity carries no content of a member's TMLU.
- No rule states what a report contains; none was written (open question 1).

## Used by

- `pt:journey/budget-revision`, "Revising the budget for an unplanned need", stage 3, Decision on reprioritization within the budget: an old position. The capability leaves that journey; Budget tracking makes a shortfall known and a revised draft budget goes to the team's consensus (steward survey, Finance 9, 7 December 2026; the graph change is listed for the steward).
- Not taken through phase 5 yet: `pt:journey/work-planning-cycle` (stage 5), `pt:journey/long-absence-cover` (3), `pt:journey/emergency-referral` (3), `pt:journey/mandatory-change-delivery` (3), `pt:journey/mandatory-change-implementation` (2), `pt:journey/reliability-review` (5).

## Specification

[`../specifications/trade-off-reporting.feature`](../specifications/trade-off-reporting.feature)

## Contract

[`../contracts/trade-off-reporting.md`](../contracts/trade-off-reporting.md) (draft)

## Personal data

A report speaks of work, scope, time and capacity. Where it names a member's capacity or commitments it holds personal data, kept in the team's own records in Project management; it never copies the content of a TMLU. None is stored in this repository.

## Open questions

1. **What a trade-off report must contain**, and what the Work coordinator checks "fair and complete" against. Not recorded.
2. **Capacity.** No source says what a member's capacity is, how it is measured or where it is read from (the same point as Commitment and capacity matching, open question 2).
3. **The budget effect.** The Team finance steward contributes it (graph); the report has left `pt:journey/budget-revision` (Finance 9), and no context-map row links Project management with Team budget & P&L, so how the need, its cost and the variance reach the report is not recorded.
4. **Who approves.** The mode reason says "a member checks"; the approver written here is the capability's candidate owner, the Work coordinator. Whether any member may check is open.
5. **A trade-off the team cannot agree on.** The route decided on 5 December 2026 covers hiring decisions only.
6. **Progress back to the Management Team** for mandatory cross-team changes (context map: "progress back") is Progress tracking's or this capability's; not recorded which.
7. **Role question, parked:** who holds the Work coordinator role.
