---
id: mgmt:catalog/capability/team-process-improvement
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/team-process-improvement]
sources:
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md (Team Management, "Project management"; Decisions from review, "Who measures and improves the company's own processes, and is there a company-wide quality system?", "Who organizes the kaizen and gemba walks through which teams share process improvements?", "How are the Management Team's own deadlocks resolved?")
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - mgmt:catalog/capability/consensus-decision-making
  - mgmt:catalog/contract/common-consensus-decision-making
  - mgmt:catalog/capability/team-work-planning
  - mgmt:catalog/capability/own-deadlock-handling
  - pt:catalog/invariant/consensus-not-voting
---

# Team process improvement

Measuring and improving the Management Team's own working processes (graph description). In the journey *Kaizen and gemba walk* it is where the Management Team's carried-out process changes are available to be collected and shown to the other teams (stage 1, "Collection of improvements to show").

Nothing here is agreed until its steward approves it.

## Where it sits

Subdomain **Project management**, in the Management Team's **Team Management** domain: "Planning and coordinating the team's own work, matching it to members' commitments and tracking progress" (domain map). A subdomain says where the responsibility sits; it does not act.

The graph relates the capability to **Consensus decisions & escalation** (same domain): "decision on which process changes the team adopts". Both subdomains are in one domain, so they may share a model; no context-map row is needed between them.

Company-wide, the decision is: "Each team improves its own processes. Teams share improvements with each other through kaizen and gemba walks. There is no central quality function" (Management domain map, Decisions from review; the same row is in the other teams' maps). The walks are organized in Business Support's Coaching & Advice domain, in **Team & individual coaching** (same table). The Management Team's reserved authority does not make it a quality function for the other teams: this capability improves the Management Team's own processes only.

The one context-map row touching Project management is with the Business Support Team: "Kaizen and gemba walks for sharing process improvements between teams" (two-way). In the Management graph the sharing itself sits in **Cross-team improvement sharing** (`mgmt:capability/cross-team-improvement-sharing`, same subdomain), not here.

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Management Team work coordinator (`mgmt:role/management-work-coordinator`).
- **Contributing:** Management Team consensus facilitator (`mgmt:role/management-consensus-facilitator`): "Facilitation of the team's decision on which process changes to adopt".
- **In `bss:journey/kaizen-gemba-walk`, stage 1:** the Management Team work coordinator, beside Business Support's improvement walk host (`bss:role/improvement-walk-host`) and the other teams' work coordinators.

## How it is done

Candidate, from the graph: mode **AI-assisted**, secondary **AI-autonomous**; provider **in-house**. Reason given there: "Measurement can run unattended, but choosing and adopting changes to how members work needs their own agreement." *Proposed:* reading measurements may run with no person present; an AI agent may help a person draft a proposed change; no AI agent proposes, adopts or records a change on its own.

## Starts when

One of, from the journeys that use it:

- The team sees a problem in how it works, or a kaizen or gemba walk surfaces an improvement (`mgmt:journey/mgmt-process-improvement`, trigger); the team's processes are measured (same journey, stage 1).
- Improvements are collected to show at a walk: a walk is due or a team offers an improvement to show (`bss:journey/kaizen-gemba-walk`, trigger and stage 1).

## Ends when

The team has adopted a process change by consensus, the work to put it into the team's work has passed to Team work planning, and the change is available to share with the other teams (`mgmt:journey/mgmt-process-improvement`, outcome "An agreed improvement is in use in the Management Team and shared with the other teams"). Or the team has not adopted the proposed change, and its way of working stays as it was. In the walk journey: the team's adopted changes are available to be collected for the walk.

## Exceptions

Settled by a source:

- **The team decides.** A process change is the team's only when the team adopts it by consensus (graph mode reason and edge to Consensus decisions & escalation; `mgmt:catalog/contract/common-consensus-decision-making`, guarantees 1 and 2; `pt:catalog/invariant/consensus-not-voting`). A measurement, a proposal or a draft made with AI help changes nothing.
- **An improvement seen at a walk is not adopted by being shown.** Each team decides for itself what to adopt (`bss:journey/kaizen-gemba-walk`, outcome and stage 4 gap "There is no central quality function; adoption is each team's own decision").
- **Own processes only; no central quality function.** The capability neither decides nor approves another team's process changes (domain map, Decisions from review).
- **A deadlock follows the Management Team's own route.** Business Support coaches the team through it; if that does not resolve it, the CEO or the CTO decides, depending on the domain and the weight of the matter (domain map, Decisions from review, "How are the Management Team's own deadlocks resolved?"; `mgmt:catalog/capability/own-deadlock-handling`). There is no weight test: every matter coaching did not resolve may be referred, and weight only decides who answers (third open register P-28; fifth open register mgmt5-079).
- **Improving is not planning or allocating.** The work a change needs is planned in Team work planning; allocating responsibilities sits in Responsibilities & TMLUs (domain map; `mgmt:journey/mgmt-process-improvement`, stage 3).

Not settled; each is an open question:

- Whether an outcome the CEO or the CTO decides on a deadlocked process change is carried out as it stands or returns to the team (open question 3).
- What the team's processes are measured by, and how often (open question 1).
- Whether a measure may show an individual member's work (open question 2).

## Rules it depends on

- [`pt:catalog/invariant/consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft; applied to the Management Team through the common consensus contract): a change is adopted by consensus, never by a vote or a tie-breaker.
- The common consensus contract: [`common-consensus-decision-making.md`](../contracts/common-consensus-decision-making.md), guarantees 1 to 3.

No catalog entry yet states "each team improves its own processes; there is no central quality function" as a policy; it rests on the four domain maps' Decisions from review (open question 5). No new policy was written here.

## Used by

- `bss:journey/kaizen-gemba-walk`, "Kaizen and gemba walk", stage 1, Collection of improvements to show.
- Not taken through phase 5 yet: `mgmt:journey/mgmt-process-improvement` (stages 1 and 2).

## Specification

[`../specifications/team-process-improvement.feature`](../specifications/team-process-improvement.feature)

## Contract

[`../contracts/team-process-improvement.md`](../contracts/team-process-improvement.md) (draft)

## Personal data

None by design: the capability deals in the team's processes and process changes. Whether a measure may show which member did which work is open (open question 2). Nothing is stored in this repository.

## Open questions

1. **Measures and cadence.** No source says what the Management Team's processes are measured by or how often; nor how often walks happen (`bss:journey/kaizen-gemba-walk`, stage 1 gap).
2. **Measures that name a member.** Whether a process measure may show an individual member's work, and what an AI agent reading measures may see.
3. **A deadlocked process change decided by the CEO or the CTO.** For hiring, the outcome is direction to the team (decision of 5 December 2026); for other matters no source says whether it is carried out as it stands (`mgmt:catalog/capability/own-deadlock-handling`, open question 3).
4. **Which changes are shown.** Whether every adopted change is offered for a walk, or the team chooses what to show, is not recorded.
5. **The company-wide decision is in no catalog.** Which team's catalog should hold "each team improves its own processes; there is no central quality function" as a policy is for the steward.
6. **Whether "no change needed" is a recorded outcome** of a measurement.
7. **Role question, parked:** who holds the Management Team work coordinator role, and whether it rotates (Management domain map, open question 7).
