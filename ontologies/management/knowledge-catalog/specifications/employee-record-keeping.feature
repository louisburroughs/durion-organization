# id: mgmt:catalog/specification/employee-record-keeping
# status: accepted
# version: 1.0.0
# steward: mgmt:role/employment-and-separation-officer
# capability: mgmt:capability/employee-record-keeping
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Human Resources; Decisions from review,
#          "Who owns time worked, leave and the record of where people work?" and "How are roles and
#          base pay set?"), ontologies/management/domain-models/journey-map.md (new-hire-employment,
#          stages 6 and 7), ontologies/management/knowledge-graph/graph.yaml (the capability's edges),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 9),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 23)
# rules: mgmt:catalog/policy/published-roles-and-base-pay
# Scope: the opening of the record for a new employee only (mgmt:journey/new-hire-employment, stage 6).
# Not covered, because undecided: what the record holds beyond where the person works; a work location
# that is not known, or outside the US; a person who withdraws after the record is opened; eligibility
# not verified after the record is opened; retention, privacy and who may see the record.
# See Open questions in capabilities/employee-record-keeping.md.
Feature: Employee record keeping

  Scenario: A new employee's record is opened with where the person works
    Given a team's selected hire has been approved at new-hire intake
    When the Employment and separation officer opens the person's employment record
    Then the record states where the person works
    And the record is kept inside the Human Resources domain

  Scenario: Where a person works is recorded as a fact of its own, not taken from the pay benchmark
    Given a new employee holds a published role whose base pay is based on the South Carolina market
    When the person's employment record is opened
    Then where the person works is recorded as the person's own work location
    And the pay benchmark is not used as the work location

  Scenario: The record is what Payroll & benefits uses to pay, tax and enrol the new employee
    Given a new employee's employment record is open and states where the person works
    When the Payroll and benefits administrator sets the person up on payroll, tax withholding and benefits
    Then where the person works is taken from the employment record

  Scenario: The employee record is held in the HR/payroll system
    Given a new employee's employment record is to be opened
    When the Employment and separation officer records the employment facts
    Then the facts are recorded in the HR/payroll system
    And the system's data is owned by Payroll & benefits

  Scenario: Only role-changing Technical Team outcomes are recorded by name
    Given the Technical Team has assessed an employee it develops
    When the assessment's outcome does not change the employee's role
    Then nothing about the assessment is recorded in the employee record
    And the Technical Team's assessments, plans and findings stay with that team
    And no assessment content is copied into the employee record

  Scenario: Screening results stay in the applicant record
    Given a candidate's screening results are held in the applicant record
    When the person is hired and the employee record is opened
    Then the screening results stay in the applicant record
    And they move only if the team or Human Resources asks after the hire
