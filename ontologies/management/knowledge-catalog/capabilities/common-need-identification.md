---
id: mgmt:catalog/capability/common-need-identification
status: accepted
steward: mgmt:role/management-membership-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/common-need-identification]
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/_schemas/README.md
  - bss:catalog/capability/staffing-needs-identification
  - bss:catalog/specification/staffing-needs-identification
  - bss:catalog/contract/staffing-needs-identification
  - pt:catalog/capability/consensus-decision-making
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 15)
---

# Need identification (common)

The team works out that it needs a new member and what the member is needed for. It turns a gap in the team's membership into a stated membership need that the budget check, and then the team's decision on opening a vacancy, start from.

This is a **slot**: an abstract capability of the common shape *Hiring a team member* (`mgmt:journey/common-member-hiring`). It is written once, for "the team" (any of the four teams). Each team fills it with its own capability (`is_a`) and adds only its bindings and recorded differences (Management domain map, Decisions from review, 4 and 5 December 2026).

## Where it sits

In each team's **Team Management** domain (in the Product Team, the **Management** domain), in the subdomain its filler is `part_of`. A subdomain says where the responsibility sits; it does not act.

## Filled by

| Team | Filler |
| --- | --- |
| Business Support Team | Staffing needs identification (`bss:capability/staffing-needs-identification`) |
| Technical Team | Staffing needs planning (`tech:capability/staffing-needs-planning`); binding entry |
| Management Team | Membership needs assessment (`mgmt:capability/membership-needs-assessment`); binding entry |
| Product Team | Membership need identification (`pt:capability/membership-need-identification`), added on 5 December 2026, mirroring Business Support's filler until the team's domain agent reviews it; binding entry |

## Roles

No role id is used here; roles are bound per team.

- **Accountable:** the team's membership role (the role each filler is `owned_by`).
- **Contributing:** the team's role that holds the view of work against members' commitments (bound per team).

The accountable role is accountable for the need being worked out and stated. The need itself is not agreed by a consensus decision of its own. Whether the team acts on it is the team's own decision on opening a vacancy, made in [Consensus decision-making (common)](common-consensus-decision-making.md) at stage 3, after the budget check (decision of 5 December 2026, Management domain map, Decisions from review).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

A slot has no mode and no provider. Each filler carries its own candidate mode in its team's graph.

## Starts when

The team identifies a possible gap in its membership: skills, roles or responsibilities that no present member covers (shape, trigger and stage 1, "Identification of the membership need").

## Ends when

A membership need (what the team lacks, and what a new member is needed for) is stated and goes to the check of the planned hire against the team budget (stage 2), and from there to the team's consensus decision on opening a vacancy (stage 3); or the work ends with no need stated.

Checking the hire against the team budget (stage 2), deciding to open a vacancy and defining it (stage 3) are outside this capability.

## Exceptions

No recorded decision settles an exception. Each is an open question:

- The views the need is worked out from are missing or out of date.
- The gap could be closed without a hire (reallocating responsibilities, or an outside service within limits). The choice is the team's consensus decision, not this capability's.
- The need conflicts with the company's workforce planning in Talent acquisition. No source says how the two relate.

## Rules it depends on

No new rule is written.

- [Hiring within corporate procedures](../policies/hiring-within-corporate-procedures.md): the reason a stated need leads to a vacancy within those procedures; it sets nothing for this capability directly.
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (worded for a Product Team; the other teams' domain maps and the operating model extend it to them). It governs the decision on opening a vacancy at stage 3, not the working-out of the need.

## Used by

- `mgmt:journey/common-member-hiring`, "Hiring a team member (common shape)", stage 1 (`need`), Identification of the membership need.
- Through its fillers: each team's own hiring journey, stage 1.

## Specification

[`../specifications/common-need-identification.feature`](../specifications/common-need-identification.feature)

## Contract

[`../contracts/common-need-identification.md`](../contracts/common-need-identification.md) (draft)

## Personal data

A stated membership need names skills, roles and responsibilities, never a person. The view of work against members' commitments can show one member's commitments, which come from that member's TMLU; each team keeps its own TMLU records and none is stored in this repository.

## Differences between the teams' versions

Only the Business Support Team's filler has a catalog entry, so the common content is derived from it and from the shape. Nothing here is decided, except items 3 and 4.

1. **The Product Team's filler.** Settled by the decision of 5 December 2026 (Management domain map, Decisions from review) that every team fills every slot: the Product Team had no filler, and Membership need identification (`pt:capability/membership-need-identification`) was added, mirroring Business Support's filler until the team's domain agent reviews it. It has a binding entry only. Its stage 1 also uses Responsibility allocation, a deliberate difference. The wording "membership need" is the Product Team's (glossary); the Business Support and Technical Teams say "staffing need".
2. **What the need is worked out from.** Business Support: service demand and members' commitments (it adds Team capacity planning and Demand and capacity planning). Product Team: a responsibility no present member takes. Management Team: adds Responsibility coverage review. Technical Team: adds Mentor capacity monitoring and Responsibility cover planning. The common text says only "the team's views of its work, responsibilities and members' commitments".
3. **Approval of the drafted need by the accountable role before it reaches the team.** Settled by the steward survey decision (Team Management 15), narrowed by The Board (round 5b, 15 December 2026): in the Management, Business Support and Technical Teams no role approves a drafted membership need, and a stated need goes straight to the team's own budget check. In a Product Team the Membership coordinator approves the drafted need (PT steward survey, Management 1; R-34), a recorded deviation of the Product Team's hiring journey from the shape. Business Support's specification, which has an approval resting on its filler's candidate mode, is to be brought into line (needs `bss-team-management`).
4. **What the consensus decision that follows is about.** Settled by the decision of 5 December 2026 (Management domain map, Decisions from review): opening the vacancy, at stage 3, after the budget check at stage 2; the need is not agreed by a consensus decision of its own. The Product Team's version, written earlier, had the team agree at its stage 1 that it needed a new member; it was brought into line on 5 December 2026.

## Open questions

1. What makes a gap a membership need is not defined: no source gives a measure, a threshold or a period.
2. How the company's workforce planning bears on a team's own need (information only, or a constraint) is not recorded.
3. *Settled (steward survey decision, Team Management 15; The Board, round 5b, 15 December 2026):* in the Management, Business Support and Technical Teams no role approves the drafted need, and it goes straight to the budget check; in a Product Team the Membership coordinator approves it, a recorded deviation from the shape (difference 3).
4. Settled; no longer open: the Product Team has a filler, and no slot is unfilled (difference 1; decision of 5 December 2026). The number is kept so that references to the questions below still hold.
5. No context-map row carries what a filler takes in from outside its own domain (Business Support entry, open question 1).
6. What is recorded when no need is stated, and for how long.
7. **Role question, parked:** who holds each team's membership role is a role question for the Management domain map's open questions.
