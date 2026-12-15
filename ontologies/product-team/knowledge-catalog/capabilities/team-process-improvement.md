---
id: pt:catalog/capability/team-process-improvement
status: accepted
steward: pt:role/work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/team-process-improvement]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - pt:catalog/capability/consensus-decision-making
  - pt:catalog/capability/team-decision-record
  - pt:catalog/capability/responsibility-allocation
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/capability/team-process-improvement
  - tech:catalog/capability/team-process-improvement
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 13)
---

# Team process improvement

Reviewing how the Product Team plans, coordinates and carries out its own work, and agreeing and following through changes to its own processes (graph description). In *Kaizen and gemba walk* (`bss:journey/kaizen-gemba-walk`) it is where the team's agreed process changes come from, at stage 1, "Collection of improvements to show".

## Where it sits

Subdomain **Project management**, in the Product Team's **Management** domain (the team's own self-management, not the Management Team): "Planning and coordinating the team's own work ... The team manages its own projects; there is no project manager role above it" (domain map). A subdomain says where the responsibility sits; it does not act.

The graph relates the capability to **Consensus decisions & escalation** ("agreement of process changes by the team, by consensus"), to **Responsibilities & TMLUs** ("destination of changes that alter who does what"), both in the same domain, and to Business Support's **Team & individual coaching** ("possible coaching of the team on how it works together").

The domain map's decision "Who measures and improves the company's own processes" says: "**Each team improves its own processes.** Teams share improvements with each other through kaizen and gemba walks. There is no central quality function." The walks are organized in Business Support's Team & individual coaching (decision "Who organizes the kaizen and gemba walks"); the team's part in them sits in [Cross-team improvement sharing](cross-team-improvement-sharing.md), also in Project management, not here.

## Roles

- **Accountable:** Work coordinator (`pt:role/work-coordinator`).
- **Contributing:** Consensus facilitator (`pt:role/consensus-facilitator`), "Facilitation of the team's agreement on process changes"; TMLU steward (`pt:role/tmlu-steward`), "Updating of responsibility allocation altered by process changes".
- In `bss:journey/kaizen-gemba-walk`, stage 1, the Improvement walk host (`bss:role/improvement-walk-host`) and the other teams' work coordinators work alongside; they act in their own capabilities, not here.
- The members who agree a change are the team's members; no role in the graph stands for "a member", so none is named.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**, provider **in-house**. Reason given there: "AI can surface patterns in how work went, but members must reflect honestly together and agree to change their own habits." *Proposed:* an AI agent may surface patterns and draft a proposed change only in a session a person drives; nothing that changes how the team works is recorded without the team's consensus.

## Starts when

- In `pt:journey/team-process-improvement` (home journey, stage 1): "The team reviews how it works, or a member raises a problem with a process" (journey trigger).
- In `bss:journey/kaizen-gemba-walk`, stage 1: "A walk is due or a team offers an improvement to show" (journey trigger); here the capability supplies the process changes the team has already agreed.
- A lesson brought back from another team's walk, once the team has decided to adopt it, is taken up here as a process change (*Proposed:* the walk journey "hands to" "Project management (each team): adoption of improvements", BSS graph).

## Ends when

- The team has agreed a change to how it works by consensus, the change is recorded in the team decision record, any part of it that alters who does what has gone to Responsibilities & TMLUs, and it is available to Cross-team improvement sharing (`pt:journey/team-process-improvement`, stages 2 to 4); or
- the team has agreed that no change is needed. *Proposed;* no source names this outcome (open question 4).

## Exceptions

Settled by a source:

- **A review, a pattern or an AI draft is not a change.** Graph mode reason ("members must reflect honestly together and agree to change their own habits").
- **A change to how the team works is the team's own collective decision, by consensus, never by vote.** Graph relation to Consensus decisions & escalation; [Consensus decision-making](consensus-decision-making.md); [Consensus, never voting](../invariants/consensus-not-voting.md). When consensus fails, the change is not made; Business Support can coach the team and an unresolved issue goes to the Management Team (invariant, point 3).
- **Only the team's own processes; no central quality function.** Domain map, Decisions from review. Another team's processes are that team's; no one outside the team approves the team's process changes.
- **Who does what is changed in Responsibilities & TMLUs, not here.** Graph relation and contributing role; `pt:journey/team-process-improvement`, stage 3 ([Responsibility allocation](responsibility-allocation.md)).
- **The walks are not run here.** Domain map, Decisions from review.
- **The team's consensus is a precondition of a process change**, not only a step that comes before it in order: a process change binds the team (steward survey, Management 6, 7 December 2026).
- **Coaching content is never part of what is passed on to show at a walk.** The coaching confidentiality policy governs this capability as well as Cross-team improvement sharing (steward survey, Management 13).

Not settled; each is an open question:

- Whether a review of how the team works may look at an individual member's work (open question 2).
- The interpersonal side: `pt:journey/member-disagreement-resolution` uses this capability at stage 1 with the gap "No team-side capability covers interpersonal disagreements as distinct from decisions" (open question 5).

## Rules it depends on

- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team catalog).
- [Retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support catalog): reaches the process changes the team keeps itself. No period is set for them (open question 6).
- "Each team improves its own processes ... There is no central quality function" (domain map, Decisions from review): no catalog rule entry (open question 7).
- [Coaching content stays behind the confidentiality wall](../../../business-support/knowledge-catalog/policies/coaching-content-stays-behind-confidentiality-wall.md) (Business Support catalog; steward survey, Management 13).

## Used by

- `bss:journey/kaizen-gemba-walk`, "Kaizen and gemba walk", stage 1, Collection of improvements to show (this run).
- Not taken through phase 5 for this capability: `pt:journey/team-process-improvement` (stage 1, its home journey; the specification covers its stages 1 to 4 because the same capability carries them), `pt:journey/member-disagreement-resolution` (stage 1), `bss:journey/team-coaching-engagement` (stage 4).

## Specification

[`../specifications/team-process-improvement.feature`](../specifications/team-process-improvement.feature)

## Contract

[`../contracts/team-process-improvement.md`](../contracts/team-process-improvement.md) (draft)

## Personal data

A process change names no one in itself. A review of how the team works can turn into a statement about a member's work; whether it may (open question 2) is not recorded. *Proposed:* reviews and changes are about the team's processes, not individual members. The team keeps its process changes itself, in Project management; none is stored in this repository.

## Open questions

1. Settled; no longer open: **what the team may show.** Any agreed process change may be offered to show at a walk without a further consensus (steward survey, Management 6; [Cross-team improvement sharing](cross-team-improvement-sharing.md)).
2. Whether a review of how the team works may concern an individual member's work, and what an AI agent may read to surface patterns.
3. How often the team reviews how it works; the walk journey's stage 1 gap says "How often walks happen is not decided".
4. Whether "no change needed" is a recorded outcome.
5. Whether this capability is the right place for the first attempt at an interpersonal disagreement (`pt:journey/member-disagreement-resolution`, stage 1 gap).
6. Where the process changes are kept, and for how long.
7. Whether "each team improves its own processes" becomes a catalog rule, and in which team's catalog.
8. No context-map row carries coaching on how the team works between Project management and Team & individual coaching; the rows on coaching are on Responsibilities & TMLUs and Consensus decisions & escalation.
9. **Role question, parked:** who holds the Work coordinator role is for the Management domain map's open questions.
