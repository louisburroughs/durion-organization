---
id: bss:catalog/capability/team-process-improvement
status: accepted
steward: bss:role/bss-work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/team-process-improvement]
sources:
  - ontologies/business-support/domain-models/domain-map.md (Team Management, "Project management"; Decisions from review, "Who measures and improves the company's own processes, and is there a company-wide quality system?")
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md (Reviewing shared-service performance)
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/knowledge-graph/graph.yaml
  - bss:catalog/capability/consensus-decision-making
  - bss:catalog/capability/team-work-planning
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 14)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 9)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 10)
---

# Team process improvement

Measuring and improving the Business Support Team's own working processes, with the team itself deciding and carrying out the changes (graph description). In the journey *Reviewing shared-service performance* it is where the Business Support Team takes up the improvements a review of its services points to (stage 4, "Agreement of improvements and improvement actions").

## Where it sits

Subdomain **Project management**, in the Business Support Team's **Team Management** domain ("Planning and coordinating the team's own work, matching it to members' commitments and tracking progress", domain map). A subdomain says where the responsibility sits; it does not act.

The graph relates the capability to two other subdomains: **Service usage & demand reporting** ("source of service usage and demand figures that show where a process needs improving") and **Consensus decisions & escalation** ("consensus decision on which process changes the team adopts"). Project management has context-map rows for walks (with Team & individual coaching, both ways) and for the quarterly risk report; none carries either of these two relations (open question 1).

Each team improves its own processes, teams share improvements through kaizen and gemba walks, and there is no central quality function (domain map, Decisions from review; the same row is in all four teams' domain maps). The walks are organized in Coaching & Advice, Team & individual coaching (same table).

## Roles

- **Accountable:** Business Support work coordinator (`bss:role/bss-work-coordinator`).
- **Contributing:** Business Support consensus steward (`bss:role/bss-consensus-steward`): "Convening of the consensus decision on which process changes the team adopts".
- **In `mgmt:journey/service-performance-review`, stage 4:** the Management Team's Shared services agreement owner (`mgmt:role/shared-services-agreement-owner`), the Business Support work coordinator and the Technical Team's work coordinator (`tech:role/work-coordinator`). What the Shared services agreement owner's part is in a change to Business Support's own processes is not recorded (open question 2).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**, secondary **deterministic**; provider **in-house**. Reason given there: "Measurement can be automatic, but the team itself decides and carries out the changes to how it works." *Proposed:* measurement is read by rule; AI may help a person draft a proposed change; no AI agent adopts or records a change on its own.

## Starts when

One of, from the journeys that use it:

- Usage, demand, satisfaction or delivery figures show a process that needs improving, or a kaizen or gemba walk is held (`bss:journey/team-process-improvement`, trigger and stage 1).
- A review of Business Support's services against their agreements and published service levels has been held with the Management Team (`mgmt:journey/service-performance-review`, stage 3 before stage 4).
- Satisfaction results have been consolidated and the services are to be improved (`bss:journey/service-satisfaction-feedback`, stage 3).
- Improvements are collected for the team to offer, as in use, through Cross-team improvement sharing (`bss:journey/kaizen-gemba-walk`, stage 1). A walk is optional and reads nothing from here directly (steward survey, Coaching & Advice 9 and 10).

## Ends when

The team has adopted a process change by consensus and carried it out, and it is available to share with the other teams (`bss:journey/team-process-improvement`, outcome). Or the team has not adopted the proposed change, and its way of working stays as it was.

## Exceptions

Settled by a source:

- **The team decides.** A process change is adopted only by the team's own consensus (graph description and edge to Consensus decisions & escalation; `pt:catalog/invariant/consensus-not-voting`, as the Business Support contract for consensus applies it). A proposal, a measurement or a draft made with AI help changes nothing.
- **No central quality function.** No other function decides or approves the team's process changes (domain map, Decisions from review).
- **A process change is not a change to a service agreement or a published service level.** Agreements sit in the Management Team's Service agreement management; service levels in Service catalog & service levels (domain maps; graph).
- **Teams are not charged.** Business Support is funded by an agreed percentage of total company profits (domain map, Scope decisions); usage figures are never a basis for charging (`bss:catalog/policy/usage-is-not-a-basis-for-charging`).
- **An improvement action agreed in a service performance review does not bind the team on its own.** Adopting a process change binds the team, so it is agreed by the team's consensus; an action agreed with the Management Team at stage 4 is put to the team as a proposal (steward survey, Team Management 4, 7 December 2026).
- **What a walk may show.** A process change shown to other teams at a kaizen and gemba walk shows only the process: no coaching or conflict-coaching content, and nothing that identifies a member unless that member agrees (steward survey, Team Management 14, 7 December 2026).
- **Only what the team offers reaches a walk.** A change reaches a walk only when the team offers it through Cross-team improvement sharing, saying it is in use; "in use" is part of the offer, not a separate record, and a walk is optional (steward survey, Coaching & Advice 9 and 10, 7 December 2026).

Not settled; each is an open question:

- What follows a poor review ("Shared-services review enables rather than gates; what follows from a poor review is not decided", journey stage 3, gap).
- Whether the team's process measures may show an individual member's work (open question 4).

## Rules it depends on

- [`pt:catalog/invariant/consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md): a change is adopted by consensus, never by a vote or a tie-breaker.
- [`bss:catalog/policy/usage-is-not-a-basis-for-charging`](../policies/usage-is-not-a-basis-for-charging.md): the usage figures it reads are never a basis for charging.

No catalog entry yet states the decision "each team improves its own processes; there is no central quality function". It rests on the four domain maps' Decisions from review (open question 6). No new policy was written here.

## Used by

- `mgmt:journey/service-performance-review`, "Reviewing shared-service performance", stage 4, Agreement of improvements and improvement actions.
- Not taken through phase 5 yet: `bss:journey/team-process-improvement` (stages 1 and 3), `bss:journey/service-satisfaction-feedback` (3), `bss:journey/kaizen-gemba-walk` (1).

## Specification

[`../specifications/team-process-improvement.feature`](../specifications/team-process-improvement.feature)

## Contract

[`../contracts/team-process-improvement.md`](../contracts/team-process-improvement.md) (draft)

## Personal data

None by design: the capability deals in processes and process changes. Whether a process measure may show which member did which work is open (open question 4). None is stored in this repository.

## Open questions

1. **No context-map row** brings usage, demand, service-level performance or satisfaction figures from Service usage & demand reporting to Project management, though the graph relates them; none carries the result of a service performance review from the Management Team's Shared services management to Project management, or the state of the improvement actions back for the follow-up at the next review (journey stage 6).
2. Settled; no longer open: an improvement action agreed at stage 4 of the service performance review does not bind the team without its own consensus; it is put to the team as a proposal (steward survey, Team Management 4, 7 December 2026). Still open: what the Shared services agreement owner's part at stage 4 is.
3. **Stage 4 of the journey uses no consensus capability**, though the graph routes adoption through Consensus decisions & escalation, and the steward survey (Team Management 4) makes adoption the team's consensus; listed for the graph.
4. **Whether process measures may show an individual member's work**, and whether an AI agent reading them may see it.
5. **How often the team measures its processes**: no source gives a cadence.
6. **The company-wide decision on process improvement is in no catalog.** It is recorded in all four domain maps; which team's catalog should hold it as a policy is for the steward.
7. **Role question, parked:** who holds the Business Support work coordinator role is a role question for the Management domain map's open questions.
