# id: mgmt:catalog/specification/time-recording
# status: accepted
# version: 1.0.0
# steward: mgmt:role/payroll-and-benefits-administrator
# capability: mgmt:capability/time-recording
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/knowledge-graph/graph.yaml (description and edges of the capability),
#          ontologies/management/domain-models/domain-map.md (Payroll & benefits; Decisions from review:
#          time worked and leave),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/payroll-run stage 1;
#          mgmt:journey/wage-complaint stage 3),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 7)
# rules: mgmt:catalog/policy/obligations-published-once-for-every-domain, mgmt:catalog/policy/employment-and-payroll-records-kept
# Not covered, because undecided: who records time worked and
# whether anyone confirms it; a time record found wrong after it was supplied to payroll; the pay period;
# how an investigation is kept apart from the role whose own calculation is in question.
# See Open questions in capabilities/time-recording.md.
Feature: Time recording

  Scenario: Time worked is recorded for an employee
    Given an employee has an open employment record
    When the employee's time worked is recorded
    Then the time record for the employee is kept in Payroll & benefits

  Scenario: Time is recorded for every employee whatever the role
    Given an employee holds a role that is exempt from overtime under US federal wage law
    When time worked is recorded for the workforce
    Then the employee's time worked is recorded too

  Scenario: Time worked in a closed pay period is supplied to payroll
    Given time worked is recorded for an employee
    When the pay period closes
    Then the time worked in that pay period is supplied to payroll
    And time recording calculates no pay and pays nothing

  Scenario: Time records follow the rules published for where the person works
    Given the employment record states where the employee works
    And Compliance has published the wage and hour rules for that place
    When the employee's time worked is recorded
    Then the time record meets the rules published for that place
    And the pay benchmark is not used as the place where the person works

  @proposed
  Scenario: No wage and hour rules are assumed for a place that has none published
    Given the employment record states where the employee works
    And no wage and hour rules are published for that place
    When the time record is checked against the rules
    Then the time record is not stated to meet any rules
    And no other place's rules are used instead

  Scenario: Time records are available to the investigation of a wage complaint
    Given an employee has complained that they were not paid correctly
    And time worked is recorded for the employee
    When the Employee relations investigator investigates the complaint against time and pay records
    Then the employee's time records are available to the investigation
    And the time records stay inside Human Resources
