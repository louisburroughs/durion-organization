---
id: mgmt:catalog/capability/cross-team-improvement-sharing
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/cross-team-improvement-sharing]
sources:
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md (Team Management, "Project management"; Decisions from review, "Who measures and improves the company's own processes, and is there a company-wide quality system?", "Who organizes the kaizen and gemba walks through which teams share process improvements?", "Which Coaching & Advice subdomain organizes the kaizen and gemba walks?")
  - ontologies/management/domain-models/context-map.md (Other teams, Business Support Team, Project management, "Kaizen and gemba walks for sharing process improvements between teams", two-way)
  - ontologies/business-support/domain-models/context-map.md (Management Team, Team & individual coaching, same row)
  - ontologies/management/domain-models/journey-map.md ("Improving the Management Team's own processes", stage 4)
  - ontologies/business-support/domain-models/journey-map.md ("Improving the team's own processes", stage 4; "Kaizen and gemba walk", stages 1, 3 and 4)
  - ontologies/business-support/knowledge-graph/graph.yaml (bss:capability/kaizen-and-gemba-walk-organization; bss:role/improvement-walk-host)
  - mgmt:catalog/capability/consensus-decision-making
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 9, 10)
---

# Cross-team improvement sharing

Sharing the Management Team's process improvements with the other teams, and taking up theirs, through the kaizen and gemba walks organized in Business Support's Team & individual coaching (graph description).

Nothing here is agreed until its steward approves it.

## Where it sits

Subdomain **Project management**, in the Management Team's **Team Management** domain: "Planning and coordinating the team's own work, matching it to members' commitments and tracking progress" (domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- **Team & individual coaching** (Business Support Team, Coaching & Advice): "organization of the kaizen and gemba walks". The domain map records that the walks are organized there (Decisions from review).
- **Project management** in the Business Support Team, the Technical Team and each Product Team: "sharing and receipt of improvements" for that team.

The only context-map row that carries the sharing joins the Management Team's Project management with Business Support's Team & individual coaching: "Kaizen and gemba walks for sharing process improvements between teams", two-way (both teams' context maps). No row joins the Management Team's Project management directly with another team's Project management (open question 5).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Management Team work coordinator (`mgmt:role/management-work-coordinator`).
- **Contributing:** none recorded in the graph for this capability.
- **On the other side of the walk:** Improvement walk host (`bss:role/improvement-walk-host`, Business Support Team), who organizes and hosts the walk (`bss:journey/team-process-improvement`, stage 4; `bss:journey/kaizen-gemba-walk`, stage 3).
- **For what the team takes up:** Management Team consensus facilitator (`mgmt:role/management-consensus-facilitator`), in the team's own decision on what to adopt (`bss:journey/kaizen-gemba-walk`, stage 4).

## How it is done

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Kaizen and gemba walks are people observing and talking with other teams; AI can prepare and summarize." AI may prepare what the team shows and summarize what it saw; showing, observing and talking are people's work.

## Starts when

One of, from the journeys that use it:

- An improvement the Management Team agreed is in use and is to be shared with the other teams (`mgmt:journey/mgmt-process-improvement`, stage 4 and outcome).
- A kaizen or gemba walk is organized in Team & individual coaching, and improvements are collected to show (`bss:journey/kaizen-gemba-walk`, stages 1 and 3).
- Another team shows an improvement at a walk (in `bss:journey/team-process-improvement`, stage 4, the Business Support Team's).

## Ends when

The Management Team's improvement has been shown at the walk, and any improvement the team saw and chose to look at has been taken back to the team as a candidate for its own decision (`mgmt:journey/mgmt-process-improvement`, stage 4; `bss:journey/kaizen-gemba-walk`, outcome: "each has decided for itself what to adopt"). Adopting it is not part of this capability: it is the team's consensus decision.

## Exceptions

Settled by a source:

- **Only an agreed improvement in use is shared.** The journey's outcome is "an agreed improvement is in use in the Management Team and shared with the other teams" (Management journey map).
- **What is taken back changes nothing until the team adopts it.** Each team decides for itself what to adopt (domain map, Decisions from review; `bss:journey/kaizen-gemba-walk`, stage 4); the Management Team decides by consensus, never by a vote (`pt:catalog/invariant/consensus-not-voting`, extended to the Management Team by its domain map).
- **What the Management Team shows binds no other team.** Each team improves its own processes (domain map, Decisions from review). A shown improvement is not a Management-approved standard, which is the only kind of Management constraint a team must accept as it is (CLAUDE.md, context-map design rules).
- **No central quality function** decides or approves what is shared or adopted (domain map, Decisions from review).
- **The team decides by consensus what is shown.** Which of the Management Team's improvements are shown at a walk is the team's consensus decision, not the work coordinator's (steward survey decision, Team Management 4).
- **A process may be shown; confidential content never is.** A process may be shown, including one that touches reserved authority, but confidential content (personnel, investor, legal or deal matters) is never shown (same decision).

- **Only what the team offers reaches a walk, and the offer says it is in use.** "In use" is part of the offer, not a separate record; the team's adopted changes are not read directly for a walk (steward survey decision, Coaching & Advice 10).
- **A walk is optional and starts from an offer or a request.** The team may decline a walk; its offer or request starts one (steward survey decision, Coaching & Advice 9).

Not settled; each is an open question:

- Whether what is shown or taken back may show an individual member's work.
- What form a walk takes for a remote workforce (gap on `bss:journey/kaizen-gemba-walk`, stage 2; Business Support's to settle). How a walk starts is settled (Coaching & Advice 9).

## Rules it depends on

No new rule is written for this capability.

- Management domain map, Decisions from review: "Each team improves its own processes. Teams share improvements with each other through kaizen and gemba walks. There is no central quality function." and "Who organizes the kaizen and gemba walks" (Team & individual coaching). No catalog entry states them as a policy.
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft; extended to the Management Team by its domain map): an improvement taken back is adopted by consensus only.

## Used by

- `bss:journey/team-process-improvement`, "Improving the team's own processes" (Business Support Team), stage 4, Sharing through kaizen and gemba walks.
- Also, in the graph, not taken through phase 5 here: `mgmt:journey/mgmt-process-improvement` (stage 4); `bss:journey/kaizen-gemba-walk` (stage 3).

## Specification

[`../specifications/cross-team-improvement-sharing.feature`](../specifications/cross-team-improvement-sharing.feature)

## Contract

[`../contracts/cross-team-improvement-sharing.md`](../contracts/cross-team-improvement-sharing.md) (draft)

## Personal data

An improvement describes how the team works, not who did what; whether it may show an individual member's work is not decided (open question 3). Nothing of a TMLU, a coaching conversation or a member's position on a decision is shared. Nothing is stored in this repository.

## Open questions

1. *Settled (steward survey decision, Team Management 4):* the Management Team decides by consensus. Whether this adds a consensus stage before stage 4 of `mgmt:journey/mgmt-process-improvement` is for the graph.
2. *Settled (same decision):* a process touching reserved authority may be shown; confidential content (personnel, investor, legal or deal matters) never is. How much detail of such a process may be shown beyond that is not recorded.
3. **Members' work in what is shown.** Whether an improvement or a summary of a walk may show an individual member's work is not recorded (the Business Support contract has the same question for its process measures).
4. **Team process improvement has no entry.** `mgmt:capability/team-process-improvement` is where an improvement is measured and proposed and where one taken back would be looked at; it has no catalog entry or contract yet, so the hand-over to it rests only on the graph and the journey.
5. **Direct sharing with another team's Project management.** The graph relates the capability to Project management in each other team; no context-map row carries anything between them directly. Whether sharing happens only through the walks is not recorded.
6. **Cross-domain contract for the walk row.** The row with Team & individual coaching has no cross-domain contract. The walk, what is exposed, is organized in Team & individual coaching; the contract is for that side to write.
7. **Form of a walk** (gap on `bss:journey/kaizen-gemba-walk`): Business Support's to settle. *Cadence settled (steward survey decision, Coaching & Advice 9):* a walk is optional and a team's offer or request starts one, so this capability `triggers` the walk's organization rather than `requires` it (the graph edge is for the steward).
8. **Role question, parked:** who holds the Management Team work coordinator role, and whether it rotates (Management domain map, open questions).
