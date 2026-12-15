---
id: tech:catalog/capability/staffing-needs-planning
status: accepted
steward: tech:role/membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/staffing-needs-planning]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - mgmt:catalog/capability/common-need-identification
  - mgmt:catalog/specification/common-need-identification
  - mgmt:catalog/contract/common-need-identification
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 15)
---

# Staffing needs planning

Working out which skills and how many members the team needs, including enough experienced mentors. In hiring it is the Technical Team's step that turns a gap in its membership into a stated staffing need.

## Where it sits

Subdomain **Membership & hiring**, in the Technical Team's **Team Management** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to the Technical Team's Talent Development domain ("statement of mentor and capability needs") and to Talent acquisition in the Management Team ("people strategy and workforce planning").

## Roles

- **Accountable:** Membership coordinator (`tech:role/membership-coordinator`).
- **Contributing:** Talent pathway steward (`tech:role/talent-pathway-steward`): "Statement of mentor capacity and capability needs". Work coordinator (`tech:role/work-coordinator`): "Workload view from the team's planned work". Team budget steward (`tech:role/team-budget-steward`): "Budget limits on the size of the team" (see Open questions 2).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "AI can analyse workload and skill gaps, but judging needed skills and mentor capacity depends on members' knowledge of the team."

## Fills the slot

It fills the slot **Need identification (common)** (`mgmt:capability/common-need-identification`; graph edge `is_a`) of the common shape *Hiring a team member* (`mgmt:journey/common-member-hiring`), at stage 1.

- Entry: [Need identification (common)](../../../management/knowledge-catalog/capabilities/common-need-identification.md)
- Specification: [`common-need-identification.feature`](../../../management/knowledge-catalog/specifications/common-need-identification.feature)
- Contract: [`common-need-identification`](../../../management/knowledge-catalog/contracts/common-need-identification.md)

The slot's entry, specification and contract govern. This entry adds only the Technical Team's bindings and recorded differences; it has no specification, contract or tool design of its own, and it restates none of the slot's rules.

## This team's bindings

- **"The team"** is the Technical Team.
- **The team's membership role** (accountable in the slot) is the Membership coordinator (`tech:role/membership-coordinator`).
- **The role that holds the view of work against members' commitments** (contributing in the slot) is the Work coordinator (`tech:role/work-coordinator`).
- **Roles this team adds:** Talent pathway steward and Team budget steward, as contributing roles (graph; above).
- **"Membership need"** in the slot is the **staffing need** in the Technical Team's glossary.
- **The views the need is worked out from** (the slot's first input, "bound per team"), as far as the graph shows them: the workload view from the team's planned work (Work coordinator; Project management), the statement of mentor capacity and capability needs (Talent pathway steward; Talent Development domain), and cover gaps that need a new member (Membership coordinator's intake from Responsibility cover planning; Responsibilities & TMLUs).
- **Workforce planning for the company** (the slot's second input) is Talent acquisition's, in the Management Team (graph relation). The people strategy and workforce plan are agreed by Management Team consensus alone; they inform the Technical Team and bind it in nothing, so the team's staffing need is its own (Management decisions from the steward survey, Human Resources 15). The Technical Team context map has no row that carries it.
- **Capabilities of this team it meets** in `tech:journey/member-hiring` (graph only):
  - stage 1, used alongside it: Mentor capacity monitoring (`tech:capability/mentor-capacity-monitoring`) and [Responsibility cover planning](responsibility-cover-planning.md) (`tech:capability/responsibility-cover-planning`);
  - stage 2, where the stated need goes: Operating budget planning (`tech:capability/operating-budget-planning`), which fills the slot Operating budget planning (common);
  - stage 3, where the team decides on opening a vacancy: Consensus decision-making (`tech:capability/consensus-decision-making`) and [Vacancy definition](vacancy-definition.md).
- **Other journeys that use it** (none taken through phase 5): `tech:journey/staffing-plan-review` (stage 1), `tech:journey/mentor-capacity` (stage 2), `tech:journey/graduate-and-developing-employee-placement` (stage 2), `tech:journey/single-holder-cover-review` (stage 4), `tech:journey/member-resignation` (stage 6), `tech:journey/membership-adjustment-after-transfer` (stage 5), `tech:journey/operating-budget-cycle` (stage 1); and, in the Management graph, `mgmt:journey/people-strategy-and-workforce-planning` (stage 2) and `mgmt:journey/new-role-request` (stage 1). The slot's files are written for the hiring shape only; whether they hold in these journeys was not examined.

## Recorded differences

None changes this capability. The journey's `props.deviations` record two differences in its stage (`need`), both of kind `add-capability`, each with the decision "Deliberate difference: Management domain map, Decisions from review, 5 December 2026":

- Mentor capacity monitoring (`tech:capability/mentor-capacity-monitoring`) is used in the stage alongside it.
- Responsibility cover planning (`tech:capability/responsibility-cover-planning`) is used in the stage alongside it.

## Open questions

1. **The graph description is wider than the slot.** "Which skills and how many members the team needs, including enough experienced mentors" describes a staffing plan for the whole team; the slot is about one need for a new member. Whether one capability does both, or the plan belongs to `tech:journey/staffing-plan-review` only, is not recorded.
2. **The Team budget steward's contribution** ("Budget limits on the size of the team") is a graph candidate. It is not a budget check of the hire and not a confirmation: the check is the team's own, at stage 2, in Operating budget planning, and nobody confirms or approves it (Management domain map, Decisions from review, 5 December 2026). Whether the contribution stays at stage 1 is open; the slot has no budget role here.
3. **A consensus on the staffing plan.** `tech:journey/staffing-plan-review`, which hands to the hiring journey, has a stage "Team agreement of the staffing plan" before any budget check of a hire. The decision of 5 December 2026 is that the need is not agreed by a consensus of its own before the budget check. Whether agreeing a staffing plan is such a consensus is not recorded.
4. **No context-map row** carries workforce planning in from Talent acquisition, or the statement of mentor and capability needs in from the Talent Development domain (the Team Management subdomains have no recorded links inside the team).
5. **The slot's open question on approval of the drafted need** (common entry, open question 3) does not arise from this filler's mode: AI-assisted has no approval step. No source asks for one here.
6. **Role question, parked:** who holds the Membership coordinator role is a role question for the Management domain map's open questions.
