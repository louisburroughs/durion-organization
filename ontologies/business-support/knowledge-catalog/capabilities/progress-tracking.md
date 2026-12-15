---
id: bss:catalog/capability/progress-tracking
status: accepted
steward: bss:role/bss-work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/progress-tracking]
sources:
  - ontologies/business-support/domain-models/domain-map.md (Team Management, "Project management")
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/policy/business-support-team-keeps-its-own-tmlu-records
  - bss:catalog/contract/team-work-planning
  - bss:catalog/contract/work-to-commitment-matching
  - bss:catalog/contract/tmlu-review
  - bss:catalog/contract/team-risk-reporting
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 7)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 8)
---

# Progress tracking

Tracking the progress of the Business Support Team's work items against the team's work plan. In the journey *Planning and tracking the team's own work* it is the stage at which the team sees how its planned work stands, so that deviations can be acted on in the replanning stage that follows.

## Where it sits

Subdomain **Project management**, in the Business Support Team's **Team Management** domain ("Planning and coordinating the team's own work, matching it to members' commitments and tracking progress", domain map). A subdomain says where the responsibility sits; it does not act.

The graph relates the capability to no other subdomain. Project management's context-map rows (walks, the quarterly risk report) carry nothing for this capability; inside the domain the subdomains may share a model ("Team Management: Partnership", shared model "Member, responsibility, commitment, work item, decision"). What tracking gives to TMLU review, in Responsibilities & TMLUs, stays inside that domain.

## Roles

- **Accountable:** Business Support work coordinator (`bss:role/bss-work-coordinator`).
- **Contributing:** none recorded on the capability.
- **In `bss:journey/team-work-planning-cycle`, stage 4 ("Tracking of progress"):** Business Support work coordinator.
- **In the following stage 5 ("Replanning where work and commitments diverge"):** the work coordinator and the Business Support TMLU record keeper (`bss:role/bss-tmlu-record-keeper`), who use what tracking shows.

The team's members, who see the progress, are not a role in the graph, so none is named.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-autonomous**, secondary **deterministic**; provider **in-house**. Reason given there: "Status against plan can be gathered and reported without action per item; the team reviews the outcome periodically."

The reason says "the team reviews"; the mode's rule needs a reviewing role. *Proposed:* the Business Support work coordinator, as the accountable role, reviews for the team after the effect, as in Team work planning. How the team reviews, and how often, are not recorded (open question 2).

## Starts when

- The team has a current, approved work plan against which progress can be tracked (`bss:catalog/contract/team-work-planning`, guarantee 1; `bss:journey/team-work-planning-cycle`, stage 4). Tracking then runs for as long as the plan does.
- Evidence of work delivered against a member's commitments is wanted for a TMLU review (`bss:catalog/contract/tmlu-review`, Inputs, "Evidence of work delivered against the commitments", from Progress tracking).

## Ends when

*Proposed:* tracking itself does not end while the plan runs. Each use ends when:

- the progress of the team's work, as gathered, is recorded and visible to the team's members and to the work coordinator, for the replanning stage (`bss:journey/team-work-planning-cycle`, outcome: "tracked, with deviations acted on"); or
- the evidence of a member's delivered work has been given for the TMLU review that asked for it.

## Exceptions

Settled by a source:

- **Nobody acts on each item.** Status is "gathered and reported without action per item"; the team reviews the outcome periodically (graph mode reason, a candidate). Nothing waits for that review.
- **Tracking acts on nothing it shows.** Deviations are acted on in stage 5: replanning in Team work planning, and TMLU review in Responsibilities & TMLUs (`bss:journey/team-work-planning-cycle`, stage 5). Tracking changes no plan, no match, no allocation and no TMLU, as planning and matching change no commitment (`bss:catalog/contract/team-work-planning`, guarantee 4; `bss:catalog/contract/work-to-commitment-matching`, guarantee 4).
- **Tracking only shows deviations.** It passes no deviation on to replanning or TMLU review and opens no review of a member; any member may raise what it shows (steward survey, Team Management 7, 7 December 2026). Evidence of delivered work goes to the Business Support TMLU record keeper (steward survey, Team Management 8).
- **What tracking shows is not a review.** "A flag or other evidence prepared with the help of AI, or shown by progress tracking, is not a review and gives no result" (`bss:catalog/contract/tmlu-review`, guarantee 2). Tracking raises no shortfall and decides nothing about a member.
- **TMLU content stays in the team's own TMLU records.** A capability other than TMLU negotiation, TMLU review and TMLU record keeping handles a TMLU only as a fact about it ([The Business Support Team keeps its own TMLU records](../policies/business-support-team-keeps-its-own-tmlu-records.md), point 4, *Proposed* there). *Proposed:* evidence of delivered work is therefore built from the work matched to the member, which matching passes to Progress tracking (`bss:catalog/contract/work-to-commitment-matching`, output "The matched work"), and not from the TMLU.

Not settled; each is an open question:

- Where status is gathered from (open question 1).
- How and how often the team reviews the outcome (open question 2).
- What counts as a deviation from the plan (open question 3).
- Whether the progress the members see names which member carries or delivered which work (open question 4).
- What follows when the review finds recorded status wrong (open question 5).

## Rules it depends on

- [The Business Support Team keeps its own TMLU records](../policies/business-support-team-keeps-its-own-tmlu-records.md): evidence of delivered work carries no TMLU content.
- [The retention schedule and legal holds reach everything Durion holds](../policies/retention-schedule-and-legal-holds-reach-everything.md): would show as how long the progress and the evidence are kept; no period is set (open question 7).

The capability as a whole rests on the domain map's row for Project management; no catalog rule states it. The review after the effect is the graph's candidate mode, not a rule.

## Used by

- `bss:journey/team-work-planning-cycle`, "Planning and tracking the team's own work", stage 4, Tracking of progress (with Service level performance reporting, in Service Management).
- Not taken through phase 5 for this capability: `bss:journey/tmlu-review-cycle` (stage 2, Review of commitments against work delivered), `bss:journey/key-person-cover-planning` (stage 1, Identification of single-member dependencies).

## Specification

[`../specifications/progress-tracking.feature`](../specifications/progress-tracking.feature)

## Contract

[`../contracts/progress-tracking.md`](../contracts/progress-tracking.md) (draft)

## Personal data

Progress that shows which member carries or delivered which work, and the evidence of a member's delivered work, are facts about members, held in Project management. The members' commitments stay in the team's own TMLU records, in Responsibilities & TMLUs. Progress that names no member is not personal data (as `bss:catalog/contract/team-risk-reporting` treats plan data). None is stored in this repository.

## Open questions

1. **Where status is gathered from**, and what an AI agent may read there about a member's work. The graph says status "can be gathered"; no source names from where.
2. **How the team reviews the outcome, and how often.** The graph says "the team reviews the outcome periodically"; no period is recorded, nor whether the review is the team's consensus or the accountable role's. The reviewing role here is *Proposed*.
3. **What counts as a deviation from the plan.** Whether tracking passes a deviation on is settled: it only shows it, and a member raises it (steward survey, Team Management 7, 7 December 2026).
4. **Whether the members see who delivered what.** The Team risk reporting contract takes plan data as not personal; evidence for a TMLU review is per member.
5. **What follows when the review finds recorded status wrong**, including evidence already given to a TMLU review.
6. **Whether any law on monitoring employees' work applies** to gathering status: US federal and the states involved (not listed), then Canada by province. The RAG holds no source.
7. **Where the progress and the evidence are recorded, and for how long.**
8. **Whether Service level performance reporting** (Service Management, same stage) feeds tracking; no source or context-map row says it does.
9. **Role question, parked:** who holds the Business Support work coordinator role is a role question for the Management domain map's open questions.
