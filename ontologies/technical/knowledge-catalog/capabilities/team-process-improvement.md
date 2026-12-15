---
id: tech:catalog/capability/team-process-improvement
status: accepted
steward: tech:role/work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/team-process-improvement]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - tech:catalog/capability/consensus-decision-making
  - tech:catalog/capability/team-decision-record-keeping
  - tech:catalog/capability/team-work-planning
  - tech:catalog/capability/progress-tracking
  - mgmt:catalog/capability/common-consensus-decision-making
  - mgmt:catalog/capability/service-agreement-management
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 13)
---

# Team process improvement

Measuring and improving the Technical Team's own working processes, as each team does for itself (graph description). In *Reviewing shared-service performance* (`mgmt:journey/service-performance-review`) it is where the Technical Team takes what a review of shared-service performance found into an improvement of how it works itself, at stage 4, "Agreement of improvements and improvement actions".

## Where it sits

Subdomain **Project management**, in the Technical Team's **Team Management** domain ("Planning and coordinating the team's own work, matching it to members' commitments and tracking progress", Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to **Consensus decisions & escalation** (same domain) for the "agreement of changes to how the team works". The Technical domain map's decision "Who measures and improves the company's own processes" says: "**Each team improves its own processes.** Teams share improvements with each other through kaizen and gemba walks. There is no central quality function." The walks are organized in Business Support's Team & individual coaching (decision of the same table); sharing the team's improvements sits in Cross-team improvement sharing (`tech:capability/cross-team-improvement-sharing`, also in Project management), not here.

The review itself sits with the Management Team, in Shared services management (`mgmt:capability/service-performance-review`). No context-map row links Shared services management to the Technical Team's Project management: the only Technical row with Shared services management for service agreements is on **Packaging & dissemination** ("service agreements: research, tools, methods", Technical and Management context maps). How a review's result reaches this capability is open (open question 2).

## Roles

- **Accountable:** Work coordinator (`tech:role/work-coordinator`).
- **Contributing:** Consensus facilitator (`tech:role/consensus-facilitator`), "Facilitation of the team's agreement on process changes".
- **In `mgmt:journey/service-performance-review`, stage 4:** Shared-services agreement owner (`mgmt:role/shared-services-agreement-owner`), BSS work coordinator (`bss:role/bss-work-coordinator`) and the Work coordinator. What the Management Team's role does in agreeing the Technical Team's improvements is not recorded (open question 1).
- The members who agree a change are Technical Team members; no role in the graph stands for "a member", so none is named.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**, secondary **deterministic**; provider **in-house**. Reason given there: "Measurement can be automated, but deciding what to change in how members work together is the members' own judgement." *Proposed:* the deterministic part is gathering measurements by rule; an AI agent may draft a proposed change in a session a person drives; nothing that changes how the team works is recorded without the team's agreement.

## Starts when

- In `mgmt:journey/service-performance-review`: the review against the agreement with the Management Team (stage 3) has a result that concerns a Technical Team service, and stage 4, agreement of improvements, begins (journey order). The journey's stage 2 gap says "Equivalent measurement for Technical Team services has no capability", so whether such a result exists yet is open (open question 3).
- In `tech:journey/team-process-improvement` (the capability's home journey): "A review point, a recurring problem, or a lesson from another team's walk" (journey trigger); the capability is used at stage 1 (measurement) and stage 2 (agreement of the change). A lesson brought back from a kaizen or gemba walk comes here first, and this capability puts any change to the team's consensus (Technical decisions from the steward survey, Team Management 13). In `mgmt:journey/service-performance-review`, stage 4, it is kept alongside Team work planning, which the stage adds, and it stops on the undecided measure (Team Management 6).

## Ends when

- The team has agreed a change to how it works, the change has been passed to Team decision record keeping to be recorded and to Team work planning to be put into practice (`tech:journey/team-process-improvement`, stage 3), and it is available to Cross-team improvement sharing (stage 4); or
- the team has agreed that no change is needed. *Proposed;* no source names this outcome (open question 6).

## Exceptions

Settled by a source:

- **A measurement or a draft is not a change.** "Deciding what to change in how members work together is the members' own judgement" (graph mode reason). A measurement, or a change an AI agent drafted, changes nothing in how the team works.
- **A change to how the team works is the team's own collective decision, by consensus.** The graph relates the capability to Consensus decisions & escalation for "agreement of changes to how the team works"; that subdomain is "Making the team's own collective decisions by consensus" (Technical domain map); the home journey's stage 2 uses Consensus decision-making ([Consensus decision-making](consensus-decision-making.md), whose slot files govern: [Consensus decision-making (common)](../../../management/knowledge-catalog/capabilities/common-consensus-decision-making.md)). Consensus is never a vote ([Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md), Product Team catalog; the Technical domain map mirrors the Product Team's self-management).
- **Only the Technical Team's own processes.** "Each team improves its own processes" (Technical and Management domain maps, Decisions from review). Another team's processes are improved by that team; a service agreement is agreed and changed in Shared services management ([Service agreement management](../../../management/knowledge-catalog/capabilities/service-agreement-management.md), Management catalog); the work a change needs is planned in [Team work planning](team-work-planning.md); the change is recorded in [Team decision record keeping](team-decision-record-keeping.md).
- **No central quality function, and the walks are not run here.** Technical domain map, Decisions from review; sharing goes through Cross-team improvement sharing and the walks Business Support organizes.

Not settled; each is an open question:

- Whether an improvement action agreed with the Management Team in a service performance review binds the Technical Team, or is input to the team's own consensus ("what follows from a poor review is not decided", journey stage 3 gap) (open question 1).
- How a review's result reaches Project management, and how the agreed improvement goes back for "Follow-up at the next review" (stage 6): no context-map row (open question 2).
- What the team's processes are measured by: "No measures for the team's own processes are defined" (gap, `tech:journey/team-process-improvement` stage 1) (open question 4).

## Rules it depends on

No rule in the Technical Team's catalog governs this capability, and none was written.

- "Each team improves its own processes" (Technical and Management domain maps, Decisions from review): no catalog rule entry (open question 7).
- [Consensus decision-making (common)](../../../management/knowledge-catalog/capabilities/common-consensus-decision-making.md) and [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md).
- [Retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support catalog): reaches the measurements and agreed changes the team keeps itself. No period is set for them.
- Operating model, as evidence only: "Identify gaps, overlaps, dependencies, measures and decision rights" (section "Accountability through the TMLU", process step 3).

## Used by

- `mgmt:journey/service-performance-review`, "Reviewing shared-service performance", stage 4, Agreement of improvements and improvement actions (this run).
- Other journeys in the graph, not taken through phase 5 for this capability: `tech:journey/team-process-improvement` (stages 1 and 2), `tech:journey/sandbox-isolation-breach` (stage 4, "Review of the cause and improvement"), `tech:journey/talent-practice-review` (stage 3), `tech:journey/emergency-referral-and-response` (stage 4). The specification covers what these share: a trigger is turned into a change the team agrees. Full list in [`../../domain-models/journey-map.md`](../../domain-models/journey-map.md).

## Specification

[`../specifications/team-process-improvement.feature`](../specifications/team-process-improvement.feature)

## Contract

[`../contracts/team-process-improvement.md`](../contracts/team-process-improvement.md) (draft)

## Personal data

A process measure about how the team works names no one in itself. It becomes a fact about a member if it is measured per member. Whether any measure is (open question 5) is not recorded. *Proposed:* the measures are of the team's processes, not of individual members. Any such records are the team's own, in Project management; none is stored in this repository.

## Open questions

1. **Does an improvement action agreed with the Management Team in a service performance review bind the Technical Team?** The journey's stage 4 lists the Shared-services agreement owner among the roles agreeing improvements; the Technical domain map says each team improves its own processes, and the journey's stage 3 gap says the review "enables rather than gates; what follows from a poor review is not decided". The answer changes the specification's outcome for a review finding.
2. **No context-map row** carries a service performance review's result from Shared services management to Project management, or the improvements the team agreed back for follow-up. The existing row is on Packaging & dissemination.
3. **Whether Technical Team services are measured at all** for the review: the journey's stage 2 gap says there is no capability for it. If none is, stage 4 has nothing from the review for the Technical Team.
4. **What the team's processes are measured by**: no measures are defined (home journey gap).
5. **Whether a measure may concern an individual member**, and what an AI agent may read to measure.
6. Whether "no change needed" is a recorded outcome.
7. Whether "each team improves its own processes" becomes a catalog rule, and in which team's catalog.
8. Where the measurements and agreed changes are kept, and for how long.
9. **Role question, parked:** who holds the Work coordinator role, and what the Shared-services agreement owner does at stage 4, are for the Management domain map's open questions.
