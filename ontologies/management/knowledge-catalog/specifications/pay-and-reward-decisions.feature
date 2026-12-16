# id: mgmt:catalog/specification/pay-and-reward-decisions
# status: accepted
# version: 1.0.0
# steward: mgmt:role/reward-and-retention-specialist
# capability: mgmt:capability/pay-and-reward-decisions
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Human Resources, hiring and pay model;
#          Talent retention; Payroll & benefits; Decisions from review, roles and base pay and earning
#          more than base pay), ontologies/management/domain-models/context-map.md (Talent retention
#          to Payroll & benefits, Pay and reward decisions),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 10, Human Resources 11)
# rules: mgmt:catalog/policy/published-roles-and-base-pay
# Not covered, because undecided: what "reward" covers besides base pay; which inflation measure the yearly adjustment uses and when; high-wage areas of the US; how
# engagement signals and the people strategy inform a decision; the date a decision takes effect.
# See Open questions in capabilities/pay-and-reward-decisions.md.
Feature: Pay and reward decisions

  Scenario: A pay and reward decision stays within the published pay rates
    Given an employee holds a published role with a published pay rate
    When a pay and reward decision is made for the employee
    Then the employee's base pay is the published rate for that role
    And no decision puts the employee's pay outside the published pay rates

  Scenario: An employee who moves into a different published role is paid that role's published rate
    Given an employee moves into a different published role
    When the pay and reward decision for the move is made
    Then the employee's base pay is the published rate for the new role

  Scenario: The yearly inflation adjustment is applied to an employee's pay
    Given the published pay rates have been adjusted for inflation for the year
    When the pay and reward decisions for the adjustment are made
    Then each employee's base pay is the adjusted published rate for the employee's role

  Scenario: Payroll pays what is decided in Talent retention
    Given a pay and reward decision applies the published rate of the role an employee holds
    When the decision is made
    Then the decision is passed to Payroll & benefits to be paid
    And no case approval is asked for

  Scenario: Pay moves when the loaded rate takes effect
    Given a changed published rate has been loaded into the HR/payroll system
    And the system change has been tested
    When the loaded rate takes effect
    Then each employee who holds the role is paid the changed rate

  Scenario: The yearly adjustment is not decided as a pay and reward decision
    Given the yearly inflation adjustment is due
    When the adjusted rates are to be set
    Then they are set as a change to the frameworks in Talent acquisition
    And the change is agreed by Management Team consensus once it is costed

  Scenario: A move that keeps the role changes no pay
    Given an employee moves between teams by an agreed move
    And the employee's published role does not change
    When the move is received
    Then the employee's pay does not change

  Scenario: Profit sharing is not decided as a pay and reward decision
    Given a team has profit participation to allocate
    When a pay and reward decision is made for a member of that team
    Then the decision allocates none of the team's profit share
    And the allocation remains the team's own decision
