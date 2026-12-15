---
id: bss:catalog/capability/staffing-needs-identification
status: accepted
steward: bss:role/bss-membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/staffing-needs-identification]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - mgmt:rag/organizational-operating-model
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 15)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 15)
---

# Staffing needs identification

Working out which skills and roles the team lacks, from service demand and members' commitments. It is the Business Support Team's own-team step that turns a shortfall into a stated staffing need that the budget check, and then the team's decision on opening a vacancy, start from.

## Where it sits

Subdomain **Membership & hiring**, in the Business Support Team's **Team Management** domain. (A subdomain says where the responsibility sits; it does not act.) Team Management is the team's own self-management and mirrors the Management and Finance domains of a Product Team (domain map).

The graph relates the capability to Service usage & demand reporting ("source of demand for capacity planning"), to the team's own Project management ("view of where work exceeds commitments") and to Talent acquisition in the Management Team ("people strategy and workforce planning for the company").

## Roles

- **Accountable:** Business Support membership coordinator (`bss:role/bss-membership-coordinator`).
- **Contributing:** Business Support work coordinator (`bss:role/bss-work-coordinator`): "View of where the team's work exceeds members' commitments".
- **In the journey, stage 1:** Service demand analyst (`bss:role/service-demand-analyst`), through Demand and capacity planning.

The coordinator is accountable for the need being worked out and stated. The need itself is not agreed by a consensus decision of its own. Whether the team acts on it is the team's own decision on opening a vacancy, made in Consensus decision-making (`bss:capability/consensus-decision-making`) at stage 3, after the budget check at stage 2 (decision of 5 December 2026, Management domain map, Decisions from review).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI can derive skill gaps from demand and commitment data; the team must agree that the gap is real."

Two different things follow from that reason and are kept apart here. A person (the accountable role) confirms the wording of the drafted need before it is passed on to the budget check; that is a confirmation of the record, not an approval for the team (steward survey, Team Management 4, 7 December 2026). The team's consensus comes later and is about opening the vacancy, at stage 3, after the budget check: by the decision of 5 December 2026 (Management domain map, Decisions from review) the need is not agreed by a consensus decision of its own, so the graph's words "the team must agree that the gap is real" do not describe a consensus on the need before the check. That consensus is not part of this capability.

## Starts when

The team identifies skills or capacity it lacks to deliver its services (`bss:journey/member-hiring`, trigger and stage 1). The journey comes from "Reviewing team capacity against demand" (`bss:journey/capacity-and-staffing-review`), where this capability follows the comparison of demand with capacity. Other journeys also start it: a member's resignation (decision on refilling the place) and a capacity shortfall.

## Ends when

A staffing need (the skills and roles the team lacks) is stated and goes to the check of the planned hire against the team budget (`bss:journey/member-hiring`, stage 2), and from there to the team's consensus decision on opening a vacancy (stage 3); or the work ends with no need stated.

Checking the hire against the team budget (stage 2), deciding to open the vacancy and defining it (stage 3) are outside this capability.

## Exceptions

Settled by a recorded decision:

- **No role approves a stated need.** A stated need goes straight to the team's own budget check (Management steward survey, Team Management 15, 7 December 2026). That holds in the Management, Business Support and Technical Teams; the Product Team's Membership coordinator approves a drafted membership need, a recorded deviation of the Product Team's hiring journey from the hiring shape (The Board, round 5b, 15 December 2026). The membership coordinator's confirmation of a draft's wording (Team Management 4) is not an approval, and declining a draft's wording does not stop a member from stating the need.
- **The workforce plan informs and binds nothing.** The company's people strategy and workforce plan inform teams and bind none (Management steward survey, Human Resources 15); a need that differs from it is stated all the same.

Each of these is an open question:

- The demand view or the view of work against commitments is missing or out of date.
- The shortfall could be closed without a hire (reallocating responsibilities, or buying an outside service within limits). The choice is the team's consensus decision, not this capability's; no Team Management capability covers buying help for the team itself (journey map, gap on "Reviewing team capacity against demand", stage 3).

## Rules it depends on

No new rule is written for this capability.

- [Hiring within corporate procedures](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md) (Management Team, draft): "Every team selects and hires its own members within corporate personnel and budget procedures." It is the reason a stated need leads to a vacancy within those procedures; it sets nothing for this capability directly.
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft). That entry is worded for a Product Team. For the Business Support Team the same rule rests on the domain map ("Making the team's own collective decisions by consensus") and on the operating model ("Teams must reach consensus on collective decisions"). It governs the decision on opening a vacancy at stage 3, not the working-out of the need.

## Used by

- `bss:journey/member-hiring`, "Hiring a Business Support Team member", stage 1, Identification of the staffing need.
- `bss:journey/capacity-and-staffing-review`, "Reviewing team capacity against demand", stage 2 (not taken through phase 5 yet).
- `bss:journey/capacity-shortfall-response`, "Responding to a capacity shortfall", stage 5 (not taken through phase 5 yet).
- `bss:journey/member-resignation`, "Handling a member's resignation", stage 6, Decision on refilling the place (not taken through phase 5 yet).

## Specification

[`../specifications/staffing-needs-identification.feature`](../specifications/staffing-needs-identification.feature)

## Contract

[`../contracts/staffing-needs-identification.md`](../contracts/staffing-needs-identification.md) (draft)

## Personal data

A stated staffing need names skills and roles, never a person. The view of work against members' commitments can show an individual member's commitments, which come from that member's TMLU; the team keeps its own TMLU records, in Responsibilities & TMLUs, and none is stored in this repository.

## Open questions

1. **No context-map row carries what this capability takes in from outside Team Management.** The demand view comes from Service usage & demand reporting (Service Management domain) and workforce planning from Talent acquisition (Management Team). No cross-domain contract was written.
2. **What makes a shortfall a staffing need** is not defined: no source gives a measure, a threshold or a period.
3. Settled; no longer open: the membership coordinator drafts the need and confirms its wording before it goes to the budget check; that is a confirmation of the record, not an approval for the team, and the need is not agreed by a consensus decision of its own (steward survey, Team Management 4, 7 December 2026; decision of 5 December 2026, Management domain map, Decisions from review).
4. Settled; no longer open: the company's workforce planning informs the team's need and binds it to nothing (Management steward survey, Human Resources 15, 7 December 2026).
5. **Which capability supplies the view of work against commitments.** The graph names the subdomain (Project management) and the contributing role, not a capability; Team capacity planning and Work-to-commitment matching both sit there.
6. **Role question, parked:** who holds the Business Support membership coordinator role is a role question for the Management domain map's open questions.
