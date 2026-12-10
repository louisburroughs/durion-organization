---
id: mgmt:catalog/capability/commitment-matching
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/commitment-matching]
sources:
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md (Team Management, Project management and Responsibilities & TMLUs; Open questions 2 and 7)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/capability/team-work-planning
  - mgmt:catalog/contract/team-work-planning
  - mgmt:catalog/contract/member-departure-handover
  - mgmt:catalog/contract/responsibility-allocation
  - mgmt:catalog/contract/leave-administration
  - tech:catalog/capability/commitment-matching
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 3, 5)
---

# Commitment matching

Matching planned work to the commitments the Management Team's members have made. In *Handing over a departing Management Team member's responsibilities* it is where the team's replanned work, including the departing member's open commitments, is matched to the members who remain.

The capability rests on the domain map (graph `basis: map`): the Project management row reads "Planning and coordinating the team's own work, matching it to members' commitments and tracking progress". Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **Project management**, in the Management Team's **Team Management** domain. A subdomain says where the responsibility lives; it does not act.

The graph relates the capability to **Responsibilities & TMLUs** (same domain): "source of members' responsibilities and commitments". Inside the Team Management domain the subdomains may share a model ("Member, responsibility, commitment, work item, decision", context map).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Management Team work coordinator (`mgmt:role/management-work-coordinator`).
- **Contributing:** Management Team responsibilities steward (`mgmt:role/management-responsibilities-steward`): "Source of members' responsibilities and commitments".
- **In `mgmt:journey/mgmt-member-departure-handover`, stage 5:** the work coordinator.
- The member whose commitment is matched confirms what the member takes on (graph mode reason). The graph has no role for a member as such, so none is named.

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**, with a **deterministic** secondary mode; provider **in-house**. Reason given there: "Matching work to recorded commitments is largely mechanical, but each member confirms what they take on."

The mode needs a person's approval. A member's own confirmation is the only approval of a match of work to that member's commitments (steward survey decision, Team Management 3); the work coordinator adds no approval of its own. The tool design names the work coordinator as the role that records the member's confirmation, because the graph has no role for a member as such.

## Starts when

One of, from the journeys that use it:

- The team's work is replanned after a member leaves, and the departing member's open commitments have reached Project management (`mgmt:journey/mgmt-member-departure-handover`, stage 5, with Team work planning; `mgmt:catalog/contract/member-departure-handover`, guarantee 2).
- A member is absent for a long period and the absent member's commitments are replanned, or the member returns (`mgmt:journey/mgmt-member-long-absence-cover`, stages 3 and 5).
- Responsibilities have been reallocated and planned work is matched to the new commitments (`mgmt:journey/mgmt-responsibility-coverage-cycle`, stage 4).
- A planning period starts, or decisions and obligations add work (`mgmt:journey/mgmt-work-planning-cycle`, stage 2).
- A new member has been allocated first responsibilities (`mgmt:journey/mgmt-new-member-onboarding`, stage 2).
- A member's leave has been recorded and the team is given notice to plan around it (`mgmt:journey/leave-request`, stage 3; no context-map row carries the notice).

## Ends when

Each piece of planned work considered is matched to a member who has confirmed taking it on; or it is reported as work that no member's commitments cover and goes back to Responsibility allocation (steward survey decisions, Team Management 3 and 5). In `mgmt:journey/mgmt-member-departure-handover` the journey's outcome reads that the departing member's open commitments are "reallocated".

## Exceptions

Settled by a source:

- **A match the member has not confirmed does not stand.** "Each member confirms what they take on" (graph mode reason, candidate). The member's confirmation is the only approval (steward survey decision, Team Management 3).
- **A proposed match is a proposal.** The mode is AI-led and human-approved: nothing stands until the member confirms it.
- **Matching waits for the new allocation.** After a departure, work is matched only once Responsibility allocation has recorded the new allocation; unmatched work goes back to Responsibility allocation, and then, if reallocation does not close it, to Membership & hiring (steward survey decision, Team Management 5).
- **Matching allocates no responsibility.** Allocating responsibilities sits in Responsibilities & TMLUs and planning in Project management (domain map); the plan "allocates no responsibility" (`mgmt:catalog/contract/team-work-planning`, guarantee 5), and matching is the same.
- **Matching reads no TMLU content.** Management Team members have TMLUs (Coaching & Advice 13; second confirmation cycle, Q-001, 10 December 2026). The recorded source of a member's commitments here is still the allocation of responsibilities and the work plan (Management glossary, "Open commitment"); [Member TMLU record keeping](member-tmlu-record-keeping.md) gives only the commitment facts (capacity and availability) for a commitment match, never the content (open register mgmt2-064).
- **Matching holds no reason for an absence or a departure.** It works from the fact that a member is not available, as the handover and leave administration pass it on (`mgmt:catalog/contract/leave-administration`, guarantee 4).

Not settled; each is an open question:

- Whether matching comes before or after the plan is approved (open question 4).
- What overcommitted means (open question 5).

## Rules it depends on

No rule in a catalog governs this capability, and none was written.

- Management domain map, Team Management: Project management ("matching it to members' commitments") and Responsibilities & TMLUs (Management Team members have TMLUs: Coaching & Advice 13). No catalog policy states them.
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft): not enforced here; a match is a member's own confirmation, not a collective decision (steward survey decision, Team Management 3). Whether a disputed match goes to the team's consensus is open (open question 6).

## Used by

- `mgmt:journey/mgmt-member-departure-handover`, "Handing over a departing Management Team member's responsibilities", stage 5, Replanning of the team's work.
- Also, in the graph, not taken through phase 5 for this capability: `mgmt:journey/mgmt-new-member-onboarding` (stage 2), `mgmt:journey/mgmt-member-long-absence-cover` (stages 3 and 5), `mgmt:journey/mgmt-responsibility-coverage-cycle` (stage 4), `mgmt:journey/mgmt-work-planning-cycle` (stage 2), `mgmt:journey/leave-request` (stage 3).

## Specification

[`../specifications/commitment-matching.feature`](../specifications/commitment-matching.feature)

## Contract

[`../contracts/commitment-matching.md`](../contracts/commitment-matching.md) (draft)

## Personal data

Which planned work is matched to which member, a member's confirmation, and the fact that a member is not available are facts about members. The matches are the team's own record, in Project management; the commitments they rest on are in Responsibilities & TMLUs. Nothing is stored in this repository.

## Open questions

1. **Where commitments are read from.** The graph description says "the commitments members have made"; Management Team members have TMLUs (Coaching & Advice 13; Q-001), but whether matching reads the commitment facts from Member TMLU record keeping is not recorded as an input, so the recorded source is still the allocation of responsibilities and the work plan. The Technical Team's capability of the same name matches to TMLU commitments.
2. *Settled (steward survey decision, Team Management 3):* the member's confirmation is the only approval of a match.
3. *Settled (steward survey decision, Team Management 5):* unmatched work goes back to Responsibility allocation, then, if reallocation does not close it, to Membership & hiring.
4. **Order against plan approval.** Whether planned work is matched before the plan is approved or after is not recorded (`mgmt:catalog/contract/team-work-planning`, open question 5).
5. **Overcommitment.** No measure, threshold or period is defined (Management glossary, "Overcommitted (member)").
6. **A member who declines a match.** Whether a disputed match goes to the team's consensus is not recorded.
7. **The notice of leave.** `mgmt:journey/leave-request` stage 3 gives the team notice to plan around a member's leave; no context-map row carries it from Payroll & benefits to Project management, and what it holds is not decided (`mgmt:catalog/contract/leave-administration`, open question 4).
8. **Role question, parked:** who holds the Management Team work coordinator role, and whether it rotates (Management domain map, open question 7).
