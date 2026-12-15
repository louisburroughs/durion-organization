---
id: pt:catalog/capability/commitment-and-capacity-matching
status: accepted
steward: pt:role/work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/commitment-and-capacity-matching]
sources:
  - mgmt:rag/organizational-operating-model
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 9)
---

# Commitment and capacity matching

Matching planned work to the responsibilities and commitments members have taken on. The team does this for itself: there is no project manager role above it (domain map, Project management).

## Where it sits

Subdomain **Project management**, in the Product Team's **Management** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to one other subdomain: Responsibilities & TMLUs, as the "source of who does what". The context map carries that link inside the Management domain: "Responsibilities & TMLUs | Project management | who does what | Plans follow the responsibilities members have committed to".

## Roles

- **Accountable:** Work coordinator (`pt:role/work-coordinator`), a role "without any project manager authority" (graph description of the role).
- **Contributing:** TMLU steward (`pt:role/tmlu-steward`): "Current map of who holds which responsibility".
- **The member whose commitment is matched** accepts the match or does not. No role in the graph stands for a team member as such.
- **In `pt:journey/operating-budget-setting`, stage 2,** the stage's roles are the Membership coordinator, the Team purchasing coordinator, Business Support's Service demand analyst, the Work coordinator and the Team finance steward (round 4b). What the stage asks of this capability is open (Open questions, 1).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led, human-approved**; provider **in-house**. Reason given there: "AI can match work to recorded commitments and capacity; each member must accept what is assigned to them."

## Starts when

The team has planned work to set against its members' commitments: a work plan is drafted or changed (`pt:journey/work-planning-cycle`, stage 3), or who holds which responsibility changes (a reallocation, a long absence, a resignation, a removal; see Used by).

In `pt:journey/operating-budget-setting` it is used at stage 2, "Collection of people, purchasing and Business Support usage costs", when a new budget period approaches or the current budget no longer fits the product's plans. What it is asked for there is not recorded (Open questions, 1).

## Ends when

Each piece of planned work considered is either matched to a commitment of a member who has accepted the match, or shown as work that no member's commitment covers. The matches are available for planning and tracking the team's work.

*Proposed:* the names "match", "proposed match" and "unmatched work" are shape; the sources speak only of "matching planned work to the responsibilities and commitments members have taken on".

## Exceptions

- **A member does not accept a proposed match.** It does not stand; the matches already accepted stand (graph mode reason; conflict 9: the member's agreement is the approval).
- **Planned work no member's commitment covers.** It is shown as unmatched. What follows (a trade-off for the team's decision, a reallocation, a TMLU review, a membership need) is not recorded for this capability; the journeys put Trade-off reporting and Consensus decision-making after it (Open questions, 3).
- **A match would need a member's commitments to change.** Matching changes no TMLU and no allocation of responsibilities: a member's commitments are negotiated and reviewed in TMLU negotiation and TMLU review, and responsibilities are allocated in Responsibility allocation ([`../policies/team-keeps-its-own-tmlu-records.md`](../policies/team-keeps-its-own-tmlu-records.md), point 4).
- **A member is away.** Notice of a leave for planning reaches the capability in `mgmt:journey/leave-request` (stage 3), and the changed commitments of a long absence reach it from Long-absence cover (`pt:journey/long-absence-cover`, stage 3). No context-map row carries the notice of a leave from the Management Team (Open questions, 6).

## Rules it depends on

- [`../policies/team-keeps-its-own-tmlu-records.md`](../policies/team-keeps-its-own-tmlu-records.md): the commitments are read from the team's own TMLU records and stay there; matching keeps no TMLU record.
- [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md): where unmatched work or a trade-off needs a collective decision, it is the team's, by consensus; the matching decides none.
- "The team manages its own projects; there is no project manager role above it" (domain map, Management domain, Project management). No catalog rule entry states it; see Open questions, 8.

## Used by

- `pt:journey/operating-budget-setting`, "Setting the team's operating budget", stage 2, Collection of people, purchasing and Business Support usage costs.
- `pt:journey/work-planning-cycle` (stage 3), `pt:journey/roadmap-cycle` (5), `pt:journey/mandatory-change-delivery` (2), `pt:journey/long-absence-cover` (3), `pt:journey/responsibility-reallocation` (4), `pt:journey/member-resignation` (3), `pt:journey/member-removal` (5), `pt:journey/support-service-review` (4), `pt:journey/existing-product-ontology-build` (2); and `mgmt:journey/leave-request` (3), "Notice to the member's team for planning". Only the first journey above was examined for this entry. The full list is in [`../../domain-models/journey-map.md`](../../domain-models/journey-map.md).

## Specification

[`../specifications/commitment-and-capacity-matching.feature`](../specifications/commitment-and-capacity-matching.feature)

## Contract

[`../contracts/commitment-and-capacity-matching.md`](../contracts/commitment-and-capacity-matching.md) (draft)

## Personal data

Which member has committed to what, and which work is matched to which member, are the team's own records. Neither is stored in this repository, and no content of a TMLU is copied into a match.

## Open questions

1. **What the capability gives the operating budget.** Stage 2 of `pt:journey/operating-budget-setting` collects "people, purchasing and Business Support usage costs" and lists this capability, but the graph describes it as matching work to commitments, not as costing people. No source says whether the stage takes from it the people the planned work needs, a cost of those people, or nothing but a check of capacity; and no context-map row links Project management with Team budget & P&L. For the steward: it would change the stage.
2. **What "capacity" is.** The label and the mode reason name capacity; no source says what a member's capacity is, how it is measured or where it is read from.
3. **What follows for unmatched work**, and whether it passes to Trade-off reporting with no separate request.
4. Settled (conflict 9, `OUTCOME.md`, 9 December 2026): **a match or cover arrangement stands on the member's agreement** (and the covering member's); a disagreement goes to the team. The Work coordinator's approval becomes optional recording. Finance 7 applies only where a match changes spending. Which role records a match stays open (question 9).
5. **What an AI agent may read of a TMLU** to compare; TMLUs are confidential to the team.
6. **How notice of a leave or a long absence reaches the team** for planning, and what it holds. Needs agreement from `mgmt-human-resources`.
7. **Where a match is recorded, and for how long**; what happens to a match when the member's TMLU is revised or the member leaves the team.
8. **Whether "the team manages its own projects" gets a rule entry** in the catalog.
9. **Role question, parked:** who holds the Work coordinator role is a role question for the Management domain map's open questions.
