# id: bss:catalog/specification/service-satisfaction-measurement
# status: accepted
# version: 1.0.0
# steward: bss:role/service-demand-analyst
# capability: bss:capability/service-satisfaction-measurement
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/domain-models/domain-map.md (Service Management; Scope decisions, Funding),
#          ontologies/business-support/domain-models/context-map.md (design principles 2 and 3; section 4, Product Teams),
#          ontologies/business-support/knowledge-graph/graph.yaml (the capability's description and mode),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 6)
# rules: bss:catalog/policy/usage-is-not-a-basis-for-charging,
#        bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
# Not covered, because undecided: when a request counts as handled outside Coaching & Advice; how coaching
# services are asked about; what counts as a poor result and what the follow-up is; what the review
# afterwards covers; a service for which no team answered; what an answer may hold about a person.
# See Open questions in capabilities/service-satisfaction-measurement.md.
Feature: Service satisfaction measurement

  Scenario: A team that used a service is asked how its request was handled
    Given a team's request for a Business Support service has been recorded as service usage
    And the request has been handled
    When the satisfaction question is put for that request
    Then the team that made the request is asked how well it was handled
    And no team that did not use the service is asked about it

  Scenario: The result is reported alongside usage and service level performance and reviewed afterwards
    Given teams have given satisfaction answers about a service they used
    When the satisfaction result is reported
    Then the satisfaction result rests on the answers the teams gave
    And it is reported alongside service usage and service level performance
    And the Service demand analyst reviews it after it has been reported

  Scenario: Feedback on the people-practice materials is not collected here
    Given a scheduled review of the people-practice materials has fallen due
    When feedback on the materials is to be collected from teams and screeners
    Then it is collected in People-practice training & materials
    And Service satisfaction measurement neither asks for it nor reports it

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
