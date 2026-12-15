---
id: pt:catalog/capability/cross-team-improvement-sharing
status: accepted
steward: pt:role/work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/cross-team-improvement-sharing]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - pt:catalog/capability/team-process-improvement
  - pt:catalog/capability/consensus-decision-making
  - pt:catalog/capability/innovation-sharing
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 13)
---

# Cross-team improvement sharing

Taking part in the kaizen and gemba walks Business Support organizes with other teams: showing the Product Team's own process improvements and bringing back what other teams have learned (graph description). In *Kaizen and gemba walk* (`bss:journey/kaizen-gemba-walk`) it is the team's part at stage 3, "Hosting of the walk".

## Where it sits

Subdomain **Project management**, in the Product Team's **Management** domain (the team's own self-management, not the Management Team). A subdomain says where the responsibility sits; it does not act.

The walks themselves are organized in Business Support's **Team & individual coaching** (domain map, Decisions from review: "Who organizes the kaizen and gemba walks ... Business Support's **Coaching & Advice** domain, in **Team & individual coaching**"). The context map carries the link: Business Support Team, "Project management | Kaizen and gemba walks for sharing process improvements between teams | Two-way" (Product Team context map; mirrored on Business Support's side as "Team & individual coaching").

The graph also relates the capability to **Local innovation** (Product Evolution): "sharing of product and technical innovations with the Technical Team, process improvements travelling by the walks". Product and technical innovations go to the Technical Team through [Innovation sharing](innovation-sharing.md), not through the walks.

## Roles

- **Accountable:** Work coordinator (`pt:role/work-coordinator`).
- **Contributing:** none recorded in the graph.
- In `bss:journey/kaizen-gemba-walk`, stage 3, the Improvement walk host (`bss:role/improvement-walk-host`) and the other teams' work coordinators take part; they act in their own capabilities.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**, provider **in-house**. Reason given there: "Kaizen and gemba walks are people showing and observing real work; AI can prepare material and capture what was learned." *Proposed:* an AI agent may prepare what the team shows and capture what it brings back, only in a session a person drives.

## Starts when

- A walk organized in Team & individual coaching is due and the team has agreed process changes it may show (`bss:journey/kaizen-gemba-walk`, trigger "A walk is due or a team offers an improvement to show", stages 1 to 3).
- In `pt:journey/team-process-improvement`, stage 4, "Sharing through kaizen and gemba walks", after the team has agreed a change.

## Ends when

- The team has shown what it chose to show, what it brought back from other teams is captured, and each lesson has been put to the team's own decision on what to adopt (`bss:journey/kaizen-gemba-walk`, stage 4, "Each team's decision on what to adopt", which uses [Consensus decision-making](consensus-decision-making.md)).

## Exceptions

Settled by a source:

- **The team takes part; it does not organize.** The walks are organized in Business Support's Team & individual coaching (domain map, Decisions from review; graph description).
- **The team shows its own agreed process changes.** The walk journey's stage 1 collects improvements from each team's Team process improvement ("hands from" in the BSS graph); a change the team has not agreed is not one ([Team process improvement](team-process-improvement.md), guarantee 2).
- **A lesson brought back changes nothing until the team decides.** "There is no central quality function; adoption is each team's own decision" (walk journey, stage 4 gap); the team's collective decisions are by consensus ([Consensus, never voting](../invariants/consensus-not-voting.md)).
- **The team's choice binds no other team**, and no other team's choice binds this one: "each has decided for itself what to adopt" (walk journey outcome).
- **Product and technical innovations do not travel by the walks.** Graph relation to Local innovation; they go to [Innovation sharing](innovation-sharing.md).
- **Offering to show an agreed change needs no further consensus.** The change was agreed in Team process improvement; offering it at a walk is not a decision that binds the team. A lesson the team adopts at a walk is itself the team's consensus agreement (steward survey, Management 6, 7 December 2026).
- **Coaching content is not shown.** The coaching confidentiality policy governs this capability: the team's side itself declines any coaching content offered for a walk, as well as Business Support's walk organization ([coaching content stays behind the confidentiality wall](../../../business-support/knowledge-catalog/policies/coaching-content-stays-behind-confidentiality-wall.md); steward survey, Management 13).

Not settled; each is an open question:

- What may be shown at a walk when the real work touches customer data, personal data or confidential product material (open question 2).
- Whether taking part in a walk is expected of every team or is the team's choice (open question 3).
- How often walks happen (stage 1 gap) and what form a "walk" takes for a remote US workforce (stage 2 gap); both sit with Team & individual coaching.

## Rules it depends on

- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team catalog): adoption of a lesson.
- [Retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support catalog): reaches what the team keeps of the walks. No period is set.
- [Coaching content stays behind the confidentiality wall](../../../business-support/knowledge-catalog/policies/coaching-content-stays-behind-confidentiality-wall.md) (Business Support catalog): the team declines coaching content offered for a walk (steward survey, Management 13).
- Business Support's security and privacy policies are constraints the team accepts as they are (CLAUDE.md, context-map design rules); which of them governs what may be shown at a walk is not recorded (open question 2).

## Used by

- `bss:journey/kaizen-gemba-walk`, "Kaizen and gemba walk", stage 3, Hosting of the walk (this run).
- Not taken through phase 5 for this capability: `pt:journey/team-process-improvement` (stage 4).

## Specification

[`../specifications/cross-team-improvement-sharing.feature`](../specifications/cross-team-improvement-sharing.feature)

## Contract

[`../contracts/cross-team-improvement-sharing.md`](../contracts/cross-team-improvement-sharing.md) (draft)

## Personal data

What the team shows is a process change, which names no one. Showing "real work" can expose more (graph mode reason); what may be shown is open (open question 2). The team keeps what it brings back itself, in Project management; none is stored in this repository.

## Open questions

1. Settled; no longer open: **whether the team decides by consensus which agreed changes it shows at a walk.** It does not: offering to show an agreed change needs no consensus of its own (steward survey, Management 6, 7 December 2026).
2. What may be shown at a walk when the real work touches customer data, personal data or confidential product material, and which Business Support security or privacy policy governs it. Settled for coaching content only: it is never shown (steward survey, Management 13).
3. Whether taking part in a walk is expected of every team or is the team's choice.
4. No cross-domain contract exists yet for the context-map row "Kaizen and gemba walks for sharing process improvements between teams" (Two-way, Team & individual coaching and Project management). The walks are organized on Business Support's side, which owns what the row mainly exposes; none was written here.
5. Where what the team brings back is kept, and for how long.
6. **Role question, parked:** who holds the Work coordinator role, and whether other members take part in a walk, are for the Management domain map's open questions.
