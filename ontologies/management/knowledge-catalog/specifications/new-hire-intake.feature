# id: mgmt:catalog/specification/new-hire-intake
# status: accepted
# version: 1.0.0
# steward: mgmt:role/people-and-pay-framework-steward
# capability: mgmt:capability/new-hire-intake
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Human Resources; Talent acquisition),
#          ontologies/management/domain-models/context-map.md (Product Teams and Talent acquisition;
#          Talent acquisition and Talent retention, new-hire handover),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 6, 8),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 3),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-094, mgmt-095),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-011),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-06; Q-104),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-057, mgmt3-058,
#          mgmt3-059, mgmt3-064, conflict A7, P-43)
# rules: mgmt:catalog/policy/hire-approval-on-published-conditions, mgmt:catalog/policy/hiring-within-corporate-procedures, mgmt:catalog/policy/published-roles-and-base-pay
# Not covered, because undecided: a selection that does not fit the procedures, the budget or the
# published rate; identity checks other than eligibility; state and Canadian retention periods.
# Decided (4 December 2026): the Management Team, in Talent acquisition, makes the offer on the team's
# selection; its scenarios are in offer-of-employment.feature (proposed capability).
# See Open questions in capabilities/new-hire-intake.md.
Feature: New-hire intake

  Scenario: A person the team has selected becomes an employee and a member of the team
    Given a Product Team has selected a person by consensus within the hiring procedures
    When the Membership coordinator hands the selected hire over for employment
    Then the person is taken on as an employee of Durion
    And the person is handed back to the team as an employee
    And the person is a member of the team

  Scenario: Intake takes on the team's choice and does not choose for the team
    Given a Product Team hands over the person it has selected
    When the selected hire is taken on
    Then the choice of person remains the team's decision
    And no other candidate is put in the selected person's place

  Scenario: The new employee's role and base pay are the published ones
    Given a Product Team hands over a person selected for a published role
    When the person is taken on as an employee
    Then the employee holds that published role
    And the employee's base pay is the published rate for the role

  Scenario: The new hire is handed over to be kept
    Given a selected person has been taken on as an employee
    When intake is complete
    Then the new-hire handover has passed to Talent retention

  Scenario: A hire that meets the published conditions of employment is approved
    Given a Product Team hands over the person it has selected
    And the person meets every published condition of employment
    When the hire is put forward for approval at intake
    Then the hire is approved
    And the approval rests only on the published conditions

  Scenario: A hire is declined only where a published condition is not met
    Given a Product Team hands over the person it has selected
    And a published condition of employment is not met
    When the hire is put forward for approval at intake
    Then the hire is declined on that condition

  Scenario: Intake does not weigh the team's choice of person
    Given a Product Team hands over the person it has selected
    And the person meets every published condition of employment
    When the hire is put forward for approval at intake
    Then the hire is not declined on any ground other than a published condition

  # Order decided (open register mgmt-094): conditional offer first; eligibility verification and the
  # background check; hire approval on the published conditions only; the employment agreement;
  # hand-over on the first day.
  Scenario: A hire is approved on the published conditions once the checks are in
    Given a Product Team hands over the person it has selected
    And the selected person has accepted the offer, conditional on the published conditions
    And employment eligibility is verified and any background check a published condition calls for is met
    When the hire is put forward for approval at intake
    Then the hire is approved on the published conditions only

  # open register mgmt-095
  Scenario: A hire whose eligibility is not verified is declined and nothing is handed to the team
    Given a Product Team hands over the person it has selected
    And the selected person has accepted the offer, conditional on the published conditions
    And employment eligibility is not verified
    When the hire is put forward for approval at intake
    Then the hire is declined on that published condition and on no other ground
    And the conditional offer lapses by its own condition
    And no employment agreement is prepared
    And nothing is handed to the team
    And the team's hiring journey returns to selection, then sourcing

  # Q-104; Board answer C-06 (second confirmation cycle, 10 December 2026)
  Scenario Outline: The handing-over team is told only that the selected person withdrew
    Given the <team> has handed over the person it has selected
    And the person withdraws before employment starts, or declines the offer
    When intake records the withdrawal
    Then the team's Membership & hiring is told that the person withdrew
    And the message carries no reason and no other fact about the person
    And intake puts no other candidate in the person's place
    And whether to reopen selection or close the vacancy stays with the team

    Examples:
      | team                  |
      | Product Team          |
      | Business Support Team |
      | Technical Team        |
      | Management Team       |

  # Third open register, mgmt3-057, mgmt3-058 (c) and conflict A7 (10 December 2026)
  Scenario Outline: Every handing-over team is told the outcome of its hire by the same route
    Given the <team> has handed over the person it has selected
    When intake approves the hire, declines it on a published condition, or records the person's withdrawal
    Then the team's own Membership & hiring receives that outcome
    And the outcome carries the same event id whichever team receives it

    Examples:
      | team                  |
      | Product Team          |
      | Business Support Team |
      | Technical Team        |
      | Management Team       |

  # Third open register, mgmt3-059 (b); the period is P-43 (US federal only)
  Scenario: A record already started for a person who withdraws is closed and never reused
    Given an employment agreement or an eligibility record has been started for a selected person
    And the person withdraws before employment starts
    When intake records the withdrawal
    Then the record is closed "withdrawn, not used"
    And it is kept in the restricted store
    And it is never used for another hire
    And it is disposed of only when its retention period ends and the legal-hold check clears

  Scenario: Intake waits until the conditions of employment are published
    Given a team hands over the person it has selected
    And the conditions of employment are not published
    When intake is to start
    Then intake does not start

  # Third open register, mgmt3-064 option A
  Scenario: No hire is approved until the conditions of employment are published
    Given a team has handed over the person it has selected
    And the conditions of employment are not published
    When the hire would be put forward for approval
    Then no hire is approved
    And conditions the law requires, such as eligibility verification, still apply

  Scenario: The joiner signal goes when the employment agreement is signed
    Given a selected hire has been approved
    When the employment agreement is signed
    Then the joiner signal is given
    And access follows by rule

  Scenario: The team receives the new hire on the first day, after eligibility is verified
    Given a new hire's employment agreement is signed
    And employment eligibility has been verified
    When the first day comes
    Then the person is handed to the team as an employee
    And benefits enrolment may still be finishing
    And company devices are not a condition of the hand-over

  Scenario: No new hire is handed to the team before eligibility is verified
    Given a new hire's employment agreement is signed
    And employment eligibility has not been verified
    When the first day comes
    Then the person is not handed to the team as an employee

  Scenario Outline: Every team's selected hire reaches intake by the same route
    Given the <team> has selected a person by consensus
    When the selected hire is passed on
    Then it reaches new-hire intake directly
    And nobody approves the selection between the team and intake

    Examples:
      | team                  |
      | Product Team          |
      | Business Support Team |
      | Technical Team        |
      | Management Team       |

  Scenario: A Business Support hire is received only from the team
    Given a person has been screened for a Business Support Team vacancy
    And the Business Support Team has not handed the person over
    When the person is put to new-hire intake by anyone other than the team
    Then intake does not take the person in
    And intake waits for the team's own hand-over of its selected hire

  # Board answer 1, open register-2 mgmt2-011: a founder is not hired; founders found the company.
  # Second open register, Confirmation 1 (10 December 2026): the team states the need, describes the
  # role, and screens and proposes candidates, giving its view by consensus; the board chooses and
  # appoints (Governance); the appointee joins through the usual new-hire intake. To be checked
  # against the founding documents once they are in the RAG.
  Scenario: A founder is not hired; the board appoints a successor CEO or CTO
    Given a founder leaves the CEO or the CTO role
    When the role is to be filled
    Then the Management Team states the need, describes the role, and screens and proposes candidates
    And the Management Team gives the board its view by consensus
    And the board chooses and appoints the successor CEO or CTO, in Governance
    And the team does not make the appointment

  Scenario: An appointed successor CEO or CTO joins through the usual intake
    Given the board has appointed a successor CEO or CTO
    When the appointee is to be taken on as an employee
    Then the appointee is taken in through new-hire intake like any hire
    And intake does not weigh or replace the board's choice

  Scenario: Any other C-suite role is filled through the Management Team's own hiring
    Given the board has set a C-suite role other than the CEO or the CTO
    When the role is to be filled
    Then it is filled through the Management Team's own hiring
    And the selected person reaches intake like any member
