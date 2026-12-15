---
id: bss:catalog/capability/team-work-planning
status: accepted
steward: bss:role/bss-work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/team-work-planning]
sources:
  - ontologies/business-support/domain-models/domain-map.md (Team Management, "Project management"; Service Management)
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/capability/team-capacity-planning
  - bss:catalog/contract/tmlu-negotiation
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 7)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 8)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 10)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-001)
---

# Team work planning

Planning and coordinating the Business Support Team's own work. In the journey *Onboarding a new Business Support Team member* it is where the new member is included in the team's work plan.

## Where it sits

Subdomain **Project management**, in the Business Support Team's **Team Management** domain ("Planning and coordinating the team's own work, matching it to members' commitments and tracking progress", domain map). A subdomain says where the responsibility sits; it does not act.

The graph relates the capability to no other subdomain. No context-map row brings work items or demand into Project management, although the journeys bring work items and demand in from Service Management (open question 1).

## Roles

- **Accountable:** Business Support work coordinator (`bss:role/bss-work-coordinator`).
- **Contributing:** none recorded in the graph.
- **In `bss:journey/new-member-onboarding`, stage 6:** Business Support work coordinator.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI can draft and maintain the plan from service demand and commitments; the team approves it."

The reason says "the team approves": the work plan binds the team, so the team agrees it by consensus; the Business Support work coordinator drafts it and confirms that the record matches what the team agreed (steward survey, Team Management 4, 7 December 2026). Work is planned first and then matched to members' commitments (steward survey, Team Management 8).

## Starts when

One of, from the journeys that use it:

- A planning period starts, or new work arrives that changes the plan (`bss:journey/team-work-planning-cycle`, trigger and stage 2); work and commitments diverge (same journey, stage 5).
- A new member has first responsibilities and a first TMLU and is to be included in the plan (`bss:journey/new-member-onboarding`, stage 6).
- A member leaves or is on long absence, responsibilities are reallocated, or cover is to be built (`bss:journey/member-resignation`, stage 3; `bss:journey/member-departure-other-separation`, stage 2; `bss:journey/long-absence-cover`, stage 3; `bss:journey/responsibility-reallocation`, stage 4; `bss:journey/key-person-cover-planning`, stage 3).
- Work is to be scheduled for a service request, a complaint remedy, a review of the method library, a process change, or because spending diverges from the budget (`bss:journey/service-request-fulfilment`, stage 4; `bss:journey/service-complaint-resolution`, stage 3; `bss:journey/method-library-review`, stage 3; `bss:journey/team-process-improvement`, stage 3; `bss:journey/operating-budget-cycle`, stage 5; `mgmt:journey/service-performance-review`, stage 4).

## Ends when

The plan, as drafted or revised, has been agreed by the team's consensus and is the team's current work plan, against which progress is tracked (`bss:journey/team-work-planning-cycle`, outcome and stage 4). In onboarding: the plan includes the new member (`bss:journey/new-member-onboarding`, stage 6).

## Exceptions

Settled by a source:

- **A draft is not the plan.** Nothing takes effect until the team has agreed it by consensus (graph mode; steward survey, Team Management 4).
- **The plan allocates no responsibility and changes no TMLU.** Allocation sits in Responsibilities & TMLUs; where work and commitments diverge the divergence is only shown, and any member may raise a missed commitment in TMLU review, not a change made by the plan (`bss:journey/team-work-planning-cycle`, stage 5; steward survey, Team Management 7).
- **Spending diverges from the operating budget.** The work plan is adjusted under the team's usual planning agreement (consensus); a change to the operating budget itself is agreed by the team's consensus in Team budget & profit-share allocation, not made by the plan (steward survey, Team Management 10).
- **Teams are not charged for the work planned for them.** Business Support is funded by an agreed percentage of total company profits (domain map, Service Management).
- **The plan does not administer a leave.** In a long absence the team replans; the leave sits in Payroll & benefits (domain map, Decisions from review).

Not settled; each is an open question:

- The length of a planning period.
- What the plan holds about a member beyond the work assigned.
- How notice of a leave or absence reaches work planning.

## Rules it depends on

No rule in a catalog governs this capability, and none was written. It rests on the domain map's row for Project management. The team's consensus before effect rests on the steward survey, Team Management 4, not on a catalog rule.

## Used by

- `bss:journey/new-member-onboarding`, "Onboarding a new Business Support Team member", stage 6, Inclusion of the member in the team's work plan.
- Not taken through phase 5 yet: `bss:journey/team-work-planning-cycle` (stages 2 and 5), `bss:journey/service-request-fulfilment` (4), `bss:journey/service-complaint-resolution` (3), `bss:journey/method-library-review` (3), `bss:journey/member-resignation` (3), `bss:journey/member-departure-other-separation` (2), `bss:journey/long-absence-cover` (3), `bss:journey/key-person-cover-planning` (3), `bss:journey/responsibility-reallocation` (4), `bss:journey/operating-budget-cycle` (5), `bss:journey/team-process-improvement` (3), `mgmt:journey/service-performance-review` (4).

## Specification

[`../specifications/team-work-planning.feature`](../specifications/team-work-planning.feature)

## Contract

[`../contracts/team-work-planning.md`](../contracts/team-work-planning.md) (draft)

## Personal data

Which member is planned to do which work is a fact about members, held in Project management. The plan holds nothing of the content of a TMLU and no reason for an absence. None is stored in this repository.

## Open questions

1. **No context-map row brings work items or demand into Project management** from Service Management (service request intake, usage and demand reporting), though `bss:journey/team-work-planning-cycle`, stage 1, uses them.
2. Settled; no longer open: the team agrees its plan by consensus, and the work coordinator drafts it and confirms the record (steward survey, Team Management 4, 7 December 2026).
3. **The planning period**: no source gives a length or a cadence.
4. Settled; no longer open: work is planned first, then matched to commitments, in the onboarding journey's stage 6 as in the planning cycle (steward survey, Team Management 8, 7 December 2026).
5. **What the plan may hold about a member**, and whether an AI agent drafting it may read the members' commitments (see TMLU record keeping, open question on what Project management reads).
6. **How knowledge transfer for cover is planned** (`bss:journey/key-person-cover-planning`, stage 3, gap).
7. **Role question, parked:** who holds the Business Support work coordinator role is a role question for the Management domain map's open questions.
