---
id: bss:catalog/capability/responsibility-cover-planning
status: accepted
steward: bss:role/bss-tmlu-record-keeper
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/responsibility-cover-planning]
sources:
  - ontologies/business-support/domain-models/domain-map.md (Team Management, "Responsibilities & TMLUs"; Decisions from review, "Who holds the company-wide view of key-person dependency?", "Where does a team member's long absence sit?")
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/journey-map.md
  - bss:catalog/contract/member-departure-handover
  - mgmt:catalog/contract/leave-administration
  - pt:catalog/policy/team-manages-its-own-key-person-dependency
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 9)
---

# Responsibility cover planning

Managing the Business Support Team's own key-person dependency by identifying the responsibilities that only one member can carry and arranging a second member able to cover each. In the journey *Supporting an employee through a long absence* it is the Business Support Team's part of stage 3, when the absent employee is one of its members: the team arranges cover for what only that member can carry.

## Where it sits

Subdomain **Responsibilities & TMLUs**, in the Business Support Team's **Team Management** domain ("Also reallocating responsibilities and planning cover in a member's long absence", domain map). A subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- Project management, in the same domain: "view of where work depends on a single member".
- Service catalog & service levels (Service Management, Business Support Team): "publication of the service levels that cover protects".

The context map has no row for either (open question 1). The fact of a long absence comes in from the Management Team's Payroll & benefits on its own row.

## Roles

- **Accountable:** Business Support TMLU record keeper (`bss:role/bss-tmlu-record-keeper`).
- **Contributing:** Business Support work coordinator (`bss:role/bss-work-coordinator`): "View of work that depends on a single member".
- **In `mgmt:journey/long-absence`, stage 3:** the stage's roles are the TMLU steward (Product Team), the TMLU steward (Technical Team) and the Management Team responsibilities steward; no Business Support role is listed, though the stage uses this capability (open question 9).

The member who would cover is a Business Support Team member; no role in the graph stands for "a member", so none is named.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI can find responsibilities held by one member only; a second member must agree to cover each."

Two things are kept apart here. The member who would cover agrees to cover (the reason's own words). A role holder approves before anything takes effect (the mode's rule); *Proposed:* the Business Support TMLU record keeper, as the accountable role. No source says what that approval covers beyond the member's agreement (open question 3).

## Starts when

One of, from the journeys that use it:

- A member of the Business Support Team is, or will be, away for a long period (`mgmt:journey/long-absence`, trigger and stage 3; `bss:journey/long-absence-cover`, stage 2).
- The team reviews its key-person dependencies, or a change in members or services creates one (`bss:journey/key-person-cover-planning`, trigger and stage 1).
- The team identifies its delivery risks (`bss:journey/team-risk-reporting`, stage 1).

## Ends when

Each responsibility found to be carried by one member only has a second member able to cover it, or is recorded as having none (`bss:journey/key-person-cover-planning`, outcome: "Each responsibility that protects a published service level has a member able to cover it"; stage 4, "Reporting of residual dependency risk"). In a long absence: the team has cover (`mgmt:journey/long-absence`, outcome).

## Exceptions

Settled by a source:

- **The leave itself is not the team's.** Administering the leave sits in Payroll & benefits; reallocating the absent member's responsibilities and planning cover sit in the member's own team, in Responsibilities & TMLUs (domain map, Decisions from review, "Where does a team member's long absence sit?"). The leave record and the reason for a leave stay inside Human Resources (`mgmt:catalog/contract/leave-administration`, guarantees 4 and 5).
- **No company-wide view.** Each team manages its own key-person dependency (domain map, Decisions from review).
- **No cover without the covering member's agreement** (graph mode reason, a candidate).
- **Emergency access is not held here.** Break-glass access is held by the Management Team, in Workplace technology & support (domain map, Decisions from review; [policy](../policies/emergency-access-not-held-in-identity-access-management.md)).
- **A dependency left without cover is a risk the team reports**, through Team risk reporting, to the Management Team's enterprise risk register (`bss:journey/key-person-cover-planning`, stage 4). This capability reports nothing itself.
- **No present member can cover.** The team checks its own budget, then decides by consensus between a staffing need passed to Membership & hiring and outside help within its limits (steward survey, Team Management 9, 7 December 2026). This capability makes neither decision; it shows that no present member can cover.

Not settled; each is an open question:

- Where this capability ends and Member departure handover starts in a long absence: that capability's description also covers "planning cover for a long absence".
- What counts as a long absence.
- How the team is told of an absence without learning private reasons (journey gap).
- The member asked to cover does not agree (when no present member can cover is settled above).
- How cover ends when the member returns (journey gap).

## Rules it depends on

No rule in the Business Support catalog governs this capability, and none was written. It rests on recorded decisions, cited directly:

- "Who holds the company-wide view of key-person dependency?" Nobody centrally; each team manages its own (Business Support domain map, Decisions from review). The Product Team's entry for the same decision is [The team manages its own key-person dependency](../../../product-team/knowledge-catalog/policies/team-manages-its-own-key-person-dependency.md) (draft), linked for comparison.
- "Where does a team member's long absence sit?" Split (same table).
- [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md): arranging cover, or finding none, ends no employment.

Whether the two decisions become Business Support policies is parked (open question 10).

## Used by

- `mgmt:journey/long-absence`, "Supporting an employee through a long absence", stage 3, Reallocation of responsibilities and cover in the team.
- Not taken through phase 5 yet: `bss:journey/long-absence-cover` (stage 2), `bss:journey/key-person-cover-planning` (1), `bss:journey/team-risk-reporting` (1).

## Specification

[`../specifications/responsibility-cover-planning.feature`](../specifications/responsibility-cover-planning.feature)

## Contract

[`../contracts/responsibility-cover-planning.md`](../contracts/responsibility-cover-planning.md) (draft)

## Personal data

Which member carries which responsibility, and which member agrees to cover, are facts about members, held in Responsibilities & TMLUs. That a member is on long absence is a fact about a member; the reason for the absence is never taken in here, and the leave record stays in Payroll & benefits. None is stored in this repository.

## Open questions

1. **No context-map row carries what crosses a boundary**: the service levels that cover protects, from Service catalog & service levels; the view of single-member work, with Project management. The fact of a long absence comes in from Payroll & benefits on its own row.
2. **Split with Member departure handover in a long absence.** `mgmt:journey/long-absence`, stage 3, uses this capability for the Business Support Team; the graph gives "reallocating a ... long-absent member's responsibilities ... planning cover for a long absence" to Member departure handover, and `bss:journey/long-absence-cover`, stage 2, uses both with Responsibility allocation. *Proposed reading, used in this entry:* this capability finds what only the absent member can carry and arranges a member able to cover it; the reallocation for the absence and the hand-over of work in progress are Member departure handover's.
3. **What the record keeper's approval covers** beyond the covering member's agreement, and whether it is wanted at all.
4. **What counts as a long absence**: no source gives a length.
5. **What the team is told of an absence, by whom and when** (`bss:journey/long-absence-cover`, stage 1, gap; `mgmt.undecided.absence-notice-to-team`).
6. **What happens when the member asked does not agree.** When no present member can cover, it is settled: after its own budget check the team decides by consensus between a staffing need passed to Membership & hiring and outside help within its limits (steward survey, Team Management 9, 7 December 2026). The Business Support graph has no relation to Membership & hiring or Team budget & profit-share allocation for it yet.
7. **How a cover arrangement shows in the covering member's TMLU** (`bss:journey/key-person-cover-planning`, stage 2, uses TMLU negotiation), and how cover is built through knowledge transfer (stage 3, gap).
8. **How cover ends on the member's return** (`bss:journey/long-absence-cover`, stage 4, gap), or if the member does not return (`mgmt.undecided.no-return-from-long-absence`).
9. **`mgmt:journey/long-absence`, stage 3, lists no Business Support role.**
10. **Whether the key-person and long-absence decisions become catalog policies**, and in which team's catalog (they are recorded for every team).
11. **Leave law**: none is stated here. Leave and job-protection rights are the Management Team's to determine (stage 2 of the journey) and depend on the US state where the person works, which is not listed; Canada differs by province. The RAG holds no source on what an employer may tell a team about a member's absence.
12. **Role question, parked:** who holds the Business Support TMLU record keeper role is a role question for the Management domain map's open questions.
