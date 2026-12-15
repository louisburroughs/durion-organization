---
id: pt:catalog/capability/progress-tracking
status: accepted
steward: pt:role/work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/progress-tracking]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md (Management, "Project management")
  - ontologies/product-team/domain-models/context-map.md (Project management to Consensus decisions & escalation, "progress & trade-offs"; Project management to Product engineering, "planned work")
  - ontologies/product-team/domain-models/journey-map.md
  - pt:catalog/contract/work-planning
  - pt:catalog/contract/commitment-and-capacity-matching
  - pt:catalog/contract/trade-off-reporting
  - pt:catalog/contract/project-management-to-product-engineering-planned-work
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 7)
---

# Progress tracking

Tracking the progress of the team's planned work and coordinating it across members.

In *Planning and tracking the team's work* it is the stage between matching planned work to members' commitments and setting out trade-offs for the team's consensus decision: it shows the members how the planned work stands, and it decides nothing.

## Where it sits

Subdomain **Project management**, in the Product Team's **Management** domain (the team's own self-management, not the Management Team): "tracking progress and trade-offs for the team's decisions"; "The team manages its own projects; there is no project manager role above it" (domain map). A subdomain says where the responsibility sits; it does not act.

The graph gives the capability no relation to another subdomain. What it gives stays inside the Management domain, where subdomains may share a model: the context map carries "progress & trade-offs" from Project management to Consensus decisions & escalation ("Progress and trade-offs inform collective decisions"), and Trade-off reporting, in the same subdomain, takes the progress of the planned work as an input (`pt:catalog/contract/trade-off-reporting`, Inputs).

The status of planned work is gathered "from work systems" (graph mode reason). Engineering work is done in Product engineering (Product Development domain); the context map carries "planned work" from Project management to Product engineering, and nothing back (`pt:catalog/contract/project-management-to-product-engineering-planned-work`, "Nothing recorded": "how it is gathered from Product engineering is Open"). See open question 1.

## Roles

- **Accountable:** Work coordinator (`pt:role/work-coordinator`).
- **Contributing:** none is recorded on the capability.
- **In `pt:journey/work-planning-cycle`, stage 4 (Tracking of progress):** the Work coordinator is the stage's only role.

The members who see the progress, and who "review the picture afterwards" (graph mode reason), are the Product Team's members; no role in the graph stands for "a member", so none is named.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-autonomous**, secondary **deterministic**; provider **in-house**. Reason given there: "Status can be gathered from work systems and summarized without anyone acting on each item; members review the picture afterwards." *Proposed:* the Work coordinator, as the accountable role, is the approver after the effect in the tool design; whether any member may review in that role's place is open (open question 5). Which part of tracking is plain code (the secondary mode) is not recorded.

## Starts when

- The team has planned work, approved in Work planning (`pt:journey/work-planning-cycle`, stages 2 and 3; `pt:catalog/contract/work-planning`, guarantee 1 and output "The planned work", which names Progress tracking as a receiver). *Proposed:* tracking then runs for as long as the planned work does.

## Ends when

*Proposed:* tracking itself does not end while planned work remains. Each use ends when the progress of the planned work, as gathered, is recorded and visible to the team's members, and is available to Trade-off reporting for the team's decision (stage 5).

## Exceptions

Settled by a source:

- **Nobody acts on each item.** Status is gathered and summarized "without anyone acting on each item"; members review the picture afterwards (graph mode reason, a candidate). Nothing waits for that review.
- **Nothing is recorded on a guess.** *Proposed* shape, as in the Technical Team's capability of the same name: work whose status cannot be gathered is shown as not known.
- **Tracking decides nothing.** The team manages its own projects by consensus ([consensus, never voting](../invariants/consensus-not-voting.md)); progress and trade-offs "inform collective decisions" (context map). A trade-off the progress reveals is set out in [Trade-off reporting](trade-off-reporting.md) and decided in [Consensus decision-making](consensus-decision-making.md) (stage 5).
- **Tracking changes nothing it tracks.** Planned work sits in [Work planning](work-planning.md), matches in [Commitment and capacity matching](commitment-and-capacity-matching.md), responsibilities in [Responsibility allocation](responsibility-allocation.md), commitments in TMLU negotiation and TMLU review. Tracking changes none of them.
- **No TMLU content.** A capability other than TMLU negotiation, TMLU review and TMLU record keeping handles a TMLU only as a fact about it ([The team keeps its own TMLU records](../policies/team-keeps-its-own-tmlu-records.md), point 4).

Not settled; each is an open question:

- From which work systems status may be gathered, and how status reaches Project management from Product engineering (open question 1).
- What "coordinating it across members" covers beyond making progress visible (open question 2).
- Whether the progress the members see names which member carries or delivered which work (open question 3).
- Settled: status the review afterwards finds wrong is corrected on record and the members are told; a decision that used it is reopened only by the team's consensus (steward survey, Management 7, 7 December 2026).

## Rules it depends on

- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team, draft): tracking settles no trade-off.
- [The team keeps its own TMLU records](../policies/team-keeps-its-own-tmlu-records.md) (Product Team, draft): the progress carries no content of a TMLU.
- "The team manages its own projects; there is no project manager role above it" (domain map, Project management); no catalog rule entry. Shows as the capability as a whole.
- Legal holds and the retention schedule reach "the records each team keeps itself" (domain map, Decisions from review, "How far do legal holds and the retention schedule reach?"); Records management & retention (Business Support Team) sets the rules. No catalog entry was linked here (open question 7).

## Used by

- `pt:journey/work-planning-cycle`, "Planning and tracking the team's work", stage 4, Tracking of progress.
- Other journeys in the graph, not taken through phase 5 for this capability: `pt:journey/mandatory-change-delivery` (stage 4), `pt:journey/mandatory-change-implementation` (5), `pt:journey/tmlu-review` (1). The full list is in [`../../domain-models/journey-map.md`](../../domain-models/journey-map.md).

## Specification

[`../specifications/progress-tracking.feature`](../specifications/progress-tracking.feature)

## Contract

[`../contracts/progress-tracking.md`](../contracts/progress-tracking.md) (draft)

## Personal data

The progress of the planned work that names no member is not personal data (*Proposed*, as `pt:catalog/contract/work-planning` treats planned work: "it names the work, not a member"). Progress that shows which member carries or delivered which work is a fact about a member, the team's own record in Project management. None is stored in this repository, and no individual's progress is ever recorded here.

## Open questions

1. **Work systems and the way back from Product engineering.** The graph says "work systems"; none is named, and no source says what an AI agent may read there about a member's work. No context-map row carries status from Product engineering to Project management (the "planned work" row runs one way). Needs agreement from `pt-product-development`.
2. **What "coordinating it across members" covers.** The graph description names it; no source says whether it is more than making progress visible (for example pointing out work that is held up). Tracking changes no plan or match in any case.
3. **Do the members see who delivered what?** "Coordinating it across members" may need it; no rule says who may see a member's progress.
4. Settled; no longer open: **what follows when the review afterwards finds recorded status wrong.** It is corrected on record, the members are told, and a decision that used it, a trade-off included, is reopened only by consensus (steward survey, Management 7).
5. **Who reviews afterwards.** The mode reason says "members review the picture"; the approver written in the tool design is the candidate owner, the Work coordinator.
6. **Whether any law on monitoring employees' work applies** to gathering status from work systems: US federal and the states involved (not listed), then Canada by province. The RAG holds no source.
7. **Where the progress is recorded, and for how long.**
8. **Progress back to the Management Team** on mandatory cross-team changes (context map, external interface "progress back") is this capability's or Trade-off reporting's; not recorded which (the same as Trade-off reporting, open question 6). Outside this journey.
9. **Role question, parked:** who holds the Work coordinator role.
