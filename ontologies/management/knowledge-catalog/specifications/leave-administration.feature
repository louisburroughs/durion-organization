# id: mgmt:catalog/specification/leave-administration
# status: draft
# steward: TBD
# capability: mgmt:capability/leave-administration
# sources: ontologies/management/knowledge-graph/graph.yaml (description and edges of the capability),
#          ontologies/management/domain-models/domain-map.md (Payroll & benefits; Decisions from review:
#          time worked and leave; a team member's long absence),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/voluntary-separation stage 4;
#          mgmt:journey/leave-request; mgmt:journey/long-absence)
# rules: mgmt:catalog/policy/obligations-published-once-for-every-domain, mgmt:catalog/invariant/only-management-ends-employment
# Not covered, because undecided: whether unused leave is paid, carried or lost when employment ends;
# a request outside the entitlement; whether anyone agrees the timing of leave; what a member's team is
# told of an absence; what makes an absence long; a person who does not return; which leave Durion offers.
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
