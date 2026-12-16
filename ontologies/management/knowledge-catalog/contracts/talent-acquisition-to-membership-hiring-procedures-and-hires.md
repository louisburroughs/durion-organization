---
id: mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires
status: accepted
steward: mgmt:role/people-and-pay-framework-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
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
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 2)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 12)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-090)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-094)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-06)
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
| *Proposed.* The hiring procedures | The corporate procedures a team hires within; content Open | no | Once published. Open: where |
| The published conditions of employment | Each condition with its source; the list is Open | no | With the hiring procedures |
| The published roles and their base pay rates | Published role; published pay rate | no | On the company intranet (domain map). Not named on this row: see Open questions |
| The hire approval, or the decline and the condition it rests on | Hire approval | yes; held in Talent acquisition | After the checks that come before the agreement |
| The employee, handed back to the team | That the person is employed by Durion and is a member of the team | yes; held in Human Resources | On the first day, after eligibility is verified (new-hire-intake specification, "The team receives the new hire on the first day, after eligibility is verified"); context-map row "The hire handed over on the first day" |
| That the selected person withdrew | The fact of the withdrawal only: no reason, no other personal data (`mgmt:event/new-hire-intake/selected-person-withdrew`, from `mgmt:operation/new-hire-intake/record-withdrawal`) | yes; held in Talent acquisition | When the selected person withdraws or declines the offer before employment starts (Q-104; Board answer C-06, second confirmation cycle, 10 December 2026) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* The selected hire | The selected person's identity; which further facts is Open | yes; held in Talent acquisition once handed over | After the team's selection by consensus (hiring journey, stage 6) |
| The published role the person was selected for | Which published role | no | With the selected hire |

## Permitted interactions

A published constraint with help to meet it (the procedures, conditions, roles and pay), and a service (taking on the selected hire). The approval inside it is not a routine approval gate: it is limited by a recorded decision to published conditions of employment (Management domain map, Decisions from review, "Does new-hire intake approve the hire a team has selected?", 4 December 2026).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Talent acquisition | Publish and revise the procedures, conditions, roles and pay; make the offer of employment to the selected person, on the team's selection (decision of 4 December 2026); approve a hire against published conditions; decline where a published condition is not met | Choose, weigh or replace the person; reopen the team's choice through the offer, or offer anything but the published role, base pay and conditions; decline on any other ground; test a requirement that is not published |
| Membership & hiring (Product Team) | Select its own members by consensus within the procedures; hand over the selected hire; receive the employee | Make the offer of employment itself (the offer comes from the corporation as employer; same decision); employ the person itself or end the employment ([only the Management Team ends employment](../invariants/only-management-ends-employment.md)); hire outside the published roles and rates |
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
| Offer of employment | Management | Made by the Management Team on the team's selection; not the selection, the approval or the agreement |
| Vacancy | Management | A journey term; candidate only |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A published condition of employment is not met | `mgmt.declined.published-condition-not-met` | The team decides in its own Membership & hiring what to do with its vacancy: the hiring returns to the team's selection among the remaining candidates, and to sourcing if none is left (Product Team steward survey, Management 2) |
| The role the team wants is not published | `mgmt.not-found.role-not-published` | Requests the role; the Management Team decides (steward survey Human Resources 12) |
| *Proposed.* The procedures or the conditions are not yet defined | `mgmt.undecided.hiring-procedures-not-defined`, `mgmt.undecided.conditions-not-defined` | Stops and raises the open question |
| *Proposed.* The selection does not fit the procedures or the published rate | `mgmt.undecided.hire-outside-procedures-budget-or-rate` | Stops and raises the open question |
| The selected person withdraws before employment starts | `mgmt.withdrawn.selected-person-withdrew` | Told only that the person withdrew, Membership & hiring decides in the team whether to reopen selection or close the vacancy; the message is not part of that decision (Q-104) |

## Links

- Capability contracts on each side: [hiring-procedures](hiring-procedures.md), [role-and-pay-frameworks](role-and-pay-frameworks.md), [conditions-of-employment-publication](conditions-of-employment-publication.md), [new-hire-intake](new-hire-intake.md), [offer-of-employment](offer-of-employment.md); Product Team: [`pt:catalog/contract/member-selection-and-hiring`](../../../product-team/knowledge-catalog/contracts/member-selection-and-hiring.md)
- Specifications: [`../specifications/hiring-procedures.feature`](../specifications/hiring-procedures.feature), [`../specifications/conditions-of-employment-publication.feature`](../specifications/conditions-of-employment-publication.feature), [`../specifications/new-hire-intake.feature`](../specifications/new-hire-intake.feature), [`../../../product-team/knowledge-catalog/specifications/member-selection-and-hiring.feature`](../../../product-team/knowledge-catalog/specifications/member-selection-and-hiring.feature)
- Rules: [`../policies/hiring-within-corporate-procedures.md`](../policies/hiring-within-corporate-procedures.md), [`../policies/hire-approval-on-published-conditions.md`](../policies/hire-approval-on-published-conditions.md), [`../policies/published-roles-and-base-pay.md`](../policies/published-roles-and-base-pay.md)
- Decisions: Management domain map, Decisions from review (4 December 2026): hire approval; order of checks; eligibility timing; who makes the offer. Upstream: `mgmt:catalog/contract/enterprise-risk-to-talent-acquisition-conditions-required`

## Open questions

1. The two maps word the row differently (quoted above). The Product Team's wording does not say that the hire is approved at intake against the conditions only.
2. Neither map's row names the published roles and pay or the employee handed back. Both are supported elsewhere (domain map; intake specification), so they are listed under Exposed with that note; whether the row should name them is open.
3. What the team is told when a hire is declined, given that a check outcome is personal data (background-check entry, open question 9). "May not pass the findings of a check" is *Decided* (open register mgmt-090): only the outcome leaves the restricted store.
4. Who makes the offer to the selected person. *Decided (4 December 2026):* the Management Team, in Talent acquisition, on the team's selection; the offer carries the published role, its base pay and the published conditions of employment and does not reopen the team's choice (Management domain map, Decisions from review, "Who makes the offer to the person a team has selected: the team or the Management Team?"; Product Team domain map, the matching row). The offer goes to the selected person, not across this link, so it is not listed under Exposed; it shows under Permitted interactions. *Decided* (open register mgmt-094): the conditional offer comes first, then the checks, the approval and the agreement. Still open: what the team is told about the offer and its answer ([offer-of-employment](offer-of-employment.md), open questions).
5. Which facts about the selected person are handed over (intake entry, open question 4). How Business Support's applicant record reaches Human Resources is settled (Product Team Management 3): the team's hand-over triggers a direct transfer from Candidate screening support, on the Product Team row "Notice of the hand-over, which triggers the applicant-record transfer" and the Business Support context-map row "The selected person's applicant record ... to Talent acquisition through new-hire intake"; nothing crosses to Talent acquisition when the vacancy opens.
