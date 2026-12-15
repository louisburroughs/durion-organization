---
id: mgmt:catalog/capability/new-hire-intake
status: accepted
steward: mgmt:role/people-and-pay-framework-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/new-hire-intake]
sources:
  - ontologies/management/domain-models/domain-map.md (including Decisions from review, hire approval and who makes the offer)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - mgmt:rag/organizational-operating-model
  - mgmt:rag/research-note-employment-eligibility
  - mgmt:rag/research-note-background-checks
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 6)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 8)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 10)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 1)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-078)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-092)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-093)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-094)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-095)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-096)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-011)
---

# New-hire intake

Takes on the people a team has selected and hands them over as employees. The team has already made the hiring decision; intake approves the hire against the published conditions of employment only, turns the team's selection into employment by the corporation and returns the person to the team as an employee. The offer to the selected person is made by the Management Team in Talent acquisition, by decision; see [Offer of employment](offer-of-employment.md).

## Where it sits

Talent acquisition subdomain, Human Resources domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The employment agreement itself sits in Employment & separation; see [Employment agreements](employment-agreements.md).

## Roles

- Accountable: People and pay framework steward (`mgmt:role/people-and-pay-framework-steward`).
- Contributing: Employment and separation officer (issue of the employment agreement and opening of the employee record); Payroll and benefits administrator (enrolment in payroll and benefits); Workplace technology administrator (device and account setup for the new hire).
- In the hiring journey, the team's Membership coordinator (Product Team) hands over the selected hire and receives the employee back.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: intake steps are mostly programmable; a person approves each hire, and identity or eligibility checks may be required by law (jurisdiction to check).

## Starts when

A team passes on the person it has selected (in `pt:journey/member-hiring`, after the team's selection by consensus in stage 5). Every team's selected hire, the Business Support, Technical and Management Teams' included, reaches intake by the Product Team's route, with no approver between selection and intake (steward survey Human Resources 8). Intake does not start until the conditions of employment are published (steward survey Human Resources 6).

## Ends when

The selected person is employed by Durion and handed to the team as an employee on the first day, after employment eligibility has been verified, and the new-hire handover has passed to Talent retention ("a hire becomes an employee to keep", Management context map). Benefits enrolment may finish after the first day, and company devices are usual but not a condition of the hand-over (steward survey Human Resources 6). In the hiring journey the outcome is: the selected person is employed by Durion and is a member of the team.

## Exceptions

None of these is settled by a recorded decision; each is an open question.

- The selection does not fit the hiring procedures or a published role and base pay rate. (The team budget is the team's own check before the vacancy opens; intake does not test it: P-19.)

Settled by a recorded decision:

- A published condition of employment is not met: the hire is declined on that condition. Intake never declines a hire on any other ground ([hire approval on published conditions only](../policies/hire-approval-on-published-conditions.md)). What then happens to the vacancy is open.
- The selected person withdraws or declines before employment starts, including declining the [offer of employment](offer-of-employment.md): intake records the withdrawal and tells the handing-over team's Membership & hiring only that the person withdrew, with no reason and no other personal data; the team decides in its own Membership & hiring whether to reopen selection or close the vacancy (Q-104, Board answer C-06, second confirmation cycle, 10 December 2026). The approval, the decline and the withdrawal go back the same way, with the same event ids, to the Business Support, Technical and Management Teams for their own hires (third open register, mgmt3-057, mgmt3-058, conflict A7). An agreement or eligibility record already started is closed "withdrawn, not used", kept in the restricted store, never used for another hire and disposed of when its retention period (P-43, US federal periods) ends and the legal-hold check clears (third open register, mgmt3-059).
- No hire is approved until the conditions of employment are published; conditions the law requires, such as eligibility verification, apply in any case (third open register, mgmt3-064 option A).
- Eligibility is not verified (open register mgmt-095): intake declines the hire on that published condition and on no other ground; the conditional offer lapses by its own condition; no agreement is prepared and nothing is handed to the team; the hiring journey returns to selection, then sourcing. Another identity check the law may require that cannot be completed stays open.

Settled by steward survey Human Resources 6 and 8 (7 December 2026):

- Intake waits until the conditions of employment are published.
- The joiner signal goes when the employment agreement is signed, and access follows by rule (the signal goes to joiner-and-leaver setup in Workplace technology & support, which sends the one signal to Identity & access management; conflict 1); the person is not handed to the team before the first day, and not before eligibility is verified.
- Benefits enrolment may finish after the first day; devices are usual, not a condition.
- No approver stands between a team's selection and intake, in any team.
- A person placed in the Technical Team needs no further selection by that team, and a hire the Technical Team selects itself skips placement. Graduates go to Talent acquisition.
- A founder is not hired: founders found the company (Board answer 1, open register mgmt2-011, correcting the earlier wording that the board handles hires for the CEO and CTO founder roles). When a founder leaves, the Management Team states the need, describes the role, and screens and proposes candidates, giving its view by consensus; the board chooses and appoints the successor CEO or CTO (Governance), not the team; the appointee then joins through this usual new-hire intake (second open register, Confirmation 1, 10 December 2026; to be checked against the founding documents once they are in the RAG). The appointment reaches Talent acquisition on the row Governance to Talent acquisition, from board reporting (Q-018, second confirmation cycle, 10 December 2026). Any other C-suite role, once the board has set it, is filled through the Management Team's own hiring journey and reaches intake like any member.
- A move between teams is not received here: Advancement outcome intake in Talent retention receives every agreed move (steward survey Human Resources 10).

## Rules it depends on

- [Hire approval on published conditions only](../policies/hire-approval-on-published-conditions.md) (Management Team, draft).
- [Hiring within corporate procedures](../policies/hiring-within-corporate-procedures.md) (Management Team, draft).
- [Published roles and base pay](../policies/published-roles-and-base-pay.md) (Management Team, draft).
- [Only the Management Team ends employment](../invariants/only-management-ends-employment.md) (Management Team, draft): intake creates an employment that the team cannot end.
- [The team selects its own members](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md) (Product Team).
- [Screening is advisory](../../../business-support/knowledge-catalog/policies/screening-is-advisory.md) (Business Support Team).
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded, but no catalog entry was written: its reach over applicant data is unclear. See Open questions.

## Used by

- `pt:journey/member-hiring`, stage 6, "Hand-over of the selected hire for employment".
- `mgmt:journey/new-hire-employment`, stages 1, 4 and 9.
- Also, per the journey maps: forming the first members of a new venture and rebuilding a team (Management); the joiner signal for workplace technology (Management) and for identity creation (Business Support); the Management Team's own member hiring; Business Support's applicant-record transfer and its own hiring; the Technical Team's placement, graduate hiring and own hiring.

## Specification

[`../specifications/new-hire-intake.feature`](../specifications/new-hire-intake.feature)

## Contract

[`../contracts/new-hire-intake.md`](../contracts/new-hire-intake.md) (draft)

## Evidence

Outside evidence gathered on 4 December 2026 (how-to step 17), at US federal and Canadian federal level only. Evidence is not policy: nothing below is a rule for Durion until a catalog entry states it.

- [`mgmt:rag/research-note-employment-eligibility`](../../../management/rag/sources/research-notes/employment-eligibility.md): research note on employment eligibility verification, with its sources listed in the Management RAG manifest.
- [`mgmt:rag/research-note-background-checks`](../../../management/rag/sources/research-notes/background-checks.md): research note on background checks on a person to be hired, with its sources listed in the Management RAG manifest.

Still missing: the US states and Canadian provinces involved, so no state, provincial or local rule is covered.

## Open questions

1. *Partly decided (4 December 2026):* intake approves each hire against specific published conditions of employment and does not otherwise substitute its judgment for the team's. Still open: the list of conditions, and what intake does when a selected hire does not fit the hiring procedures, the team budget or the published rate (whether those count as conditions).
2. Who makes the offer to the selected person. *Decided (4 December 2026):* the Management Team, in Talent acquisition, on the team's selection; the offer carries the published role, its base pay and the published conditions of employment and does not reopen the team's choice (Management domain map, Decisions from review, "Who makes the offer to the person a team has selected: the team or the Management Team?"). The offer is a capability of its own, [Offer of employment](offer-of-employment.md), started by the receipt of the selected hire. **Closed** (open register mgmt-094): the offer is conditional and comes first. The order is: intake receives the selected person; the offer, conditional on the published conditions, and its acceptance; eligibility verification and the background check; hire approval on the published conditions only; the employment agreement; hand-over to the team on the first day. The Technical Team journey map still records the gap.
3. The checks are candidate capabilities of their own, [Employment eligibility verification](employment-eligibility-verification.md) and [Pre-employment background check](pre-employment-background-check.md), and the conditions are kept in [Conditions of employment publication](conditions-of-employment-publication.md). **Closed** (open register mgmt-092): both checks stay in Employment & separation; intake receives the result (met or not met) and does not run them. **Closed** (mgmt-093): every journey that reaches intake for a person new to Durion as an employee (any team's hire, a new venture's first members, a team rebuild, a placed new hire) uses the published conditions and eligibility verification; the background check runs only where a published condition calls for it; a transfer or member exchange uses none of the three. **Closed** (mgmt-095): if eligibility is not verified, intake declines the hire on that published condition and on no other ground, the conditional offer lapses by its own condition, no agreement is prepared and nothing is handed to the team; the team is told, and its hiring journey returns to selection, then sourcing (Product Team route). The legal effect on an offer already accepted is evidence, not decided.
4. What the team hands over at intake (which facts about the selected person, in what form) is still open. **Closed in part** (open register mgmt-078, mgmt-096): Talent acquisition, through this capability, receives the selected person's applicant record directly from Candidate screening support on a new context-map row; the team hands the hire over to Talent acquisition and Talent acquisition hands the hire to each team's Membership & hiring on the first day. Hand-overs between Human Resources subdomains need no row.
5. How far "Personal data stays inside this domain" reaches: Business Support's screening holds applicant records before intake, so the statement cannot cover all personal data about candidates as written.
6. The order of intake and the employment agreement: the graph has Employment & separation as "source of the employment agreement" for intake, and Talent acquisition as "source of the selected hire" for the agreement. *Decided (open register mgmt-094, superseding the order of 4 December 2026):* receipt first; the conditional offer and its acceptance; eligibility verification and the background check; hire approval on the published conditions only; the agreement; hand-over on the first day.
7. Partly closed (steward survey Human Resources 6): the joiner signal goes on signing, and the person becomes a team member on the first day after eligibility is verified. When a person counts as employed (signature or start date) is not recorded, so no state model was written.
8. **Closed** (steward survey Human Resources 10): a transfer or member exchange is received in Advancement outcome intake, not here.
9. Outside evidence was missing; part is now gathered (see Evidence). Original note: outside evidence is missing for the checks and records intake may need (US federal and state first, then Canada): see the phase 5 notes.
