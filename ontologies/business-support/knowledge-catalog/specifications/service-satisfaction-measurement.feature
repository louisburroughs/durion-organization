# id: bss:catalog/specification/service-satisfaction-measurement
# status: draft
# steward: TBD
# capability: bss:capability/service-satisfaction-measurement
# sources: ontologies/business-support/domain-models/domain-map.md (Service Management; Scope decisions, Funding),
#          ontologies/business-support/domain-models/context-map.md (design principles 2 and 3; section 4, Product Teams),
#          ontologies/business-support/domain-models/journey-map.md (Keeping people-practice materials current, stage 1),
#          ontologies/business-support/knowledge-graph/graph.yaml (the capability's description and mode)
# rules: bss:catalog/policy/usage-is-not-a-basis-for-charging
# Limited to the journey bss:journey/people-practice-materials-upkeep, stage 1.
# Not covered, because undecided: feedback from screeners; when a request counts as handled; how coaching
# services are asked about; what counts as a poor result and what the follow-up is; what the review
# afterwards covers; a service for which no team answered; what an answer may hold about a person.
# See Open questions in capabilities/service-satisfaction-measurement.md.
Feature: Service satisfaction measurement

  Scenario: A team that used a service is asked how its request was handled
    Given a team's request for a people-practice service has been recorded as service usage
    When the satisfaction question is put for that request
    Then the team that made the request is asked how well it was handled
    And no team that did not use the service is asked about it

  Scenario: The result is reported alongside usage and service level performance and reviewed afterwards
    Given teams have given satisfaction answers about the people-practice services they used
    When the satisfaction result is reported
    Then the satisfaction result rests on the answers the teams gave
    And it is reported alongside service usage and service level performance
    And the Service demand analyst reviews it after it has been reported

  Scenario: The satisfaction result informs the review of the people-practice materials
    Given a scheduled review of the people-practice materials has fallen due
    And a satisfaction result for the people-practice services has been reported
    When feedback from teams is collected for the review
    Then the satisfaction result is available to the People-practice trainer
    And whether and how the materials are revised remains for the review and the People-practice trainer's approval of a release

  Scenario: A team that does not answer is still served
    Given a team has been asked how its request was handled
    And the team has given no satisfaction answer
    When the team asks for a Business Support service again
    Then its request is taken as any other team's request is
    And no service is withheld because it did not answer

  Scenario: The satisfaction result is never a basis for charging a team
    Given a satisfaction result has been reported alongside service usage
    When the satisfaction result is asked for as a basis for charging a team
    Then it is not provided for that purpose
    And no team is charged for its use of Business Support services
