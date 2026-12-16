# id: bss:catalog/specification/screening-criteria-definition
# status: accepted
# version: 1.0.0
# steward: bss:role/candidate-screener
# capability: bss:capability/screening-criteria-definition
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# Roles named here are roles from the graph, accepted in approval round 4a.
# sources: ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 2)
# rules: bss:catalog/policy/screening-is-advisory, bss:catalog/policy/people-practice-materials-follow-management-frameworks, pt:catalog/policy/team-selects-its-own-members
Feature: Screening criteria definition
  The criteria candidates are filtered against are agreed with the requesting
  team before screening starts. The hiring decision is the team's.

  Scenario: Criteria are agreed with the requesting team before screening starts
    Given a team has an open role
    And the team has asked Business Support to screen candidates for it
    When the screening criteria for the role have been agreed with the team
    Then candidates for the role are filtered against those criteria
    And no candidate was filtered before the criteria were agreed

  Scenario: The criteria rest on the role's requirements and the screening guides
    Given a team has asked Business Support to screen candidates for its open role
    When the screening criteria for the role are drawn up
    Then they rest on the requirements of the role the team has given
    And they follow the screening guides

  Scenario: No agreed criteria, no screening, and the team still decides
    Given a team has asked Business Support to screen candidates for its open role
    And no screening criteria have been agreed with the team
    When the team goes on with its hiring
    Then no candidate is filtered for that role
    And the team does not need agreed criteria or a screening result to make its hiring decision

  Scenario: No request, no criteria
    Given a team has an open role
    And the team has not asked Business Support to screen candidates
    When the team runs its own hiring
    Then no screening criteria are drawn up for that role

  Scenario: Criteria are checked against equal-employment rules before screening starts
    Given the screening criteria for a team's open role have been agreed with the team
    When screening is to start
    Then the candidate screener has checked the criteria against the published hiring practices
    And against US federal equal-employment rules
    And no candidate is filtered against criteria that have not been checked

  Scenario: Regulatory & compliance advisory is asked only when the screening role is unsure
    Given the candidate screener is checking the screening criteria for a team's open role
    When the candidate screener is unsure whether a criterion meets equal-employment rules
    Then Regulatory & compliance advisory is asked about that criterion
    And when the candidate screener is not unsure, the check does not wait for Regulatory & compliance advisory
