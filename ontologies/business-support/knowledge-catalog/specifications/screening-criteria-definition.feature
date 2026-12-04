# id: bss:catalog/specification/screening-criteria-definition
# status: draft
# steward: TBD
# capability: bss:capability/screening-criteria-definition
# Roles named here are candidate roles from the graph; none is agreed.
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
