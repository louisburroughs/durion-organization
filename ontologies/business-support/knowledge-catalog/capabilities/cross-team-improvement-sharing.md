---
id: bss:catalog/capability/cross-team-improvement-sharing
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/cross-team-improvement-sharing]
sources:
  - ontologies/business-support/domain-models/domain-map.md (Team Management, "Project management"; Decisions from review, "Who measures and improves the company's own processes, and is there a company-wide quality system?", "Who organizes the kaizen and gemba walks through which teams share process improvements?", "Which Coaching & Advice subdomain organizes the kaizen and gemba walks?")
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/capability/team-process-improvement
  - bss:catalog/contract/team-process-improvement
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 14)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 9)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 10)
---

# Cross-team improvement sharing

Taking part in kaizen and gemba walks with the other teams, showing the Business Support Team's own process improvements and bringing back those of other teams (graph description).

## Where it sits

Subdomain **Project management**, in the Business Support Team's **Team Management** domain ("Planning and coordinating the team's own work, matching it to members' commitments and tracking progress", domain map). A subdomain says where the responsibility sits; it does not act.

The graph relates the capability to **Team & individual coaching** ("organization of the kaizen and gemba walks"), where the walks are organized (domain map, Decisions from review), and to the Management Team's and Technical Team's **Team Management** domains and the Product Team's **Management** domain ("sharing and receipt of process improvements as a peer team").

Each team improves its own processes; teams share improvements through kaizen and gemba walks; there is no central quality function (domain map, Decisions from review; the same row is in all four teams' domain maps).

The context map records no link between Project management and any other subdomain ("Four of the five Team Management subdomains have no recorded links yet", open question 1). The walk rows it holds link Team & individual coaching with the other teams, not with Business Support's own Project management.

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Business Support work coordinator (`bss:role/bss-work-coordinator`).
- **In the journeys that use it:** the Improvement walk host (`bss:role/improvement-walk-host`), who organizes and hosts the walk in Team & individual coaching, and the other teams' work coordinators (`mgmt:role/management-work-coordinator`, `pt:role/work-coordinator`, `tech:role/work-coordinator`), who show and bring back for their own teams (`bss:journey/team-process-improvement` stage 4; `bss:journey/kaizen-gemba-walk` stage 3). None of them acts in this capability for the Business Support Team.

## How it is done

Candidate, from the graph: mode **human-only**, secondary **AI-assisted**; provider **in-house**. Reason given there: "Kaizen and gemba walks are people from different teams seeing each other's work; AI can only prepare and record." *Proposed:* members take part, show and choose what to bring back in person. Whether an AI agent may prepare or record for them, as the mode reason allows, is open (open question 5); the tool design follows the human-only mode and allows none.

## Starts when

- The team has a carried-out process change in use to offer; the offer starts a walk (`bss:journey/team-process-improvement`, stage 4; steward survey, Coaching & Advice 9 and 10). Walks have no cadence, so none falls due.
- A walk is held (`bss:journey/kaizen-gemba-walk`, stage 3).

## Ends when

The team has shown the process changes it chose to show, and has recorded the improvements of other teams it brought back and passed them to Team process improvement as starting points for a proposal (`bss:journey/team-process-improvement`, outcome, "shared it with the other teams"; `bss:catalog/contract/team-process-improvement`, input "An improvement brought back from a walk").

## Exceptions

Settled by a source:

- **Only a carried-out change is shown.** What the team shows is a process change it adopted by consensus and carried out (`bss:catalog/contract/team-process-improvement`, guarantees 1 and 4).
- **Bringing back adopts nothing.** An improvement brought back is a starting point for a proposal in Team process improvement; the team's way of working changes only when the team adopts a change by consensus (`bss:journey/kaizen-gemba-walk`, stage 4 gap, "adoption is each team's own decision"; `bss:catalog/contract/team-process-improvement`, guarantee 2; `pt:catalog/invariant/consensus-not-voting`).
- **No one decides for another team.** Neither another team, the walk host nor any central function decides what the Business Support Team adopts, and the Business Support Team decides nothing for another team (domain map, Decisions from review, "There is no central quality function"; `bss:journey/kaizen-gemba-walk`, outcome).
- **No AI agent takes part for the team** (graph mode human-only).
- **Showing needs no consensus of its own.** Showing a carried-out change at a walk binds nobody, so it is not a consensus decision; the team's consensus is for what binds it, such as adopting a process change (steward survey, Team Management 4, 7 December 2026, where the option to make what is shown at a walk a consensus decision was not chosen).
- **A walk shows only the process.** No coaching or conflict-coaching content is shown, and nothing that identifies a member unless that member agrees (steward survey, Team Management 14, 7 December 2026).
- **A walk is optional and starts on an offer or request.** The team's offer of a change starts a walk, the team may decline to take part in one, and walks have no cadence (steward survey, Coaching & Advice 9, 7 December 2026).
- **Only what the team offers, in use, reaches a walk.** The offer says the change is in use; "in use" is part of the offer, not a separate record (steward survey, Coaching & Advice 10).

Not settled; each is an open question:

- What form a "walk" takes for a remote workforce (`bss:journey/kaizen-gemba-walk`, stage 2 gap; Team & individual coaching's question, open question 4).

## Rules it depends on

- [`pt:catalog/invariant/consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md): an improvement brought back becomes the team's only by consensus, never by a vote or a tie-breaker, as Team process improvement applies it.

No catalog entry yet states the decision "each team improves its own processes; there is no central quality function" (already open question 6 of `bss:catalog/capability/team-process-improvement`). No new policy was written here.

## Used by

- `bss:journey/team-process-improvement`, "Improving the team's own processes", stage 4, Sharing through kaizen and gemba walks.
- Not taken through phase 5 for this capability: `bss:journey/kaizen-gemba-walk` (stage 3, Hosting of the walk) and `bss:journey/team-practice-harvest` (stage 1, Sharing of the practice by the team).

## Specification

[`../specifications/cross-team-improvement-sharing.feature`](../specifications/cross-team-improvement-sharing.feature)

## Contract

[`../contracts/cross-team-improvement-sharing.md`](../contracts/cross-team-improvement-sharing.md) (draft)

## Personal data

None by design: the capability deals in process changes. Nothing that identifies a member is shown at a walk unless that member agrees (steward survey, Team Management 14). None is stored in this repository.

## Open questions

1. **No context-map row** carries the team's improvements from Project management to Team & individual coaching for a walk, or the improvements brought back the other way; both cross a domain boundary inside Business Support. The other teams' context maps link their own Project management with Business Support for the walks; Business Support's map links only Team & individual coaching with them.
2. Settled; no longer open: showing needs no consensus of its own; the work coordinator offers carried-out changes (steward survey, Team Management 4, 7 December 2026).
3. Settled; no longer open: only the process is shown, with no coaching content and nothing that identifies a member unless that member agrees (steward survey, Team Management 14, 7 December 2026). Still open: how a member's agreement is asked for and recorded.
4. **Form of walks** (`bss:journey/kaizen-gemba-walk` gaps): not decided; it belongs to Team & individual coaching, not here. Cadence is settled: there is none, and a walk is optional (steward survey, Coaching & Advice 9).
5. **AI preparing and recording.** The graph's mode reason says AI "can only prepare and record", while the mode is human-only; whether an AI agent may prepare the team's material or record what was brought back is not decided.
6. **Role question, parked:** who holds the Business Support work coordinator role is a role question for the Management domain map's open questions.
