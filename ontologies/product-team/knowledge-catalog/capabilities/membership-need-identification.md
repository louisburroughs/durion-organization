---
id: pt:catalog/capability/membership-need-identification
status: accepted
steward: pt:role/membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/membership-need-identification]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - mgmt:catalog/capability/common-need-identification
  - mgmt:catalog/specification/common-need-identification
  - mgmt:catalog/contract/common-need-identification
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 15)
---

# Membership need identification

Working out which skills and roles the team lacks, from its work and its members' commitments, and stating the need for a new member. It is the Product Team's version of the first step of hiring a team member.

This is a **binding entry**. The capability fills a slot of the common shape *Hiring a team member* (`mgmt:journey/common-member-hiring`); the slot's files govern, and this entry adds only what is the Product Team's own.

## Where it sits

Subdomain **Membership & hiring**, in the Product Team's **Management** domain (the team's own self-management, not the Management Team). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to no other subdomain.

## Roles

- **Accountable:** Membership coordinator (`pt:role/membership-coordinator`).
- **Contributing:** the graph names none for this capability.
- **In the hiring journey, stage 1:** TMLU steward (`pt:role/tmlu-steward`) and Membership coordinator are the stage's roles.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**, provider **in-house**. Reason given there: "AI can derive skill gaps from work and commitment data; the team states the need. Mirrors Business Support's filler of the same slot (decision of 5 December 2026 that every team fills every slot); not yet reviewed by the team's domain agent."

The mode is the filler's, not the slot's: a slot has no mode. In the Product Team, "human-approved" means the Membership coordinator approves the drafted need before it goes to the budget check (steward survey, Management 1, 7 December 2026). This approval is a recorded deviation of the Product Team's hiring journey from the shape; in the Management, Business Support and Technical Teams no role approves a drafted need (Team Management 15, narrowed to them; The Board, round 5b, 15 December 2026). See Recorded differences.

## Fills the slot

`pt:capability/membership-need-identification` `is_a` `mgmt:capability/common-need-identification`. These govern:

- Entry: [Need identification (common)](../../../management/knowledge-catalog/capabilities/common-need-identification.md)
- Specification: [`common-need-identification.feature`](../../../management/knowledge-catalog/specifications/common-need-identification.feature)
- Contract: [`common-need-identification.md`](../../../management/knowledge-catalog/contracts/common-need-identification.md) (draft)

This capability has no specification, contract or tool design of its own. The slot's starts, ends, exceptions and rules are not restated here.

## This team's bindings

| In the slot | In the Product Team |
| --- | --- |
| "The team" | A Product Team: any one of them, since this ontology describes how every Product Team runs. |
| The team's membership role (accountable) | Membership coordinator (`pt:role/membership-coordinator`), which the graph has this capability `owned_by`. |
| The team's role that holds the view of work against members' commitments (contributing) | Not bound in the graph: no role `relates_to` this capability. The journey's stage 1 lists the TMLU steward (`pt:role/tmlu-steward`) beside the Membership coordinator (open question 2). |
| "A need for a new member" | *Membership need* (Product Team glossary). |
| Stage 1 (`need`) | `pt:journey/member-hiring`, stage 1, "Identification of the membership need". |
| The people strategy and workforce plan (Talent acquisition, Management Team) | May inform the team's need; it binds the team to nothing, and the team states its need itself (Management steward survey, Human Resources 15, 7 December 2026). |

Other Product Team capabilities it meets, from the graph:

- **Responsibility allocation** (`pt:capability/responsibility-allocation`), used in the same stage: see Recorded differences.
- **Operating budget planning** (`pt:capability/operating-budget-planning`): this capability `precedes` it. "The budget check starts from a stated need" (graph, basis: Management domain map, decisions of 5 December 2026).

The graph holds no other edge from or to this capability.

## Recorded differences

Two:

- **The Membership coordinator approves the drafted need.** The shape has no approval step, and in the other three teams no role approves a drafted need. The Product Team's approval is a deliberate deviation from the shape (The Board, round 5b, 15 December 2026; steward survey, Management 1; pt-124; R-34). It is a difference of this capability; whether it is yet in the journey's `props.deviations` is for the graph.
- **Stage 1 adds Responsibility allocation** (`pt:capability/responsibility-allocation`). Reason: "The team's own capability, used in this stage alongside the shape's." Decision: "Deliberate difference: Management domain map, Decisions from review, 5 December 2026."

The second is a difference of the stage, not of this capability. The graph holds no typed edge between the two capabilities, so how they meet inside stage 1 is open (open question 3).

## Used by

- `pt:journey/member-hiring`, "Hiring a team member", stage 1, Identification of the membership need.

## Personal data

As the slot's entry says: a stated membership need names skills, roles and responsibilities, never a person. Members' commitments come from their TMLUs; the team keeps its own TMLU records ([The team keeps its own TMLU records](../policies/team-keeps-its-own-tmlu-records.md)) and none is stored in this repository.

## Open questions

The slot's open questions apply and are not repeated. The Product Team's own:

1. Settled; no longer open: **what a person approves.** The membership role in Membership & hiring (here the Membership coordinator, a candidate role; confirmed by The Board, R-34, third open register, 10 December 2026, with no new role) approves the drafted need; the need still has no consensus decision of its own (steward survey, Management 1, 7 December 2026; decision of 5 December 2026). The slot's specification has no approval step, and that stands: the Product Team's approval is a recorded deviation from the shape, and in the other three teams no role approves a drafted need (Team Management 15, narrowed to them; The Board, round 5b, 15 December 2026).
2. **The contributing role.** Which Product Team role holds the view of work against members' commitments for this capability is not in the graph. The stage lists the TMLU steward; no `relates_to` edge binds it here.
3. **How this capability meets Responsibility allocation in stage 1.** The slot's entry notes that a Product Team works the need out from "a responsibility no present member takes"; the graph has no typed edge between the two capabilities, so which comes first, or whether one needs the other, is not recorded.
4. **This review.** The graph marks the filler as "not yet reviewed by the team's domain agent". This entry binds it as the graph has it; the description, the mode and the owner role are unchanged and stay candidates.
5. **Role question, parked:** who holds the Membership coordinator role is a role question for the Management domain map's open questions.
