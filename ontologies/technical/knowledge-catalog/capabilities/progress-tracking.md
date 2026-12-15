---
id: tech:catalog/capability/progress-tracking
status: accepted
steward: tech:role/work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/progress-tracking]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - tech:catalog/contract/commitment-matching
  - tech:catalog/contract/team-work-planning
  - tech:catalog/contract/tmlu-review
  - tech:catalog/contract/team-risk-reporting
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 12)
---

# Progress tracking

Tracking the progress of the team's work and making it visible to its members. In *Resolving a TMLU commitment shortfall* it is where the evidence of what a member has delivered, set against the work matched to the member's commitments, comes from when a shortfall is raised in the team.

## Where it sits

Subdomain **Project management**, in the Technical Team's **Team Management** domain ("Planning and coordinating the team's own work, matching it to members' commitments and tracking progress", Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph gives the capability no relation to another subdomain. The Technical Team context map says the five Team Management subdomains have no recorded links inside the team yet; inside one domain the subdomains may share a model (context map, "Team Management: Partnership", shared model "Member, responsibility, commitment, work item, decision"). The evidence it gives to TMLU review, in Responsibilities & TMLUs, stays inside that domain.

## Roles

- **Accountable:** Work coordinator (`tech:role/work-coordinator`).
- **Contributing:** none is recorded on the capability.
- **In `tech:journey/tmlu-commitment-shortfall`, stage 1:** the stage's roles are the TMLU steward (`tech:role/tmlu-steward`) and the Work coordinator; the stage also uses [TMLU review](tmlu-review.md), to which the Work coordinator contributes "Evidence of delivered work against members' commitments" (graph edge of `tech:role/work-coordinator`).

The members who see the team's progress are Technical Team members; no role in the graph stands for "a member", so none is named.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-autonomous**, secondary **deterministic**; provider **in-house**. Reason given there: "Status can be gathered from work systems and published without anyone acting on each item; a role reviews accuracy afterwards." The review afterwards is the Work coordinator's, as the accountable role (*Proposed:* the graph names "a role", not which).

## Starts when

- The team has a work plan whose progress is to be tracked (`tech:journey/team-work-planning-cycle`, stage 6, "Progress tracking and replanning"); tracking then runs for as long as the plan does.
- In `tech:journey/tmlu-commitment-shortfall` (stage 1, "Raising of the shortfall in the team"): a member or the team finds that a member's TMLU commitments are not being met or are disputed (journey trigger), and evidence of what the member has delivered is wanted.

## Ends when

*Proposed:* tracking itself does not end while the plan runs. Each use ends when:

- the progress of the team's work, as gathered, is recorded and visible to the team's members; or
- in the shortfall journey, the evidence of delivered work for the member concerned has been given to the TMLU steward for the TMLU review, in the same stage.

## Exceptions

Settled by a source:

- **Nobody acts on each item.** Status is gathered and published "without anyone acting on each item"; the accuracy is reviewed afterwards (graph mode reason). Nothing waits for that review.
- **Tracking finds no shortfall.** A shortfall is found by "a member or the team" (journey trigger), and what an AI agent gathers is evidence, not a review ("AI can only gather evidence of what was agreed", graph mode reason of TMLU review). The operating model, as evidence only, says "AI must not make consequential personnel decisions". Tracking raises no shortfall, and decides nothing about a member.
- **Tracking changes nothing it tracks.** Replanning is in [Team work planning](team-work-planning.md) (same journey stage 6); matches to commitments in [Commitment matching](commitment-matching.md); TMLUs in TMLU negotiation, TMLU review and TMLU record keeping. Tracking changes no plan, no match, no allocation and no TMLU.
- **Evidence only on request.** Progress tracking gives evidence of a member's delivered work only on request, after a member or the team has raised a shortfall; it never points anyone to a possible shortfall unasked. The TMLU review takes the evidence from Project management (Technical decisions from the steward survey, Team Management 12).
- **Evidence later found wrong.** If the recorded status behind evidence already given proves wrong, the TMLU review is reopened and the member is told (Team Management 12).
- **TMLU content stays in the team's TMLU records.** A capability other than TMLU negotiation, TMLU review and TMLU record keeping handles a TMLU only as a fact about it ([The team keeps its own TMLU records](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md), point 4, *Proposed* there). *Proposed:* the evidence is therefore built from the work matched to the member's commitments, which Commitment matching makes "available to the Work coordinator for planning and tracking the team's work" (`tech:catalog/contract/commitment-matching`, guarantee 2), and not from the TMLU itself.

Not settled; each is an open question:

- From which work systems status may be gathered (open question 1).
- How a status found wrong is corrected in the progress record itself (open question 3).
- Whether the progress the members see names which member carries or delivered which work (open question 4).

## Rules it depends on

No rule in the Technical Team's catalog governs this capability, and none was written.

- The team tracks the progress of its own work: Technical domain map, Team Management, Project management. It has no catalog rule entry (open question 7).
- [The team keeps its own TMLU records](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md) (Product Team catalog; the Technical domain map states the same for this team): the evidence carries no content of a TMLU.
- Legal holds and the retention schedule reach "the records each team keeps itself" (Technical domain map, Decisions from review, "How far do legal holds and the retention schedule reach?"); Records management & retention (Business Support Team) sets the rules. No catalog entry exists yet.

## Used by

- `tech:journey/tmlu-commitment-shortfall`, "Resolving a TMLU commitment shortfall", stage 1, Raising of the shortfall in the team.
- Other journeys in the graph, not taken through phase 5 for this capability: `tech:journey/tmlu-review-cycle` (stage 1), `tech:journey/team-work-planning-cycle` (6), `tech:journey/mandatory-change-work-planning` (4), `tech:journey/team-risk-reporting` (1), `tech:journey/team-process-improvement` (1). The full list is in [`../../domain-models/journey-map.md`](../../domain-models/journey-map.md).

## Specification

[`../specifications/progress-tracking.feature`](../specifications/progress-tracking.feature)

## Contract

[`../contracts/progress-tracking.md`](../contracts/progress-tracking.md) (draft)

## Personal data

The evidence of what a member has delivered against the work matched to the member's commitments is a fact about a member, and so is any progress that shows which member carries or delivered which work. They are the team's own records, in Project management; the commitments themselves stay in the team's own TMLU records, in Responsibilities & TMLUs. None is stored in this repository, and no individual's progress or evidence is ever recorded here. The progress of the team's work that names no member is not personal data (as `tech:catalog/contract/team-risk-reporting` treats it).

## Open questions

1. **From which work systems may status be gathered, and what may an AI agent read there?** The graph says "work systems"; none is named, and no source says what may be read about a member's work.
2. *Closed (Team Management 12, 7 December 2026):* evidence only on request, after a member or the team raises a shortfall.
3. **What follows when the Work coordinator's review afterwards finds recorded status wrong.** For evidence already given to a TMLU review, settled: the TMLU review is reopened and the member told (Team Management 12). How the progress record itself is corrected, and whether the members are told, is not recorded.
4. **Do the members see who delivered what?** "Making it visible to its members" (graph) does not say whether the progress names members. The Team risk reporting contract takes the progress of the team's work as not personal data; the shortfall journey needs it per member.
5. **What counts as delivered**, and against what period, is not recorded; the TMLU review interval is set by Management's TMLU procedures and is not stated.
6. **Whether any law on monitoring employees' work applies** to gathering status from work systems: US federal and the states involved (not listed), then Canada by province. The RAG holds no source.
7. **Whether "the team tracks its own work's progress" becomes a catalog rule**, and in which team's catalog.
8. **Where the progress and the evidence are recorded, and for how long.**
9. **Role question, parked:** who holds the Work coordinator role, which role supplies the evidence (Team Management 12 leaves it parked), and whether the TMLU steward may read a member's evidence, are role questions for the Management domain map's open questions (open question 7).
