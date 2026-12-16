# id: bss:catalog/specification/demand-and-capacity-planning
# status: accepted
# version: 1.0.0
# steward: bss:role/service-demand-analyst
# capability: bss:capability/demand-and-capacity-planning
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Service Management; Funding),
#          ontologies/business-support/domain-models/context-map.md (design principles 1 and 3; rows
#          "service usage" and "demand for capacity planning"),
#          ontologies/business-support/domain-models/journey-map.md (Hiring a Business Support Team member, stages 1 and 2)
# rules: bss:catalog/policy/usage-is-not-a-basis-for-charging
# Limited to the journey bss:journey/member-hiring, stage 1.
# Not covered, because undecided: a service with no recorded usage; unmet and unlisted requests;
# demand that does not show in usage; a demand view that is not approved; the planning period;
# whether the approval reaches beyond the demand view to where capacity goes.
# See Open questions in capabilities/demand-and-capacity-planning.md.
Feature: Demand and capacity planning

  Scenario: A demand view is drawn from recorded usage
    Given teams' requests for Business Support services have been recorded as service usage
    When a demand view is proposed
    Then the demand view rests on the recorded service usage
    And it shows where Business Support's capacity is needed

  @proposed
  Scenario: A demand view is relied on only once the Service demand analyst has approved it
    Given a demand view has been proposed from recorded service usage
    When the Service demand analyst approves the demand view
    Then the approved demand view is available to the Business Support Team's own capacity planning
    And no demand view that has not been approved is relied on for planning

  Scenario: The demand view informs the staffing need and leaves the decision with the team
    Given an approved demand view shows demand for a service that the team's capacity does not meet
    When the Business Support Team identifies its staffing need
    Then the demand view is available to the Business Support work coordinator and the Business Support membership coordinator
    And whether a vacancy is opened remains the team's decision by consensus

  Scenario: The demand view is never a basis for charging a team
    Given an approved demand view shows what teams use of a service
    When the demand view is asked for as a basis for charging a team
    Then it is not provided for that purpose
    And no team is charged for its use of Business Support services

  Scenario: Coaching content does not appear in the demand view
    Given teams have used coaching services
    When a demand view is proposed
    Then the demand view carries no content of any coaching
