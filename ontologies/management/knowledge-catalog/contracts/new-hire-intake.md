---
id: mgmt:catalog/contract/new-hire-intake
status: accepted
steward: mgmt:role/people-and-pay-framework-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/new-hire-intake
graph_nodes: [mgmt:capability/new-hire-intake]
sources:
  - mgmt:catalog/capability/new-hire-intake
  - mgmt:catalog/specification/new-hire-intake
  - mgmt:catalog/policy/hire-approval-on-published-conditions
  - mgmt:catalog/policy/hiring-within-corporate-procedures
  - mgmt:catalog/policy/published-roles-and-base-pay
  - mgmt:catalog/invariant/only-management-ends-employment
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 6)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 8)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 3)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 1)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-078)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-092)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-093)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-094)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-095)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-096)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-011)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-057, mgmt3-058, mgmt3-059, mgmt3-064, conflict A7, P-43)
---

# New-hire intake: capability contract

Promises a team that the person it has selected is approved against the published conditions of employment only, taken on as an employee of Durion and handed back to the team, and that intake never weighs or replaces the team's choice.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The selected hire | The selected person's identity. *Proposed:* Open: which further facts are handed over (entry, open question 4) | Membership & hiring of the selecting team (Product, Business Support, Technical or Management Team, by the Product Team's route with no approver between; steward survey Human Resources 8); held in Talent acquisition | yes | always |
| The published role the person was selected for | Which published role | Membership & hiring of the selecting team | no | always |
| The selected person's applicant record | The applicant record kept since application intake; transferred directly when the team hands the selected hire over. Nothing crosses to Talent acquisition when the vacancy opens (Product Team Management 3) | Candidate screening support (Business Support), on the context-map row "The selected person's applicant record, sent by the team after it has selected, through new-hire intake" (open register mgmt-078, mgmt-096); held in Talent acquisition (through this capability) once received | yes | when the team hands its selected hire over |
| The outcome of the background check | Whether the published condition is met (met / not met), never the findings | Employment & separation (candidate placement); held there | yes | when a published condition calls for a check |
| That the offer is accepted | A fact about the hire | Offer of employment (Talent acquisition) | yes | before eligibility is verified and before the background check starts (conditional offer first; open register mgmt-094) |
| The outcome of the eligibility verification | Whether the published condition is met (met / not met) | Employment & separation (candidate placement); held there | yes | when a published condition calls for it; after the offer is accepted |
| That the employment agreement is in force | A fact about the hire's agreement | Employment & separation | yes | before the person is handed back as an employee |
| That the employment agreement is signed | A fact about the hire's agreement; the moment the joiner signal goes (steward survey Human Resources 6) | Employment & separation | yes | before the joiner signal |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The hire approval, or the decline with the condition it rests on | Hire approval (Management glossary). *Proposed:* Open: what the team is told beyond the condition (background-check entry, open question 9) | Membership & hiring of the handing-over team (Product Team; Business Support Team for its own hire, on the row "Talent acquisition: the outcome of a hire the team handed over", Q-104, second confirmation cycle, 10 December 2026; Technical Team and Management Team for their own hires, third open register, conflict A7 and mgmt3-057); Employment & separation | yes |
| That the selected person withdrew | The fact of the withdrawal only: no reason and no other personal data (guarantee 12; Q-104, Board answer C-06, 10 December 2026) | Membership & hiring of the handing-over team (Product, Business Support, Technical or Management Team), on the same row | yes |
| An agreement or eligibility record already started for a person who withdraws, closed "withdrawn, not used" | A fact about the record (guarantee 13) | Employment & separation (restricted store) | yes |
| The employee, handed back to the team | That the person is employed by Durion and is a member of the team, on the first day after eligibility is verified (steward survey Human Resources 6) | Membership & hiring of the selecting team | yes |
| The joiner signal | That a new hire has signed and is to be equipped; access follows by rule (steward survey Human Resources 6) | Workplace technology & support (joiner and leaver setup) only; joiner and leaver setup sends the one signal to Identity & access management, identity before accounts (conflict 1) | yes |
| The new-hire handover | That a hire has become an employee to keep (context map) | Talent retention | yes |

## Preconditions

1. A team has selected the person by consensus within the hiring procedures (`pt:capability/member-selection-and-hiring`; specification, first scenario) and passes the person on, with no approver between (steward survey Human Resources 8; "Every team's selected hire reaches intake by the same route").
2. The person was selected for a published role (`mgmt:capability/role-and-pay-frameworks`; "The new employee's role and base pay are the published ones").
3. The conditions the hire is tested against are published; intake does not start until they are (`mgmt:capability/conditions-of-employment-publication`; "Intake waits until the conditions of employment are published"; steward survey Human Resources 6).
4. For handing the person to the team: the employment agreement is signed and employment eligibility has been verified, and it is the first day ("The team receives the new hire on the first day, after eligibility is verified"; steward survey Human Resources 6).

## Guarantees

1. A hire that meets every published condition is approved, and the approval rests only on those conditions ("A hire that meets the published conditions of employment is approved").
2. A hire is declined only where a published condition is not met, and on that condition ("A hire is declined only where a published condition is not met"; "Intake does not weigh the team's choice of person").
3. The choice of person remains the team's; no other candidate is put in the selected person's place ("Intake takes on the team's choice and does not choose for the team").
4. The approval comes after the offer is accepted, employment eligibility is verified and any background check a published condition calls for is met, and before the employment agreement; it rests on the published conditions only ("A hire is approved on the published conditions once the checks are in"; open register mgmt-094).
5. The employee holds the published role at its published base pay rate ("The new employee's role and base pay are the published ones").
6. The person is taken on as an employee of Durion, handed back to the team as an employee, and is a member of the team ("A person the team has selected becomes an employee and a member of the team").
7. When intake is complete the new-hire handover has passed to Talent retention ("The new hire is handed over to be kept").
8. The joiner signal goes when the employment agreement is signed, and access follows by rule ("The joiner signal goes when the employment agreement is signed"; steward survey Human Resources 6).
9. The person is handed to the team on the first day and never before eligibility is verified; benefits enrolment may finish later and devices are not a condition ("The team receives the new hire on the first day, after eligibility is verified"; "No new hire is handed to the team before eligibility is verified").
10. Every team's selected hire reaches intake by the same route, with no approver between selection and intake; a founder is not hired: when a founder leaves, the Management Team states the need, describes the role, and screens and proposes candidates, giving its view by consensus; the board chooses and appoints the successor CEO or CTO (Governance), not the team; the appointee then joins through this usual intake; any other C-suite role is filled through the Management Team's own hiring ("Every team's selected hire reaches intake by the same route"; "A founder is not hired; the board appoints a successor CEO or CTO"; steward survey Human Resources 8; Board answer 1, open register mgmt2-011; second open register, Confirmation 1, 10 December 2026). The appointment reaches Talent acquisition from Governance on the drawn row "Governance to Talent acquisition: the board's appointee as successor CEO or CTO" (`board-reporting` `precedes` this capability, only for a successor CEO or CTO appointed by the board; Q-018, second confirmation cycle, 10 December 2026); `team-hiring-within-procedures` does not pass the appointee. To be checked against the founding documents once they are in the RAG.
11. A Business Support Team hire is received only from the Business Support Team itself, which alone hands its selected hire over; a screened person put forward by anyone else is not taken in ("A Business Support hire is received only from the team"; Business Support Team Management 3).
12. When the selected person withdraws before employment starts (declining the offer included), the handing-over team's Membership & hiring is told that the person withdrew, and nothing else: no reason and no other personal data. What the team does next (reopen selection or close the vacancy) stays in its own Membership & hiring and is not part of the message; intake puts no other candidate in the person's place (guarantee 3) (Q-104, `mgmt-human-resources` Proposal confirmed by Board answer C-06, 10 December 2026). The same message goes to the Business Support, Technical and Management Teams for their own hires, with the same event ids (third open register, mgmt3-057, mgmt3-058, conflict A7).
13. When the selected person withdraws, an employment agreement or eligibility record already started for the person is closed "withdrawn, not used", kept in the restricted store, never used for another hire, and disposed of when its retention period ends **and the legal-hold check clears** (third open register, mgmt3-059 option (b)). The retention period is the longest US federal period for each record: for Form I-9, three years after hire or one year after employment ends, whichever is later; for background-check and other hiring records, one year from the record or action; a hold suspends disposal; only Employment & separation reads the restricted store (P-43, mgmt3-083, The Board, 10 December 2026; US federal only, state and Canadian law not checked).
14. No hire is approved until the conditions of employment are published (precondition 3); conditions the law requires, such as eligibility verification, apply in any case (third open register, mgmt3-064 option A).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A published condition of employment is not met | `mgmt.declined.published-condition-not-met` | The hire is declined on that condition and no employment agreement is prepared. Where the condition not met is eligibility verification, the conditional offer lapses, nothing is handed to the team and the team's hiring journey returns to selection, then sourcing (open register mgmt-095). *Proposed:* Open for any other condition: what happens to the vacancy and the selection | The team decides what to do with its vacancy; Open |
| The selected person withdraws or declines before employment starts, including declining the offer | `mgmt.withdrawn.selected-person-withdrew` | Intake stops for the person; the handing-over team's Membership & hiring is told only that the person withdrew (guarantee 12); a record already started is closed "withdrawn, not used" (guarantee 13) | The handing-over team decides in its own Membership & hiring whether to reopen selection or close the vacancy |
| *Proposed.* The selection does not fit the hiring procedures, the team budget or a published role and rate | `mgmt.undecided.hire-outside-procedures-budget-or-rate` | The hire is not declined on it unless it is a published condition (guarantee 2). Open: whether these count as conditions | Stops and raises the open question (entry, open question 1) |
| *Proposed.* No condition has been published to test against | `mgmt.undecided.conditions-not-defined` | No hire is approved (guarantee 14; mgmt3-064 option A). See [conditions of employment publication](conditions-of-employment-publication.md) | Stops and raises the open question |
| *Proposed.* A check cannot be completed | the check's own code, passed on | See the two check contracts | See the two check contracts |

## Rules enforced

- `mgmt:catalog/policy/hire-approval-on-published-conditions`: guarantees 1 to 4 and the decline.
- `mgmt:catalog/policy/hiring-within-corporate-procedures`: precondition 1 and guarantee 6 (point 5, taking on).
- `mgmt:catalog/policy/published-roles-and-base-pay`: precondition 2 and guarantee 5.
- `mgmt:catalog/invariant/only-management-ends-employment`: the employment created is one the team cannot end.
- `pt:catalog/policy/team-selects-its-own-members`: guarantee 3.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| New-hire intake | requires | Member selection and hiring (`pt:capability/member-selection-and-hiring`) | Intake starts only when a team passes on the person it has selected |
| New-hire intake | requires | Conditions of employment publication (`mgmt:capability/conditions-of-employment-publication`) | The approval tests published conditions only |
| New-hire intake | requires | Role and pay frameworks (`mgmt:capability/role-and-pay-frameworks`) | The employee holds a published role at its published rate |
| New-hire intake | triggers | Offer of employment (`mgmt:capability/offer-of-employment`) | Receipt of the selected hire starts the offer, which the Management Team makes on the team's selection (decision of 4 December 2026, who makes the offer) |
| New-hire intake | triggers | Pre-employment background check (`mgmt:capability/pre-employment-background-check`) | Receipt of the selected hire starts the check where a published condition calls for one; the approval inside intake then waits for its outcome (Management journey, stages 1 and 3). The check starts once the offer is accepted (open register mgmt-094); it runs in Employment & separation and intake receives only the result, met or not met (mgmt-092) |
| New-hire intake | triggers | Hiring under corporate procedures (`bss:capability/hiring-under-corporate-procedures`) | Intake's outcome (approval, a decline on a published condition or the selected person's withdrawal) goes back to the Business Support Team's hiring (open register 3 FINAL-SET, mgmt3-057 and mgmt3-058) |
| New-hire intake | triggers | Team hiring within procedures (`mgmt:capability/team-hiring-within-procedures`) | Intake's outcome (approval, a decline on a published condition or the selected person's withdrawal) goes back to the Management Team's own hiring (open register 4, apply-4, mgmt4-054) |
| New-hire intake | triggers | Hiring within corporate procedures (`tech:capability/hiring-within-corporate-procedures`) | Intake's outcome (approval, a decline on a published condition or the selected person's withdrawal) goes back to the Technical Team's hiring (open register 3 FINAL-SET, A7) |
| New-hire intake | precedes | Non-hire record disposal (`bss:capability/non-hire-record-disposal`) | Disposal follows the hand-over of the selected hire (hiring journey, stages 6 and 7) |

Edges from Employment agreements and Employment eligibility verification to intake are in their own contracts. The edge Board reporting (`mgmt:capability/board-reporting`) `precedes` New-hire intake, condition "only for a successor CEO or CTO appointed by the board" (not `requires`; Q-018, second confirmation cycle, 10 December 2026), is Governance's and is listed for the graph.

## Links

- Capability entry: [`../capabilities/new-hire-intake.md`](../capabilities/new-hire-intake.md)
- Specification: [`../specifications/new-hire-intake.feature`](../specifications/new-hire-intake.feature)
- Rules: [`../policies/hire-approval-on-published-conditions.md`](../policies/hire-approval-on-published-conditions.md), [`../policies/hiring-within-corporate-procedures.md`](../policies/hiring-within-corporate-procedures.md), [`../policies/published-roles-and-base-pay.md`](../policies/published-roles-and-base-pay.md), [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md)
- Decisions: Management domain map, Decisions from review (4 December 2026): hire approval; order of checks and agreement; eligibility timing; who makes the offer
- Cross-domain contracts it relies on: [`talent-acquisition-to-membership-hiring-procedures-and-hires`](talent-acquisition-to-membership-hiring-procedures-and-hires.md), [`talent-acquisition-to-bss-membership-hiring-hire-outcomes`](talent-acquisition-to-bss-membership-hiring-hire-outcomes.md), [`talent-acquisition-to-tech-membership-hiring-hire-outcomes`](talent-acquisition-to-tech-membership-hiring-hire-outcomes.md)

## Open questions

1. Intake both starts the background check and waits for its outcome, so the pair is reported as `triggers`, not as a two-way `requires`. Whether the receipt and the approval are one capability or two is not stated in the sources.
2. *Decided (4 December 2026):* the Management Team, in Talent acquisition, makes the offer on the team's selection (Management domain map, Decisions from review, "Who makes the offer to the person a team has selected: the team or the Management Team?"). The input "That the offer is accepted" now marks the moment eligibility may be verified; it comes from [offer of employment](offer-of-employment.md). Settled (open register mgmt-094): the conditional offer comes first, then eligibility verification and any background check, then the hire approval, then the employment agreement.
3. When a person counts as a team member is settled (guarantee 9: the first day, after eligibility is verified); when a person counts as employed is not (entry, open question 7).
4. Settled (Product Team Management 3; open register mgmt-078): the team's hand-over triggers a direct transfer of the selected person's applicant record from Candidate screening support to Human Resources (Inputs), received in Talent acquisition through this capability. The context-map row is drawn (Business Support Team to Talent acquisition; mgmt-096); the Human Resources half of the parked point (Management domain map, open question 8, second item) on "personal data stays inside this domain" stays open.
5. Settled (open register mgmt-093): every journey that reaches intake for a person new to Durion as an employee uses the published conditions and eligibility verification; the background check runs only where a published condition calls for it. A transfer or member exchange does not come here (steward survey Human Resources 10).
6. For the Business Support Team, the outcome coming back (approval, decline or withdrawal) has its own row, "Talent acquisition: the outcome of a hire the team handed over ... to Membership & hiring" (Q-104, second confirmation cycle, 10 December 2026), and its own contract (mgmt3-058). For the Technical Team, the row "The selected hire, by the Product Team's route" is to be widened to carry the outcomes back (A7), with its own contract; for the Management Team, the row Talent acquisition to Membership & hiring is to be widened to "approval, decline or the selected person's withdrawal" (mgmt3-057). For the Management Team's own hire the outcomes now go by the cross-domain contract [talent-acquisition-to-mgmt-membership-hiring-hire-outcomes](talent-acquisition-to-mgmt-membership-hiring-hire-outcomes.md) (fourth open register, mgmt4-054, settled by consent).
7. Settled (Q-104; Board answer C-06, 10 December 2026; third open register, mgmt3-059): the selected person's withdrawal is recorded by `record-withdrawal` and only its fact is passed to the handing-over team (guarantee 12); a record already started is closed "withdrawn, not used" (guarantee 13). Settled (fourth open register, mgmt4-045 (b)): `mgmt:operation/employment-agreements/record-withdrawn-hire-closure` closes it ([employment agreements contract](employment-agreements.md), guarantee 7).
