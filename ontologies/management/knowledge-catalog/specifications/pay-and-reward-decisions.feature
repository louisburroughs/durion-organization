# id: mgmt:catalog/specification/pay-and-reward-decisions
# status: draft
# steward: TBD
# capability: mgmt:capability/pay-and-reward-decisions
# sources: ontologies/management/domain-models/domain-map.md (Human Resources, hiring and pay model;
#          Talent retention; Payroll & benefits; Decisions from review, roles and base pay and earning
#          more than base pay), ontologies/management/domain-models/context-map.md (Talent retention
#          to Payroll & benefits, Pay and reward decisions)
# rules: mgmt:catalog/policy/published-roles-and-base-pay
# Not covered, because undecided: what a decision can decide beyond the published rate of the role
# held; which inflation measure the yearly adjustment uses and when; high-wage areas of the US; how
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

  Scenario: Payroll pays what Talent retention has decided
    Given a pay and reward decision for an employee is proposed
    When the Reward and retention specialist approves the decision
    Then the decision is passed to Payroll & benefits to be paid
    And a decision that is not approved is not passed on

  Scenario: Profit sharing is not decided as a pay and reward decision
    Given a team has profit participation to allocate
    When a pay and reward decision is made for a member of that team
    Then the decision allocates none of the team's profit share
    And the allocation remains the team's own decision
