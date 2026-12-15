---
id: mgmt:catalog/capability/technical-team-placement
status: accepted
steward: mgmt:role/people-and-pay-framework-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/technical-team-placement]
sources:
  - ontologies/management/domain-models/domain-map.md (Human Resources, Talent acquisition; Decisions from review, 5 December 2026, hiring ends where the shape ends)
  - ontologies/management/domain-models/context-map.md (Other Durion teams, Technical Team and Talent acquisition)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md (Management Team, Onboarding & capability assessment)
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 8)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 9)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 7)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 1)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L1)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L2)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-062)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-063)
---

# Technical Team placement

Places new hires and developing employees in the Technical Team, so that it can develop them. The placement is the Management Team's act; welcoming, assessing and developing the placed person is the Technical Team's work.

## Where it sits

Talent acquisition subdomain, Human Resources domain, Management Team (Management domain map: "placing new hires and developing employees in the Technical Team"). A subdomain says where the responsibility lives; it does not act. The employment record and the employment agreement sit in Employment & separation; pay and reward decisions sit in Talent retention. Receipt and development of placed people sit in the Technical Team's Talent Development domain (graph edge), in Onboarding & capability assessment (Technical context map).

## Roles

- Accountable: People and pay framework steward (`mgmt:role/people-and-pay-framework-steward`).
- Contributing: Employment and separation officer (`mgmt:role/employment-and-separation-officer`): update of the employment record and work location on placement.
- In the journeys that use it: the Technical Team's Talent pathway steward (identification of the person to place) and Membership coordinator (agreement of the placement with the Technical Team), both in `mgmt:journey/technical-team-placement`; the Onboarding guide receives the placed person (`tech:journey/new-hire-onboarding-and-assessment`).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: placing a person depends on judgement about their development and on agreement with the Technical Team; AI can prepare the options. A role holder decides the placement; prepared options place nobody.

## Starts when

A new hire or an existing employee is to be developed through the Technical Team (trigger of `mgmt:journey/technical-team-placement`). In `tech:journey/new-hire-onboarding-and-assessment` it is stage 1, beside new-hire intake.

## Ends when

The person is placed in the Technical Team, the placed person has been passed to the Technical Team for onboarding, and the placement has been passed on for the employment record to be updated. The Management journey words the outcome as "the person is placed in the Technical Team, with their employment record and pay updated"; what is updated is open (open questions 4 and 5).

## Exceptions

Settled by recorded decisions:

- The role holder decides the placement (unchanged). The Technical Team then admits the placed person by consensus, as "admission to the team"; admission is not a selection and carries no comparison, vacancy, applicant record or screening (conflict 7).
- A declined placement returns to this capability, as an uncompleted placement (point 1). The role holder decides again: another placement, or the person stays where they are. The person's employment is unchanged, and Employment & separation holds the record only. The Technical Team records the decline with a team-level reason and no comparison of people, in its capability *Placed person admission* (`tech:capability/placed-person-admission`, Membership & hiring), which reaches the decision through consensus decision making and gives a decline to this capability (L1). The decline record is the team-level reason only, not a profile of the person, and a declined person is not marked unfit. No applicant record is created, and the person is not put on a Technical journey on a decline. A further placement into the same team is a new admission consensus, not an appeal.
- The Technical Team's record of a decline states whether it would consider another ask and what would have to change (L2). This capability does not put the same person to the same team again unless the ask states what has changed against that record; the role holder may still place the person in another team or leave the person where they are. The rule limits the asking, not the person, and keeps no count of declines. Any limit or waiting period is the Technical Team's policy content and is not set here.
- The graph keeps `mgmt:journey/technical-team-placement` linear, with no new edge or property type: the return of a declined placement is stated in the text of stage 2, which says a decline returns the person to stage 1 and starts nothing, and that a further ask follows the repeat-ask rule above (open register mgmt-062). This capability `precedes` `tech:capability/placed-person-admission`; the Technical graph keeps admission `triggers` this capability for the decline (mgmt-063).
- A placed person needs no further selection by the Technical Team; a hire the Technical Team selected itself reaches new-hire intake by the Product Team's route and skips placement (steward survey Human Resources 8).
- Graduates go to Talent acquisition (steward survey Human Resources 8).
- The Technical Team's assessments, plans and findings about a placed person stay with that team; only outcomes that change the person's role cross to Human Resources by name (steward survey Human Resources 9).

Not settled; each is an open question:

- A developing employee is proposed for placement, and it is not decided who may propose it or with whose consent (gap in `mgmt:journey/technical-team-placement` stage 1).
- The person leaves, or the placement is withdrawn, before the person is handed to the Technical Team.
- A member removed from a Product Team, or a returning transferred member, is put forward for placement; no source says whether such a person comes to the Technical Team (gap in `tech:journey/developing-employee-placement` stage 1).

## Rules it depends on

- [Only the Management Team ends employment](../invariants/only-management-ends-employment.md) (Management Team, draft): a placement makes and ends no employment; a developing employee stays an employee.
- [Published roles and base pay](../policies/published-roles-and-base-pay.md) (Management Team, draft): a placed person's base pay stays the published rate for the published role held; the work location is a fact of its own in the employment record.
- [Hiring within corporate procedures](../policies/hiring-within-corporate-procedures.md) (Management Team, draft): a new hire arrives as a person taken on under it.
- "Hiring ends where the shape ends, for every team": placement is a journey of its own, not a stage of hiring (Management domain map, Decisions from review, 5 December 2026). A recorded decision; no catalog entry.
- "Selecting and hiring the team's own members" sits in the Technical Team's Membership & hiring (Technical domain map). Recorded, with no catalog entry; a placed person needs no further selection by the Technical Team (steward survey Human Resources 8; admission by consensus, conflict 7). See also the Technical Team's [transfer needs selection by the receiving team](../../../technical/knowledge-catalog/policies/transfer-needs-selection-by-the-receiving-team.md), which covers a transfer out of the Technical Team, not a placement into it.
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded, with no catalog entry: a placement tells the Technical Team about a person, and which facts may cross is open (open question 3).

No rule was written for this capability: no domain map, decision or operating-model line states one beyond where the placement sits.

## Used by

- `tech:journey/new-hire-onboarding-and-assessment`, stage 1, "Placement of the new hire with the team".
- `mgmt:journey/technical-team-placement`, stages 1 and 2.
- `tech:journey/graduate-intake`, stage 2; `tech:journey/developing-employee-placement`, stage 1; `tech:journey/graduate-and-developing-employee-placement`, stage 1.
- `pt:journey/technical-team-member-selection`, stage 3.
- `mgmt:journey/new-hire-employment` hands on to it.

## Specification

[`../specifications/technical-team-placement.feature`](../specifications/technical-team-placement.feature)

## Contract

[`../contracts/technical-team-placement.md`](../contracts/technical-team-placement.md) (draft). Cross-domain contract for the hand-over to the Technical Team: [`../contracts/talent-acquisition-to-onboarding-capability-assessment-placed-people.md`](../contracts/talent-acquisition-to-onboarding-capability-assessment-placed-people.md) (draft).

## Open questions

1. **Closed** (steward survey Human Resources 8): a placed person needs no further selection by the Technical Team, and a self-selected Technical Team hire skips placement. The Technical Team's own files still state the old gap (`tech-team-management`, `tech-talent-development`).
2. Who proposes a developing employee for placement, and with whose consent (the employee's, the present team's, the Technical Team's). Not decided. What makes an employee a "developing employee" is not defined in any source.
3. Which facts about the placed person are handed to the Technical Team, given that personal data stays inside Human Resources. Only that the person is placed, and whether as a new hire or a developing employee, is stated here. In the other direction it is settled that only role-changing outcomes come back by name (steward survey Human Resources 9).
4. What a placement changes in the employment record and the employment agreement (the team the person is a member of; the work location for a remote workforce; a term of the agreement). The graph names the update; no source says what it holds.
5. Whether a placement changes pay. The Management journey's outcome says "pay updated" and hands on to a pay change after advancement; base pay is the published rate for the published role held, and pay and reward decisions sit in Talent retention. Whether a placed person's published role changes on placement is not recorded.
6. The order of new-hire intake and placement for a new hire: whether a placement may be decided before the person is employed (a person hired for the Technical Team), or only afterwards. The Technical journey lists both in one stage; the Management journey *Employing a person a team has selected* hands on to placement.
7. Whether a member removed from a Product Team, or a returning transferred member, is placed in the Technical Team.
8. How a placement ends (advancement, transfer to a Product Team, or otherwise), and whether its end returns here. No source says.
9. Legal points (US federal and state, then Canada) that may bear on moving an existing employee to another team, and on what may be told to the receiving team, have no source in the RAG; none is stated here.
10. **Closed** (point 1, `open-points/OUTCOME.md`): a declined placement returns to this capability in Talent acquisition, as described under Exceptions. The capability that records the admission or the decline is `tech:capability/placed-person-admission` (L1), and the rule on a repeat ask is stated under Exceptions (L2). Still policy content, not set here: a limit on declines or a waiting period (the Technical Team's to decide). Open (Records management & retention): how long decline records are kept.
