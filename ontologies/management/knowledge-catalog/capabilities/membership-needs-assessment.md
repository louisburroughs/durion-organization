---
id: mgmt:catalog/capability/membership-needs-assessment
status: accepted
steward: mgmt:role/management-membership-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/membership-needs-assessment]
sources:
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/capability/common-need-identification
  - mgmt:catalog/specification/common-need-identification
  - mgmt:catalog/contract/common-need-identification
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 6, 14, 15)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-011)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 1)
---

# Membership needs assessment

Working out which roles and skills the Management Team lacks before it opens a search for a new member. It is the Management Team's version of the first step of hiring a team member.

This is a **binding entry**. The capability fills a slot of the common shape *Hiring a team member* (`mgmt:journey/common-member-hiring`); the slot's files govern, and this entry adds only what is the Management Team's own.

## Where it sits

Subdomain **Membership & hiring**, in the Management Team's **Team Management** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to one other subdomain of the same domain: **Responsibilities & TMLUs**, "view of which responsibilities are uncovered".

## Roles

- **Accountable:** Management Team membership steward (`mgmt:role/management-membership-steward`).
- **Contributing:** Management Team responsibilities steward (`mgmt:role/management-responsibilities-steward`): "View of uncovered responsibilities".
- **In the hiring journey, stage 1:** the same two roles are the stage's roles.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "AI can map responsibilities against skills held, but members judge what the team actually lacks and can afford."

The mode is the filler's, not the slot's: a slot has no mode. The reason's "and can afford" predates the decision of 5 December 2026 on the order of hiring: whether the planned hire fits the budget is checked afterwards, at stage 2, in Operating budget planning, and is no part of this capability (open question 1).

## Fills the slot

`mgmt:capability/membership-needs-assessment` `is_a` `mgmt:capability/common-need-identification`. These govern:

- Entry: [Need identification (common)](common-need-identification.md)
- Specification: [`common-need-identification.feature`](../specifications/common-need-identification.feature)
- Contract: [`common-need-identification.md`](../contracts/common-need-identification.md) (draft)

This capability has no specification, contract or tool design of its own. The slot's starts, ends, exceptions and rules are not restated here.

## This team's bindings

| In the slot | In the Management Team |
| --- | --- |
| "The team" | The Management Team, for its own membership. |
| The team's membership role (accountable) | Management Team membership steward (`mgmt:role/management-membership-steward`), which the graph has this capability `owned_by`. |
| The team's role that holds the view of work against members' commitments (contributing) | Management Team responsibilities steward (`mgmt:role/management-responsibilities-steward`), which `relates_to` this capability for the view of uncovered responsibilities. The graph binds a view of responsibilities, not of work against commitments (open question 2). |
| "A need for a new member" | *Membership need* (Management glossary). No role approves it; it goes straight to the team's own budget check (steward survey decision, Team Management 15). |
| Where a gap comes from | A gap from the coverage review or a departure reaches this capability only when reallocation has not closed it (steward survey decisions, Team Management 5 and 6). |
| Stage 1 (`need`) | `mgmt:journey/mgmt-member-hiring`, stage 1, "Identification of the membership need". |

Other Management Team capabilities it meets, from the graph (typed edges: Responsibility coverage review `precedes` it, Responsibility allocation `precedes` it, and it `precedes` Workforce planning):

- **Responsibility coverage review** (`mgmt:capability/responsibility-coverage-review`), used in the same stage: see Recorded differences.
- **Operating budget planning** (`mgmt:capability/operating-budget-planning`), stage 2, after it by the shape's order.

## Recorded differences

One, from the journey's `props.deviations`:

- **Stage 1 adds Responsibility coverage review** (`mgmt:capability/responsibility-coverage-review`). Reason: "The team's own capability, used in this stage alongside the shape's." Decision: "Deliberate difference: Management domain map, Decisions from review, 5 December 2026."

It is a difference of the stage, not of this capability: the slot is filled as written. In the graph Responsibility coverage review `precedes` this capability, as does Responsibility allocation, and this capability `precedes` Workforce planning (open question 3).

## Used by

- `mgmt:journey/mgmt-member-hiring`, "Hiring a Management Team member", stage 1, Identification of the membership need.
- Also, in the graph, not taken through phase 5: `mgmt:journey/mgmt-responsibility-coverage-cycle` (stage 5), `mgmt:journey/mgmt-member-departure-handover` (stage 7), `mgmt:journey/mgmt-key-person-dependency` (stage 4), `mgmt:journey/new-role-request` (stage 1) and `mgmt:journey/people-strategy-and-workforce-planning` (stage 2).

## Personal data

As the slot's entry says: a stated membership need names skills, roles and responsibilities, never a person. The view of uncovered responsibilities can show which member carries what; it is held in Responsibilities & TMLUs, and nothing about a person is stored in this repository. Management Team members have TMLUs (Coaching & Advice 13; Q-001, 10 December 2026).

## Open questions

The slot's open questions apply and are not repeated. The Management Team's own:

1. **"And can afford".** The graph's mode reason has members judge what the team "can afford" inside this capability. By the decision of 5 December 2026 the need is stated first and the team's own budget check follows at stage 2. This entry follows the decision; the graph's reason is to be corrected.
2. **Which view the need is worked out from.** The graph binds the view of uncovered responsibilities. Whether the Management Team work coordinator's view of work against members' commitments (Project management) is also an input is not in the graph.
3. Settled in the graph: Responsibility coverage review `precedes` this capability.
4. **Workforce planning.** The journey is handed from "Workforce planning (mgmt-human-resources, Talent acquisition)" and this capability is used in the people-strategy journey; how the corporation's workforce plan bears on the Management Team's own need is not recorded (slot entry, open question 2). No context-map row joins Talent acquisition to the team's own Membership & hiring for it.
5. *Settled (Team Management 14, as corrected by Board answer 1, open register mgmt2-011, 10 December 2026):* a founder is not hired. When a founder leaves, the board appoints the successor CEO or CTO (in Governance), and the Management Team's hiring journey assists and gives the board its view. For any other C-suite role, held as a regular team member, the need is stated here as for any member, within a role the board has set. Confirmed on 10 December 2026 (second open register, Confirmation 1): stating the need is one of the steps that assist the board's appointment.
6. **Role question, parked:** who holds the Management Team membership steward role (Management domain map, open question 7).
