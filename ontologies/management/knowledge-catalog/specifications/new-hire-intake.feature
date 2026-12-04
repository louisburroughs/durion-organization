# id: mgmt:catalog/specification/new-hire-intake
# status: draft
# steward: TBD
# capability: mgmt:capability/new-hire-intake
# sources: ontologies/management/domain-models/domain-map.md (Human Resources; Talent acquisition),
#          ontologies/management/domain-models/context-map.md (Product Teams and Talent acquisition;
#          Talent acquisition and Talent retention, new-hire handover)
# rules: mgmt:catalog/policy/hire-approval-on-published-conditions, mgmt:catalog/policy/hiring-within-corporate-procedures, mgmt:catalog/policy/published-roles-and-base-pay
# Not covered, because undecided: a selection that does not fit the procedures, the budget or the
# published rate; a selected person who withdraws; eligibility and identity checks; where the offer falls
# in the order of checks, approval and agreement.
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

  Scenario: A hire is approved on condition that employment eligibility is verified
    Given a Product Team hands over the person it has selected
    And every published condition that can be tested before the employment agreement is met
    When the hire is put forward for approval at intake
    Then the hire is approved on condition that employment eligibility is verified
