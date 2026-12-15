---
id: tech:catalog/capability/responsibility-cover-planning
status: accepted
steward: tech:role/tmlu-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/responsibility-cover-planning]
sources:
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - mgmt:catalog/capability/common-need-identification
  - mgmt:catalog/contract/common-need-identification
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 7)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-067)
---

# Responsibility cover planning

Identifying responsibilities, knowledge and tool or sandbox access held by a single Technical Team member and arranging a second member able to cover each, and reallocating a member's responsibilities and planning cover during a long absence. Where no present member can cover, the cover gap is passed on as one that needs a new member; that is how this capability meets the hiring journey.

It is the Technical Team's own addition to stage 1 of *Hiring a Technical Team member* (`tech:journey/member-hiring`), used there alongside the capability that fills the shape's slot, Staffing needs planning. It fills no slot of the common shape.

## Where it sits

Subdomain **Responsibilities & TMLUs**, in the Technical Team's **Team Management** domain ("Also reallocating responsibilities and planning cover in a member's long absence", Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- Membership & hiring, in the same domain: "destination of cover gaps that need a new member".
- Workplace technology & support, Management Team: "break-glass access to critical accounts held by one person or one team".
- Payroll & benefits, Management Team: "administration of the absent member's leave".

The Technical Team context map says the five Team Management subdomains have no recorded links inside the team, and has no row with the Management Team for break-glass access or for notice of a leave. See Open questions 1.

## Roles

- **Accountable:** TMLU steward (`tech:role/tmlu-steward`).
- **Contributing:** Work coordinator (`tech:role/work-coordinator`): "Adjustment of planned work during a long absence". Membership coordinator (`tech:role/membership-coordinator`): "Intake of cover gaps that need a new member".
- **In `tech:journey/member-hiring`, stage 1:** Membership coordinator, Talent pathway steward, Work coordinator and TMLU steward are the stage's roles.

The member who would cover is a Technical Team member; no role in the graph stands for "a member", so none is named.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**, with an **AI-assisted** secondary mode; provider **in-house**. Reason given there: "AI can find single-holder responsibilities and access and propose cover; members must agree to take on each cover arrangement."

The covering member's agreement to take the cover on (with the absent or single-holder member's, where that member is party to it) is the approval of a cover arrangement; no role holder approves it as well (Technical decisions from the steward survey, Team Management 4). The arrangement is recorded in the team's own record, a disagreement goes to the team, and a cover gap is recorded once, in one act, and passed to Membership & hiring. Which role records it stays parked (Management open question 7).

## Starts when

One of, from the journeys that use it:

- A cover review is due, or responsibilities or membership change (`tech:journey/single-holder-cover-review`, trigger). No source says how often a review is due.
- A member starts, or is expected to start, a long absence (`tech:journey/long-absence-cover`, trigger and stage 2).
- A member resigns or is selected by another team, and the member's responsibilities need reallocating (`tech:journey/member-resignation`, stage 3; `tech:journey/membership-adjustment-after-transfer`, stage 3).
- The team gathers its cover needs when it identifies a staffing need (`tech:journey/member-hiring`, stage 1; `tech:journey/staffing-plan-review`, stage 1).

## Ends when

Each single-holder dependency found has a cover arrangement, or a recorded cover gap that has been passed to Membership & hiring (`tech:journey/single-holder-cover-review`, outcome: "Each single-holder dependency has a named cover arrangement or a recorded gap passed to staffing"). In a long absence: the absent member's responsibilities are covered for the absence and handed back on return (`tech:journey/long-absence-cover`, outcome).

Stating the staffing need from a cover gap, the budget check, the decision to open a vacancy and everything after it are outside this capability.

## Exceptions

Settled by a source:

- **No present member can cover.** The gap is recorded and passed to Membership & hiring as a cover gap that needs a new member (graph relation; `tech:journey/single-holder-cover-review`, stage 4), in one act, with no separate approval or confirmation before it arrives (Management steward survey, Team Management 7). Passing it opens no vacancy and decides nothing: the need goes to the team's own budget check and then to the consensus on opening a vacancy (Management domain map, Decisions from review, 5 December 2026).
- **The leave itself.** Not this capability: administering the leave sits in Payroll & benefits; reallocating the absent member's responsibilities and planning cover sit in the member's own team, in Responsibilities & TMLUs (Technical and Management domain maps, Decisions from review, "Where does a team member's long absence sit?").
- **Critical accounts held by one person.** Emergency access to them is held in Workplace technology & support (graph relation; `mgmt:capability/break-glass-access-custody`), not here.
- **A company-wide view of key-person dependency.** There is none: each team manages its own (Technical and Management domain maps, Decisions from review).

- **A member disagrees with a proposed cover arrangement.** The disagreement goes to the team (Team Management 4).

Not settled; each is an open question:

- The member asked to cover does not agree, the team does not settle it, and no other member can cover: whether that is by itself a cover gap that needs a new member.
- What counts as a "long" absence.
- How notice of a leave reaches the team without passing personal or medical detail (`tech:journey/long-absence-cover`, stage 1, gap).
- The knowledge handover when a member leaves (`tech:journey/member-resignation`, stage 4, gap: no Technical Team capability names it).

## Rules it depends on

No rule in a catalog governs this capability, and none was written. It rests on recorded decisions, cited directly:

- "Who holds the company-wide view of key-person dependency?" Nobody centrally; each team manages its own (Technical domain map and Management domain map, Decisions from review).
- "Where does a team member's long absence sit?" Split, as above (same tables).
- The order need, budget check, consensus to open (Management domain map, Decisions from review, 5 December 2026), which is why a cover gap passed on decides nothing. The slot's version is in [Need identification (common)](../../../management/knowledge-catalog/capabilities/common-need-identification.md).

Whether the two decisions should be written as policies, and in which team's catalog, is parked (Open questions 8).

## Used by

- `tech:journey/member-hiring`, "Hiring a Technical Team member", stage 1, Identification of the staffing need. A recorded difference from the common shape, decided: "Deliberate difference: Management domain map, Decisions from review, 5 December 2026."
- `tech:journey/single-holder-cover-review`, stages 1 and 2; `tech:journey/long-absence-cover`, stage 2; `tech:journey/staffing-plan-review`, stage 1; `tech:journey/member-resignation`, stages 3 and 4; `tech:journey/membership-adjustment-after-transfer`, stage 3; `tech:journey/transfer-to-product-team` and `tech:journey/transfer-to-business-support`, stage 4; `mgmt:journey/long-absence`, stage 3 (none taken through phase 5 yet).

## Specification

[`../specifications/responsibility-cover-planning.feature`](../specifications/responsibility-cover-planning.feature)

## Contract

[`../contracts/responsibility-cover-planning.md`](../contracts/responsibility-cover-planning.md) (draft)

## Personal data

Which member holds which responsibility, and which member agrees to cover, are facts about members; they come from the team's own TMLU records, kept in Responsibilities & TMLUs, and none is stored in this repository. That a member is on long absence is a fact about a member; the reason for the absence is never held here (Payroll & benefits administers the leave). A cover gap passed to Membership & hiring names the responsibility, knowledge or access, not the holder (*Proposed*, following the slot's "a membership need names no person").

## Open questions

1. **No context-map row carries what crosses the team boundary.** Notice of a member's long absence in from Payroll & benefits, and break-glass access for critical accounts with Workplace technology & support, rest on the graph's relations and the journeys only. No cross-domain contract was written.
2. **Where the view of tool and sandbox access held by one member comes from** is not recorded: no graph relation names Tools-development sandboxes or any other source, and nothing says who gives the covering member the access.
3. *Closed (Team Management 4, 7 December 2026):* the covering member's agreement is the approval; no role holder approves as well. Where the decision's wording leaves it unclear whether a cover arrangement is recorded in Responsibilities & TMLUs or in Project management, this entry keeps the team's own record in Responsibilities & TMLUs, as before. *Confirmed (open register tech-067, 9 December 2026):* a cover arrangement is "the team's own record"; no subdomain holds a separate record, and this capability keeps its home in Responsibilities & TMLUs (cover in a long absence).
4. **What counts as a long absence**: no source gives a length.
5. **How notice of a leave reaches the team** without personal or medical detail (journey gap).
6. **What happens when the member asked does not agree** and nobody else can cover: the disagreement goes to the team (Team Management 4); whether an unsettled refusal is by itself a cover gap that needs a new member is not recorded.
7. **What makes a cover gap one that "needs a new member"**, rather than one closed by reallocating: no measure. The slot has the same open question for a membership need (common entry, open question 1).
8. **Whether the key-person and long-absence decisions become catalog policies**, and in which team's catalog (they are recorded for every team).
9. **How a cover arrangement shows in a member's TMLU.** `tech:journey/long-absence-cover` has a stage "Temporary revision of affected TMLUs"; whether every cover arrangement revises a TMLU is not recorded.
10. **Role question, parked:** who holds the TMLU steward role is a role question for the Management domain map's open questions.
