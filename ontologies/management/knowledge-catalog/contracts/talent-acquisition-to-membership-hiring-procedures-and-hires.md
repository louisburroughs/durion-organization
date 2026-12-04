---
id: mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/talent-acquisition
  to: pt:subdomain/membership-hiring
  carries: "Hiring procedures and published conditions of employment out; hires the team has selected back, approved at intake against those conditions only"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes: [mgmt:subdomain/talent-acquisition, pt:subdomain/membership-hiring]
sources:
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md
  - mgmt:catalog/policy/hiring-within-corporate-procedures
  - mgmt:catalog/policy/hire-approval-on-published-conditions
  - mgmt:catalog/policy/published-roles-and-base-pay
  - pt:catalog/policy/team-selects-its-own-members
---

# Talent acquisition to Membership & hiring, hiring procedures and hires: cross-domain contract

Promises every Product Team the published procedures and conditions it hires within, and promises that the person it selects is approved against those conditions only, employed by the corporation and handed back as an employee.

## Context-map link realized

The two maps word the link differently; both are quoted and neither is chosen (see Open questions).

- Management context map, "Other Durion teams" (`ontologies/management/domain-models/context-map.md`): Product Teams | Talent acquisition | "Hiring procedures and published conditions of employment out; hires the team has selected back, approved at intake against those conditions only" | Two-way.
- Product Team context map, section 4, Management Team (`ontologies/product-team/domain-models/context-map.md`): Membership & hiring | "hiring procedures & conditions ⇄ hires" | Two-way.

## Owner

Talent acquisition (Human Resources, Management Team) owns the meaning of the hiring procedures, the published conditions of employment, the published roles and pay, and the hire approval. Membership & hiring (Product Team) is its customer, and owns the selection ([the team selects its own members](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md)).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The hiring procedures | The corporate procedures a team hires within; content Open | no | Once published. Open: where |
| The published conditions of employment | Each condition with its source; the list is Open | no | With the hiring procedures |
| The published roles and their base pay rates | Published role; published pay rate | no | On the company intranet (domain map). Not named on this row: see Open questions |
| The hire approval, or the decline and the condition it rests on | Hire approval | yes; held in Talent acquisition | After the checks that come before the agreement |
| The employee, handed back to the team | That the person is employed by Durion and is a member of the team | yes; held in Human Resources | When intake is complete. Named in the intake specification, not on this row |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The selected hire | The selected person's identity; which further facts is Open | yes; held in Talent acquisition once handed over | After the team's selection by consensus (hiring journey, stage 6) |
| The published role the person was selected for | Which published role | no | With the selected hire |

## Permitted interactions

A published constraint with help to meet it (the procedures, conditions, roles and pay), and a service (taking on the selected hire). The approval inside it is not a routine approval gate: it is limited by a recorded decision to published conditions of employment (Management domain map, Decisions from review, "Does new-hire intake approve the hire a team has selected?", 4 December 2026).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Talent acquisition | Publish and revise the procedures, conditions, roles and pay; approve a hire against published conditions; decline where a published condition is not met | Choose, weigh or replace the person; decline on any other ground; test a requirement that is not published |
| Membership & hiring (Product Team) | Select its own members by consensus within the procedures; hand over the selected hire; receive the employee | Employ the person itself or end the employment ([only the Management Team ends employment](../invariants/only-management-ends-employment.md)); hire outside the published roles and rates |
| Either side | | Pass the findings of a check across this link: only the approval or the decline and its condition cross |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Hiring procedures | Management | Content not yet defined |
| Published conditions of employment | Management | List not yet defined |
| Published role; Base pay; Published pay rate | Management | "Role" here is not a role-map role |
| Selected hire | Management | Paired with Selection (of a member) |
| Selection (of a member) | Product Team | Distinct from employment and from the hire approval |
| Hire approval | Management | Never weighs the team's choice |
| Vacancy | Management | A journey term; candidate only |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A published condition of employment is not met | `mgmt.declined.published-condition-not-met` | The team decides what to do with its vacancy; what happens to the vacancy and the selection is Open |
| The role the team wants is not published | `mgmt.not-found.role-not-published` | Stops; whether a team may request a role is Open |
| The procedures or the conditions are not yet defined | `mgmt.undecided.hiring-procedures-not-defined`, `mgmt.undecided.conditions-not-defined` | Stops and raises the open question |
| The selection does not fit the procedures, the team budget or the published rate | `mgmt.undecided.hire-outside-procedures-budget-or-rate` | Stops and raises the open question |
| The selected person withdraws before employment starts | `mgmt.withdrawn.selected-person-withdrew` | Open |

## Links

- Capability contracts on each side: [hiring-procedures](hiring-procedures.md), [role-and-pay-frameworks](role-and-pay-frameworks.md), [conditions-of-employment-publication](conditions-of-employment-publication.md), [new-hire-intake](new-hire-intake.md); Product Team: `pt:catalog/contract/member-selection-and-hiring` (expected id)
- Specifications: [`../specifications/hiring-procedures.feature`](../specifications/hiring-procedures.feature), [`../specifications/conditions-of-employment-publication.feature`](../specifications/conditions-of-employment-publication.feature), [`../specifications/new-hire-intake.feature`](../specifications/new-hire-intake.feature), [`../../../product-team/knowledge-catalog/specifications/member-selection-and-hiring.feature`](../../../product-team/knowledge-catalog/specifications/member-selection-and-hiring.feature)
- Rules: [`../policies/hiring-within-corporate-procedures.md`](../policies/hiring-within-corporate-procedures.md), [`../policies/hire-approval-on-published-conditions.md`](../policies/hire-approval-on-published-conditions.md), [`../policies/published-roles-and-base-pay.md`](../policies/published-roles-and-base-pay.md)
- Decisions: Management domain map, Decisions from review (4 December 2026): hire approval; order of checks; eligibility timing. Upstream: `mgmt:catalog/contract/enterprise-risk-to-talent-acquisition-conditions-required` (expected id)

## Open questions

1. The two maps word the row differently (quoted above). The Product Team's wording does not say that the hire is approved at intake against the conditions only.
2. Neither map's row names the published roles and pay or the employee handed back. Both are supported elsewhere (domain map; intake specification), so they are listed under Exposed with that note; whether the row should name them is open.
3. What the team is told when a hire is declined, given that a check outcome is personal data (background-check entry, open question 9). "May not pass the findings of a check" is *Proposed:* from "personal data stays inside this domain" (Management domain map).
4. Who makes the offer to the selected person: the team or Talent acquisition (intake entry, open question 2; Product Team entry, open question 2).
5. Which facts about the selected person are handed over, and how Business Support's applicant record of that person reaches Human Resources: no context-map row carries it (intake entry, open question 4).
