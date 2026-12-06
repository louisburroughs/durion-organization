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

The mode needs an approving role. *Proposed:* the Management Team work coordinator, as the accountable role, approves a match once the member has confirmed it. Whether the member's confirmation is the approval, or the coordinator approves as well, is not recorded (open question 2).

## Starts when

One of, from the journeys that use it:

- The team's work is replanned after a member leaves, and the departing member's open commitments have reached Project management (`mgmt:journey/mgmt-member-departure-handover`, stage 5, with Team work planning; `mgmt:catalog/contract/member-departure-handover`, guarantee 2).
- A member is absent for a long period and the absent member's commitments are replanned, or the member returns (`mgmt:journey/mgmt-member-long-absence-cover`, stages 3 and 5).
- Responsibilities have been reallocated and planned work is matched to the new commitments (`mgmt:journey/mgmt-responsibility-coverage-cycle`, stage 4).
- A planning period starts, or decisions and obligations add work (`mgmt:journey/mgmt-work-planning-cycle`, stage 2).
- A new member has been allocated first responsibilities (`mgmt:journey/mgmt-new-member-onboarding`, stage 2).
- A member's leave has been recorded and the team is given notice to plan around it (`mgmt:journey/leave-request`, stage 3; no context-map row carries the notice).

## Ends when

Each piece of planned work considered is matched to a member who has confirmed taking it on, and the match is approved; or it is reported to the Management Team work coordinator as work that no member's commitments cover. In `mgmt:journey/mgmt-member-departure-handover` the journey's outcome reads that the departing member's open commitments are "reallocated".

## Exceptions

Settled by a source:

- **A match the member has not confirmed does not stand.** "Each member confirms what they take on" (graph mode reason, candidate).
- **A proposed match is a proposal.** The mode is AI-led and human-approved: nothing stands until a person approves it.
- **Matching allocates no responsibility.** Allocating responsibilities sits in Responsibilities & TMLUs and planning in Project management (domain map); the plan "allocates no responsibility" (`mgmt:catalog/contract/team-work-planning`, guarantee 5), and matching is the same.
- **Matching reads no TMLU.** Whether Management Team members have TMLUs is not ratified (domain map, open question 2); until then the recorded source of a member's commitments is the allocation of responsibilities and the work plan (Management glossary, "Open commitment").
- **Matching holds no reason for an absence or a departure.** It works from the fact that a member is not available, as the handover and leave administration pass it on (`mgmt:catalog/contract/leave-administration`, guarantee 4).

Not settled; each is an open question:

- What follows for work no member's commitments cover (open question 3).
- Whether matching comes before or after the plan is approved (open question 4).
- What overcommitted means (open question 5).

## Rules it depends on

No rule in a catalog governs this capability, and none was written.

- Management domain map, Team Management: Project management ("matching it to members' commitments") and Responsibilities & TMLUs (the TMLU for Management Team members is not ratified). No catalog policy states them.
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft): not enforced here; a match is a member's confirmation and an approval, not a collective decision. Whether a disputed match goes to the team's consensus is open (open question 6).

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

1. **Where commitments are read from.** The graph description says "the commitments members have made"; a TMLU for Management Team members is not ratified (domain map, open question 2), so the recorded source is the allocation of responsibilities and the work plan. The Technical Team's capability of the same name matches to TMLU commitments.
2. **Who approves a match.** The mode asks for a person's approval and the mode reason names the member ("each member confirms"). The contract and tool design take both (the member confirms, the work coordinator approves) as a proposal.
3. **Unmatched work.** Nothing says whether work no member's commitments cover is replanned, taken to Responsibility allocation, taken to the team's consensus or becomes a membership need.
4. **Order against plan approval.** Whether planned work is matched before the plan is approved or after is not recorded (`mgmt:catalog/contract/team-work-planning`, open question 5).
5. **Overcommitment.** No measure, threshold or period is defined (Management glossary, "Overcommitted (member)").
6. **A member who declines a match.** Whether a disputed match goes to the team's consensus is not recorded.
7. **The notice of leave.** `mgmt:journey/leave-request` stage 3 gives the team notice to plan around a member's leave; no context-map row carries it from Payroll & benefits to Project management, and what it holds is not decided (`mgmt:catalog/contract/leave-administration`, open question 4).
8. **Role question, parked:** who holds the Management Team work coordinator role, and whether it rotates (Management domain map, open question 7).
