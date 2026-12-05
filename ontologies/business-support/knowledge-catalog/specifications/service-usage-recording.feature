# id: bss:catalog/specification/service-usage-recording
# status: draft
# steward: TBD
# capability: bss:capability/service-usage-recording
# sources: ontologies/business-support/domain-models/domain-map.md (Service Management; Funding),
#          ontologies/business-support/domain-models/context-map.md (design principles 1 and 2; row
#          "service usage"),
#          ontologies/business-support/domain-models/journey-map.md (Equipping a team to hire and
#          interview, stage 1),
#          ontologies/business-support/knowledge-graph/graph.yaml (description and reason for the mode)
# rules: bss:catalog/policy/usage-is-not-a-basis-for-charging
# Not covered, because undecided: what is recorded of what a team used beyond its request, and
# whether usage is recorded at the request or at delivery; the fixed rules a usage record is made
# under; confidential services; unlisted requests; a request withdrawn or changed; who may read the
# record; retention. See Open questions in capabilities/service-usage-recording.md.
Feature: Service usage recording

  Scenario: A team's recorded training request is recorded as service usage
    Given a team's service request for hiring and interviewing training has been recorded at intake
    When service usage is recorded
    Then the record of service usage shows that the team asked for that service
    And it rests on the recorded service request only

  Scenario: Recording service usage asks nothing of the team
    Given a team's service request has been recorded at intake
    When service usage is recorded
    Then the team is asked to approve nothing
    And the team's request is neither approved nor refused by the recording

  Scenario: Recorded service usage is never a basis for charging a team
    Given a team's service usage has been recorded
    When the record of service usage is asked for as a basis for charging the team
    Then it is not provided for that purpose
    And no team is charged for its use of Business Support services

  Scenario: No service usage is recorded where no service request was recorded
    Given no service request has been recorded at intake for a team and a service
    When service usage is to be recorded for that team and service
    Then no service usage is recorded

  Scenario: Recorded service usage is there for reporting, planning and satisfaction measurement
    Given a team's service usage has been recorded
    When the Service demand analyst draws on the record of service usage
    Then the team's recorded request is there to report back to the team, to plan Business Support's capacity and to ask the team how its request was handled
