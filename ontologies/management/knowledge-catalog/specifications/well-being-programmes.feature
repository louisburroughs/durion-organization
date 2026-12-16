# id: mgmt:catalog/specification/well-being-programmes
# status: accepted
# version: 1.0.0
# steward: mgmt:role/well-being-and-safety-coordinator
# capability: mgmt:capability/well-being-programmes
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Human Resources; Organizational well-being),
#          ontologies/management/domain-models/journey-map.md (Carrying out a collective separation, stage 7;
#          Running well-being programmes), ontologies/management/knowledge-graph/graph.yaml (mode reason),
#          mgmt:catalog/contract/people-strategy (guarantee 3),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 4, Human Resources 18)
# rules: mgmt:catalog/invariant/only-management-ends-employment
# Not covered, because undecided: what a programme holds; how long support lasts after employment ends,
# and support for an employee's family; what may be given to a provider; the level of aggregation in a
# small group.
# See Open questions in capabilities/well-being-programmes.md.
Feature: Well-being programmes

  @proposed
  Scenario: A well-being programme runs for the remote workforce
    Given the Well-being and safety coordinator has designed a well-being programme
    When the programme is delivered
    Then the programme is running for the remote workforce
    And a person leads its delivery

  Scenario: Take-up and effect are known in aggregate
    Given a well-being programme is running
    When its take-up and effect are reviewed
    Then take-up and effect are known in aggregate
    And no individual's take-up leaves Human Resources

  Scenario: Well-being support is available to the people affected by a collective separation
    Given a collective separation measure has recorded the people affected
    When the measure is announced
    Then well-being support is available from the announcement
    And it is available to those who leave and to those who stay
    And the support ends nobody's employment
    And who is affected remains as the measure recorded it

  Scenario: Support is delivered by a provider engaged in advance
    Given a well-being provider has been chosen in Organizational well-being
    And the provider has been contracted in Procurement, where the contract is held
    When well-being support is needed for an event
    Then the support is delivered by that provider
    And no provider is first sought when the event happens

  Scenario: Only an agreed people strategy is carried into a well-being programme
    Given a people strategy has been drafted
    And the Management Team has not agreed it
    When a well-being programme is designed
    Then nothing is carried from the drafted strategy into the programme
