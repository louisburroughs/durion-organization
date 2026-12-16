# id: mgmt:catalog/specification/leave-administration
# status: accepted
# version: 1.0.0
# steward: mgmt:role/payroll-and-benefits-administrator
# capability: mgmt:capability/leave-administration
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/knowledge-graph/graph.yaml (description and edges of the capability),
#          ontologies/management/domain-models/domain-map.md (Payroll & benefits; Decisions from review:
#          time worked and leave; a team member's long absence),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/voluntary-separation stage 4;
#          mgmt:journey/leave-request; mgmt:journey/long-absence),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 16)
# rules: mgmt:catalog/policy/obligations-published-once-for-every-domain, mgmt:catalog/invariant/only-management-ends-employment
# Not covered, because undecided: whether unused leave is paid, carried or lost when employment ends;
# a request outside the entitlement; whether anyone agrees the timing of leave; what a member's team is
# told of ordinary leave; what makes an absence long; what follows a non-return; which leave Durion offers.
# See Open questions in capabilities/leave-administration.md.
Feature: Leave administration

  Scenario: Leave is recorded for each employee
    Given an employee has an open employment record
    When the employee's leave is requested or taken
    Then the leave requested, taken and remaining is recorded for the employee in Payroll & benefits

  Scenario: The leave balance of a person who leaves is stated for the settlement of final pay
    Given a member's resignation or retirement has been passed on to Employment & separation
    And the ending of the person's pay and benefits has been passed to Payroll & benefits
    When final pay is to be settled
    Then the person's leave requested, taken and remaining is recorded up to the end of employment
    And the remaining leave balance is stated for the settlement of final pay

  Scenario: Leave follows the rules published for where the person works
    Given the employment record states where the employee works
    And Compliance has published the leave rules for that place
    When the employee's leave entitlement is worked out
    Then the leave rules published for that place are applied
    And the pay benchmark is not used as the place where the person works

  @proposed
  Scenario: No leave rules are assumed for a place that has none published
    Given no leave rules are published for the place where the employee works
    When the employee's leave entitlement is worked out
    Then no entitlement is stated for the employee

  Scenario: In a long absence the leave is administered here and the cover is planned in the member's team
    Given an employee will be or has been away for a long period
    When the long absence is administered
    Then the leave is administered in Payroll & benefits
    And the absent member's responsibilities are reallocated and cover is planned in the member's own team
    And leave administration allocates no responsibility

  Scenario: The team is told the fact of a long absence and of the return
    Given an employee's long absence starts
    When the member's team is told from Payroll & benefits
    Then the team is told that the member is away
    And the team is not told the reason
    And when the member returns the team is told that the member has returned

  Scenario: A health or leave enquiry goes to a person first
    Given an employee asks about their health or their leave
    When the enquiry is received
    Then a person answers it first

  Scenario: Incident facts go to Compliance de-identified
    Given an absence follows an incident at work
    When the facts of the incident are passed to Compliance
    Then they identify no person

  Scenario: A non-return is recorded in Employment & separation
    Given an employee does not return from a long absence
    When the non-return is established
    Then it is passed to Employment & separation to be recorded
    And leave administration ends no employment

  Scenario: An accommodation on return is passed to Organizational well-being
    Given an employee returning from a long absence needs an accommodation
    When the return is administered
    Then the need is passed to Organizational well-being
