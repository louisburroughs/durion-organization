---
id: mgmt:catalog/capability/progress-tracking
status: accepted
steward: mgmt:role/management-work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/progress-tracking]
sources:
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md (Team Management, "Project management")
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/capability/team-work-planning
  - bss:catalog/capability/progress-tracking
---

# Progress tracking

Tracking progress of the Management Team's own work against its plan. In resolving a deadlock in the Management Team it is how the team sees whether the work that carries the recorded outcome out has been done.

## Where it sits

Subdomain **Project management**, in the Management Team's **Team Management** domain: "Planning and coordinating the team's own work, matching it to members' commitments and tracking progress" (domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to no other subdomain, and the Management context map has no row for Project management other than kaizen and gemba walks with the Business Support Team.

## Roles

- **Accountable:** Management Team work coordinator (`mgmt:role/management-work-coordinator`): "tracking its progress".
- **Contributing:** none recorded in the graph.
- **In `mgmt:journey/mgmt-own-deadlock`, stage 6:** Management Team work coordinator.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-autonomous**, with **deterministic** as a secondary mode; provider **in-house**. Reason given there: "Status can be gathered and reported against the plan without anyone acting on each item; members review the result."

The reason says "members review"; the mode needs a reviewing role. *Proposed:* the Management Team work coordinator reviews for the members. Which part is plain code (the secondary mode) is not recorded.

## Starts when

The Management Team has a current, approved work plan (Team work planning) and status of its planned work items is to be gathered: in this journey, once the work that carries the recorded outcome out is in the plan (`mgmt:journey/mgmt-own-deadlock`, stage 6); in the planning cycle, at "Tracking of progress" (`mgmt:journey/mgmt-work-planning-cycle`, stage 4).

## Ends when

The progress of the planned work against the plan is recorded and visible to the members and the work coordinator, and has been reviewed afterwards. For an outcome of a deadlock: the work that carries it out is shown as done, which is the journey's outcome, "the outcome is recorded and carried out".

## Exceptions

Settled by a source:

- **No action per item.** Status is gathered and reported without anyone acting on each item; members review the result afterwards (graph mode reason, candidate).
- **Tracking replans nothing.** Replanning when work slips or priorities change is Team work planning, with Consensus decision-making (`mgmt:journey/mgmt-work-planning-cycle`, stage 5); tracking shows the progress only.

Not settled; each is an open question:

- Where status is gathered from.
- What counts as work slipping, and whether tracking passes it to replanning or only shows it.
- Whether the progress the members see names who carries which work.
- Whether the CEO or the CTO who decided a deadlock is told that the outcome has been carried out.

## Rules it depends on

No rule in a catalog governs this capability, and none was written. It rests on the domain map's row for Project management. The review afterwards is the graph's candidate mode, not a rule.

## Used by

- `mgmt:journey/mgmt-own-deadlock`, "Resolving a deadlock in the Management Team", stage 6, Carrying out of the outcome.
- Also, in the graph, not taken through phase 5: `mgmt:journey/mgmt-work-planning-cycle` (stage 4, Tracking of progress) and `mgmt:journey/mgmt-sudden-unavailability-cover` (stage 3).

## Specification

[`../specifications/progress-tracking.feature`](../specifications/progress-tracking.feature)

## Contract

[`../contracts/progress-tracking.md`](../contracts/progress-tracking.md) (draft)

## Personal data

Progress may show which member did or carries which work: a fact about members, held in Project management. It holds nothing of a member's TMLU and no member's position on a deadlocked matter. Nothing is stored in this repository. Whether any law on monitoring employees' work bears on gathering status is not in the RAG (open question 6).

## Open questions

1. **Where status is gathered from**, and what an AI agent may read there about a member's work.
2. **How and how often the members review** the tracked result, and whether by consensus or through the accountable role. The reviewing role is *Proposed*.
3. **What counts as slipping**, and whether tracking passes it to replanning (`mgmt:journey/mgmt-work-planning-cycle`, stage 5) or only shows it.
4. **Who may see a member's progress**, and whether the progress shown to the members names who carries which work.
5. **Telling the decider.** Whether the CEO or the CTO who decided a deadlocked matter is told that its outcome has been carried out. No source says so; the journey ends with the outcome "carried out".
6. **Monitoring law.** Whether any law on monitoring employees' work applies (United States: federal law and the states where members work, not listed; Canada: by province). The RAG holds no source.
7. **Where and how long** the progress record is kept; no retention period is recorded.
8. **Role question, parked:** who holds the Management Team work coordinator role (Management domain map, open questions).
