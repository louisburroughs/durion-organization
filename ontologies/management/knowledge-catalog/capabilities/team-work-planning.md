---
id: mgmt:catalog/capability/team-work-planning
status: accepted
steward: mgmt:role/management-work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/team-work-planning]
sources:
  - ontologies/management/knowledge-graph/graph.yaml
  - "ontologies/management/domain-models/domain-map.md (Team Management, \"Project management\" and \"Responsibilities & TMLUs\"; Decisions from review: how the Management Team's own deadlocks are resolved; how the executives fit a team that decides by consensus; 5 December 2026, the outcome of an escalated hiring decision)"
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/capability/team-decision-recording
  - mgmt:catalog/capability/own-deadlock-handling
  - mgmt:catalog/contract/member-departure-handover
  - mgmt:catalog/contract/responsibility-deputy-cover
  - mgmt:catalog/contract/budget-spend-tracking
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 2, 3, 11)
  - "ontologies/management/domain-models/domain-map.md (Decisions from review, 7 December 2026: when the Management Team cannot reach consensus on its own matter, whether the CEO's or the CTO's answer settles it)"
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-085)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-038)
---

# Team work planning

Planning and coordinating the Management Team's own work. In resolving a deadlock in the Management Team it is where the outcome of the deadlock, once recorded, becomes planned work so that it is carried out.

## Where it sits

Subdomain **Project management**, in the Management Team's **Team Management** domain: "Planning and coordinating the team's own work, matching it to members' commitments and tracking progress" (domain map). The subdomain says where the responsibility sits; it does not act.

Allocating responsibilities among members sits next door, in **Responsibilities & TMLUs** (same domain). Management Team members have TMLUs (Coaching & Advice 13; Q-001). The plan says which work the team does and when; it allocates no responsibility.

## Roles

- **Accountable:** Management Team work coordinator (`mgmt:role/management-work-coordinator`): "planning and coordinating the Management Team's own work".
- **Contributing:** none recorded in the graph for this capability.
- **In `mgmt:journey/mgmt-own-deadlock`, stage 6:** Management Team work coordinator.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI can draft and sequence the plan from decisions and deadlines; members approve priorities before it binds them."

The members approve the team's work plan by consensus (steward survey decision, Team Management 3). The tool design names the work coordinator as the role that records the members' consensus, because the graph has no role for a member as such; the coordinator does not approve for them.

## Starts when

One of, from the journeys that use it:

- The outcome of a deadlock in the Management Team has been recorded and is to be carried out (`mgmt:journey/mgmt-own-deadlock`, stage 6, "Carrying out of the outcome", after stage 5, "Recording of the outcome").
- A planning period starts, or decisions and obligations add new work (`mgmt:journey/mgmt-work-planning-cycle`, trigger and stage 1); work slips or priorities change (same journey, stage 5).
- A member leaves or is absent and the member's open commitments are passed on for replanning (`mgmt:catalog/contract/member-departure-handover`, guarantee 2); deputies have stepped in for a suddenly unavailable member (`mgmt:catalog/contract/responsibility-deputy-cover`, guarantee 3).
- Spending drifts from the budget and plans are to be adjusted (`mgmt:catalog/contract/budget-spend-tracking`, output "The drift").
- Employment & separation, where a complaint about a member is investigated, tells the team that the member's responsibilities need cover for a time; the notice holds no complaint content (`mgmt:journey/mgmt-code-of-conduct-in-team`, stage 3; steward survey decision, Team Management 11).

## Ends when

The plan, as drafted or revised, has been approved by the members' consensus and is the team's current work plan, against which progress is tracked (`mgmt:journey/mgmt-work-planning-cycle`, outcome; graph mode reason). In this journey: the work that carries out the recorded outcome is in the team's current plan.

## Exceptions

Settled by a source:

- **A draft binds no one.** Nothing in a draft or revision binds a member until the members have approved it by consensus (graph mode reason, candidate; steward survey decision, Team Management 3).
- **What a CEO's or CTO's answer after a deadlock does depends on the subject.** On strategy and product direction the CEO's answer settles the matter, and on technical matters the CTO's; such an outcome is carried out as it stands. On people and hiring, finance and sales the answer is direction only: no work that carries it out is planned until the team itself reaches consensus. Reserved matters need both the CEO and the CTO (Management domain map, Decisions from review, 7 December 2026, steward survey Team Management 2; `mgmt:catalog/contract/own-deadlock-handling`). For a hiring decision (the choice of a candidate) no work to hand over a selected candidate is planned on the direction alone; on opening a vacancy the answer binds (L-29, L-29a).
- **During an open complaint the team plans from a cover notice only.** Before planning work around a member about whom a complaint is being investigated, the team is told only that the member's responsibilities need cover for a time, with no complaint content (steward survey decision, Team Management 11).
- **The plan allocates no responsibility.** Allocation and reallocation sit in Responsibilities & TMLUs (domain map).
- **Planning decides nothing.** The plan carries out what the team decided; it does not make, change or reopen a decision (team decision recording, guarantee 5, which holds the same of recording).

Not settled; each is an open question:

- *Settled (The Board, 9 December 2026, open register mgmt-085):* which matters fall under which subject is the classification in [Own-deadlock handling](own-deadlock-handling.md); a matter that fits no subject, or two, is direction only. What is left open is only an outcome whose subject the record does not show (`mgmt.undecided.executive-outcome-carrying-out`, narrowed by mgmt-038): nothing is planned on it until the subject is known.
- How work that carries out an outcome is planned when the work sits in another domain.
- The planning period and its cadence.

## Rules it depends on

No new rule is written for this capability.

- Management domain map, Decisions from review, "How are the Management Team's own deadlocks resolved?" and "How do the executives fit a Management Team that decides by consensus?": which outcomes reach this capability. No catalog entry states them as a policy.
- Management domain map, Decisions from review, 5 December 2026 (the outcome of an escalation on a hiring decision is direction): the second exception.
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft; extended to the Management Team by its domain map): a draft plan is not approved by a vote. How the members approve is open (open question 2).

## Used by

- `mgmt:journey/mgmt-own-deadlock`, "Resolving a deadlock in the Management Team", stage 6, Carrying out of the outcome.
- Also, in the graph, not taken through phase 5: `mgmt:journey/mgmt-work-planning-cycle` (stages 1 and 5), `mgmt:journey/mgmt-consensus-decision` (stage 5), `mgmt:journey/mgmt-member-departure-handover` (stage 5), `mgmt:journey/mgmt-member-long-absence-cover` (stage 3), `mgmt:journey/mgmt-sudden-unavailability-cover` (stage 3), `mgmt:journey/mgmt-process-improvement` (stage 3), `mgmt:journey/mgmt-operating-budget-cycle` (stage 1), `mgmt:journey/mgmt-code-of-conduct-in-team` (stage 3).

## Specification

[`../specifications/team-work-planning.feature`](../specifications/team-work-planning.feature)

## Contract

[`../contracts/team-work-planning.md`](../contracts/team-work-planning.md) (draft)

## Personal data

Which member is planned to do which work is a fact about members, held in Project management. The plan holds nothing of the content of a TMLU, no reason for an absence and no member's position on a deadlocked matter. A planned outcome may concern people (for example a hiring decision); what the plan may hold then is open. Nothing is stored in this repository.

## Open questions

1. *Partly settled (Management domain map, Decisions from review, 7 December 2026; steward survey Team Management 2):* a CEO's answer on strategy and product direction and a CTO's answer on technical matters settle the matter and are carried out as they stand; on people and hiring, finance and sales the answer is direction and the team must reach consensus before work is planned; reserved matters need both. Settled (mgmt-085). Still open: how a settling outcome is recorded (team decision recording, open question 1).
2. *Settled (steward survey decision, Team Management 3):* the members approve their plan by consensus.
3. **Work in another domain.** A deadlocked matter may belong to another domain of the Management Team (the journey comes, among others, from Strategy & Governance's corporate strategy cycle). Whether its carrying out is planned here as the team's own work, or handed to that domain, is not recorded, and no context-map row carries it. The survey's question on it (Team Management 2) was answered by The Board on what the answer does, not on where its work is planned.
4. **The planning period**: no source gives a length or a cadence.
5. **Planning and matching.** The planning cycle plans (stage 1), then matches work to commitments (stage 2, Commitment matching); stage 6 here names no matching. Whether the outcome's work is matched to members before it is in the current plan is not recorded.6. **What reaches the plan from a recorded decision**: the whole record or only the work it implies (team decision recording, open question 10).
7. **Role question, parked:** who holds the Management Team work coordinator role, and whether it rotates (Management domain map, open questions).
