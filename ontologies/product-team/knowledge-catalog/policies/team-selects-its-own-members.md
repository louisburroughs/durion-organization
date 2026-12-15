---
id: pt:catalog/policy/team-selects-its-own-members
status: accepted
steward: pt:role/membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [pt:capability/member-selection-and-hiring, pt:subdomain/membership-hiring]
rule_kind: application-policy
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-124)
---

# The team selects its own members

Selecting and hiring a Product Team's members is delegated to that team, within corporate personnel and budget procedures. The hiring decision is the team's; other teams equip, screen or employ, and do not choose the member.

## Statement

1. A Product Team selects and hires its own members, within corporate personnel and budget procedures.
2. Preliminary screening by Business Support is done at the team's request and the team makes the hiring decision.
3. The selection is a collective decision of the team, so it is made by consensus ([`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)).
4. The Management Team approves each hire at intake against specific published conditions of employment only, and does not otherwise substitute its judgment for the team's (Product Team domain map, Decisions from review).
5. The delegation covers selection and hiring. The team hands its selection over and the Management Team's Talent acquisition makes the offer. Employment itself (the offer, the employment agreement, pay and benefits, and ending employment) is not delegated to the team.

## Where it comes from

- Product Team domain map, "What the team decides, and what is reserved", delegated column: "Select and hire members within corporate personnel and budget procedures"; reserved column: "Terminate employment" (`ontologies/product-team/domain-models/domain-map.md`).
- Product Team domain map, Management domain, subdomain *Membership & hiring*: "Selecting and hiring members within corporate personnel and budget procedures".
- Management Team domain map, Human Resources: "The Management Team owns employment, payroll and benefits. Hiring decisions stay with the teams, and Business Support equips them." (`ontologies/management/domain-models/domain-map.md`).
- Business Support domain map, subdomain *Candidate screening support*: "Preliminary filtering of candidates at a team's request; the team makes the hiring decision"; scope decision on People enablement: "Hiring stays with Product Teams." (`ontologies/business-support/domain-models/domain-map.md`).
- Operating model, Product Teams table: "Select and hire team members within corporate personnel and budget procedures."

Point 3 is not stated in one sentence by any source. It follows from the domain map's "decides collectively by consensus" applied to a decision the map delegates to the team. Confirmed by the open register (pt-124, 9 December 2026): selection is always collective and never delegated to one member; the need's approval sits with the membership role (a role, not one person), the role description is agreed inside the consensus to open the vacancy, and only preparing (screening, interviewing, drafting) may be delegated, the consensus then covering the result.

## Standing of this entry

A policy, not an invariant: it is a choice of the operating model that a recorded decision could change. The domain maps it cites are themselves `status: draft`.

## Depends on rules held elsewhere

- Hire approval on published conditions only: [`../../../management/knowledge-catalog/policies/hire-approval-on-published-conditions.md`](../../../management/knowledge-catalog/policies/hire-approval-on-published-conditions.md).
- Corporate hiring procedures: [`../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md`](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md). The procedures themselves are not yet defined (Product Team domain map, open question 3).
- Published roles and base pay: [`../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md).
- Screening is advisory: [`../../../business-support/knowledge-catalog/policies/screening-is-advisory.md`](../../../business-support/knowledge-catalog/policies/screening-is-advisory.md).
- Only the Management Team ends employment: [`../../../management/knowledge-catalog/invariants/only-management-ends-employment.md`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md).

## Governs

- [`../capabilities/member-selection-and-hiring.md`](../capabilities/member-selection-and-hiring.md)
