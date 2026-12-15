---
id: tech:catalog/capability/vacancy-definition
status: accepted
steward: tech:role/membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/vacancy-definition]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - mgmt:catalog/capability/common-vacancy-definition
  - mgmt:catalog/specification/common-vacancy-definition
  - mgmt:catalog/contract/common-vacancy-definition
---

# Vacancy definition

Describing the role the team needs to fill and asking for the vacancy to be opened under the corporate hiring procedures. It is the Technical Team's step between agreeing that it will open a vacancy and the sourcing of candidates.

## Where it sits

Subdomain **Membership & hiring**, in the Technical Team's **Team Management** domain (Technical domain map, Decisions from review, 5 December 2026: "*Vacancy definition* added as candidate capabilities in Membership & hiring"). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to no subdomain other than its own.

## Roles

- **Accountable:** Membership coordinator (`tech:role/membership-coordinator`).
- **Contributing:** none in the graph.
- **In `tech:journey/member-hiring`, stage 3:** Consensus facilitator (`tech:role/consensus-facilitator`), Membership coordinator, and the Management Team's People and pay framework steward (`mgmt:role/people-and-pay-framework-steward`).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI drafts the role description from the identified need; the team approves it before asking for the vacancy to be opened. Mirrors Business Support's filler of the same slot (decision of 5 December 2026 that every team fills every slot); not yet reviewed by the team's domain agent."

## Fills the slot

It fills the slot **Vacancy definition (common)** (`mgmt:capability/common-vacancy-definition`; graph edge `is_a`) of the common shape *Hiring a team member* (`mgmt:journey/common-member-hiring`), at stage 3.

- Entry: [Vacancy definition (common)](../../../management/knowledge-catalog/capabilities/common-vacancy-definition.md)
- Specification: [`common-vacancy-definition.feature`](../../../management/knowledge-catalog/specifications/common-vacancy-definition.feature)
- Contract: [`common-vacancy-definition`](../../../management/knowledge-catalog/contracts/common-vacancy-definition.md)

The slot's entry, specification and contract govern. This entry adds only the Technical Team's bindings and recorded differences; it has no specification, contract or tool design of its own, and it restates none of the slot's rules.

## This team's bindings

- **"The team"** is the Technical Team.
- **The team's membership role** (accountable in the slot) is the Membership coordinator (`tech:role/membership-coordinator`).
- **The team's budget role** does not stand in this capability: the graph gives it no contributing role, as the slot has none.
- **The Management Team role that keeps the hiring procedures and the role and pay frameworks** is the People and pay framework steward (`mgmt:role/people-and-pay-framework-steward`; journey stage 3).
- **"A need for a new member"** in the slot is the **staffing need** in the Technical Team's glossary, stated in [Staffing needs planning](staffing-needs-planning.md).
- **Capabilities it meets** in `tech:journey/member-hiring` (graph only):
  - stage 2, whose result the slot depends on: Operating budget planning (`tech:capability/operating-budget-planning`), which fills the slot Operating budget planning (common);
  - stage 3, used alongside it: Consensus decision-making (`tech:capability/consensus-decision-making`), which fills the slot Consensus decision-making (common); and, from the shape, the Management Team's Hiring procedures, Role and pay frameworks and Conditions of employment publication;
  - stage 4, which follows: Business Support's Recruiting partner search, Recruiting partner engagement support, Application intake and Applicant record keeping.
- **Where a failed consensus to open goes** is bound in the Technical Team context map: "Consensus facilitation when the team's own hiring consensus fails" (Business Support Team, with Consensus decisions & escalation) and "Hiring decisions escalated when consensus is still not reached after facilitation" (Management Team). Both rows sit with Consensus decisions & escalation, not with this capability.
- **Other journeys:** none. Only `tech:journey/member-hiring` uses it.

## Recorded differences

None. The journey's `props.deviations` hold three differences, all of kind `add-capability` (Mentor capacity monitoring and Responsibility cover planning at the stage `need`; Conduct and conflict-of-interest application at the stage `selection`); none touches this capability or its stage.

The stage's name in this team, "Consensus agreement to open the position, and opening of the vacancy within corporate hiring procedures", differs in wording from the shape's; it is not a recorded difference (common entry, Differences, 7).

## Open questions

1. **The mode is mirrored, not the team's own.** The graph says so. Read here for bindings only: nothing in the Technical Team's domain map, context map or journey map supports or contradicts the mirrored mode. Whether the approval of the role description is the Membership coordinator's or the team's is the slot's open question (common entry, Differences, 3, and open question 4).
2. **No context-map row** links the Technical Team's Membership & hiring with Talent acquisition for the hiring procedures and the role and pay frameworks the vacancy follows; the Technical Team map's only Membership & hiring row is a member's resignation. The same gap is recorded for the hand-over ([Hiring within corporate procedures](hiring-within-corporate-procedures.md), open question 1).
3. **Sourcing.** The journey records as a gap at stage 4 whether the Technical Team posts and sources candidates itself or relies on Talent acquisition for the corporate posting; so to whom a defined vacancy goes next in this team is not recorded.
4. **Whether "position" in the stage's name** means anything other than the vacancy is not recorded (common entry, Differences, 7).
5. **Mentor capacity in the role description.** The team's staffing need includes "enough experienced mentors" (Staffing needs planning). Whether a vacancy for a mentor is described differently from any other published role has no source.
6. **Role question, parked:** who holds the Membership coordinator role is a role question for the Management domain map's open questions.
