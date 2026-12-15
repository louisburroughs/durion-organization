---
id: tech:catalog/capability/cross-team-improvement-sharing
status: accepted
steward: tech:role/work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/cross-team-improvement-sharing]
sources:
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - tech:catalog/capability/team-process-improvement
  - tech:catalog/contract/team-process-improvement
  - tech:catalog/capability/consensus-decision-making
  - mgmt:catalog/capability/common-consensus-decision-making
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 13)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 10)
---

# Cross-team improvement sharing

Sharing the Technical Team's process improvements with the other teams, and learning from theirs, through kaizen and gemba walks (graph description). In *Kaizen and gemba walk* (`bss:journey/kaizen-gemba-walk`) it is the Technical Team's own side of stage 3, "Hosting of the walk": the team shows the improvements it has agreed and takes back what the other teams showed.

## Where it sits

Subdomain **Project management**, in the Technical Team's **Team Management** domain ("Planning and coordinating the team's own work, matching it to members' commitments and tracking progress", Technical domain map). The subdomain says where the responsibility sits; it does not act.

The walks themselves are organized in Business Support's **Coaching & Advice** domain, in **Team & individual coaching** (Technical domain map, Decisions from review, "Who organizes the kaizen and gemba walks"; `bss:capability/kaizen-and-gemba-walk-organization`). "Each team improves its own processes ... There is no central quality function" (same table). The context maps carry the link: Project management, "Kaizen and gemba walks for sharing process improvements between teams", Two-way (Technical context map, Business Support Team section; Business Support context map, Technical Team section, on Team & individual coaching).

The graph relates the capability to `bss:subdomain/team-individual-coaching` ("organization of the kaizen and gemba walks") and to the Management and Business Support Teams' Project management ("their own side of the exchange (placement there not decided)").

## Roles

- **Accountable:** Work coordinator (`tech:role/work-coordinator`).
- **Contributing:** none in the graph.
- **In `bss:journey/kaizen-gemba-walk`, stage 3:** Improvement walk host (`bss:role/improvement-walk-host`, Business Support) hosts the walk; the Work coordinators of the other teams (`pt:role/work-coordinator`, `mgmt:role/management-work-coordinator`, `bss:role/bss-work-coordinator`) take part for their own teams.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**, provider **in-house**. Reason given there: "Kaizen and gemba walks depend on people observing and talking with other teams; AI can prepare and write up material." *Proposed:* an AI agent may prepare the material to show and write up what other teams showed, in a session a person drives; nothing is shown to another team or brought back as the team's record without a person taking it up.

## Starts when

- In `bss:journey/kaizen-gemba-walk`: a walk has been planned in Kaizen and gemba walk organization (stage 2) and is hosted (stage 3). The improvements the team may show were collected at stage 1 from Team process improvement.
- In `tech:journey/team-process-improvement` (stage 4, "Sharing through kaizen and gemba walks") and `tech:journey/talent-practice-review` (stage 4, "Sharing of improvements with other teams"): the team has agreed a change it can share.

## Ends when

- The Technical Team's agreed improvements chosen for the walk have been shown, and
- what the other teams showed has been brought back to the Technical Team as a lesson from another team's walk, for its own Team process improvement and its own consensus decision on what to adopt (`bss:journey/kaizen-gemba-walk` stage 4; trigger of `tech:journey/team-process-improvement`).

## Exceptions

Settled by a source:

- **Only an agreed change is shown.** Team process improvement makes an agreed change available to this capability, and only then ([Team process improvement contract](../contracts/team-process-improvement.md), guarantee 4).
- **Nothing is adopted here.** Adoption is each team's own decision ("There is no central quality function; adoption is each team's own decision", `bss:journey/kaizen-gemba-walk` stage 4 gap); for the Technical Team it is its consensus ([Consensus decision-making](consensus-decision-making.md); [Consensus decision-making (common)](../../../management/knowledge-catalog/capabilities/common-consensus-decision-making.md); [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md)).
- **The walk is not organized or hosted here.** Business Support's Team & individual coaching organizes the walks (Technical domain map, Decisions from review).
- **Another team's processes are not changed here.** "Each team improves its own processes" (Technical domain map, Decisions from review).
- **The team shows what it chooses, and a lesson goes first to Team process improvement.** At a walk the Technical Team shows what it chooses to offer; a lesson it brings back goes first to Team process improvement, which puts any change to the team's consensus (Technical decisions from the steward survey, Team Management 13).
- **Only an offered change that is in use reaches a walk.** The team's offer of a process change says the change is in use; "in use" is part of the offer, not a separate record (Business Support decisions from the steward survey, Coaching & Advice 10).

Not settled; each is an open question:

- How often walks happen ("How often walks happen is not decided", `bss:journey/kaizen-gemba-walk` stage 1 gap) (open question 1).
- What form a walk takes for a remote US workforce (stage 2 gap) (open question 2).
- What may not be shown: the Business Support journey *Taking a team-developed practice into the shared library* records as undecided "whether a team's practice that is product-specific or competitively sensitive may be shared" (stage 2 gap); nothing says what applies to the Technical Team's improvements, or to material that concerns individual members (open question 4).

## Rules it depends on

No rule in the Technical Team's catalog governs this capability, and none was written.

- "Each team improves its own processes. Teams share improvements with each other through kaizen and gemba walks. There is no central quality function." (Technical domain map, Decisions from review): no catalog rule entry (see the open question in [Team process improvement](team-process-improvement.md)).
- [Consensus decision-making (common)](../../../management/knowledge-catalog/capabilities/common-consensus-decision-making.md) and [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md), for adoption.
- [Retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support catalog): reaches the material shown and brought back that the team keeps itself. No period is set.

## Used by

- `bss:journey/kaizen-gemba-walk`, "Kaizen and gemba walk", stage 1, Collection of improvements to show, and stage 3, Hosting of the walk (this run).
- Not taken through phase 5 for this capability: `tech:journey/team-process-improvement` (stage 4), `tech:journey/talent-practice-review` (stage 4). The specification covers what these share: an agreed change is shown at a walk the Business Support Team organizes. Full list in [`../../domain-models/journey-map.md`](../../domain-models/journey-map.md).

## Specification

[`../specifications/cross-team-improvement-sharing.feature`](../specifications/cross-team-improvement-sharing.feature)

## Contract

[`../contracts/cross-team-improvement-sharing.md`](../contracts/cross-team-improvement-sharing.md) (draft)

## Personal data

A process improvement names no one in itself. Material prepared for a walk, or a write-up of what another team showed, could mention members; whether it may is not recorded (open question 4). *Proposed:* what is shown and brought back is about how teams work, not about individual members. Any such records are the team's own, in Project management; none is stored in this repository.

## Open questions

1. How often walks happen (journey stage 1 gap).
2. What a "walk" (a visit to where the work happens) is for a remote US workforce (journey stage 2 gap).
3. *Closed (Team Management 13, 7 December 2026):* the Technical Team shows only what it chooses to offer.
4. What may not be shown: material about individual members, or a practice that is sensitive for a product or for another team.
5. No cross-domain contract carries the two-way context-map row "Kaizen and gemba walks for sharing process improvements between teams" (Project management, Team & individual coaching). The walk's meaning is owned in Team & individual coaching; whether one contract covers both directions, and which side writes it, is not decided. Until it exists, no event is designed for the hand-over.
6. Where the material shown and the lessons brought back are kept, and for how long.
7. **Role question, parked:** who holds the Work coordinator role at a walk, for the Management domain map's open questions.
