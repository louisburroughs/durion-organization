# id: mgmt:catalog/specification/payroll-processing
# status: accepted
# version: 1.0.0
# steward: mgmt:role/payroll-and-benefits-administrator
# capability: mgmt:capability/payroll-processing
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Human Resources; Decisions from review,
#          "How are roles and base pay set?", "How can team members earn more than base pay?"),
#          ontologies/management/domain-models/context-map.md (Talent retention to Payroll & benefits;
#          Payroll & benefits to Accounting & financial reporting),
#          ontologies/management/domain-models/journey-map.md (new-hire-employment, stage 7)
# rules: mgmt:catalog/policy/published-roles-and-base-pay
# Scope: the set-up of a new employee on payroll only (mgmt:journey/new-hire-employment, stage 7).
# Not covered, because outside this journey: the pay run, its approval, payment and posting to the books.
# Not covered, because undecided: the pay cycle and a first pay for part of a cycle; the facts the
# employee must supply; high-wage areas of the US; a person who withdraws after the set-up.
# See Open questions in capabilities/payroll-processing.md.
Feature: Payroll processing

  Scenario: A new employee is set up on payroll at the published rate for the role
    Given a new employee's employment record is open and states where the person works
    And the employee holds a published role
    When the Payroll and benefits administrator sets the employee up on payroll
    Then the employee is on payroll
    And the employee's base pay is the published rate for the role

  Scenario: Setting an employee up on payroll does not decide the employee's pay
    Given a new employee is being set up on payroll
    When the set-up is complete
    Then no pay has been set, negotiated or adjusted by the set-up
    And any pay and reward decision for the employee comes from Talent retention, within the published rates

  Scenario: A new employee's pay can be recorded in the books of the employee's team
    Given a new employee is a member of a team
    When the employee is set up on payroll
    Then the set-up states which team the employee is a member of
    And the employee's payroll cost can be recorded in that team's books
