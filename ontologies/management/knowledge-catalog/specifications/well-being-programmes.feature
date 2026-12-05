# id: mgmt:catalog/specification/well-being-programmes
# status: draft
# steward: TBD
# capability: mgmt:capability/well-being-programmes
# sources: ontologies/management/domain-models/domain-map.md (Human Resources; Organizational well-being),
#          ontologies/management/domain-models/journey-map.md (Carrying out a collective separation, stage 7;
#          Running well-being programmes), ontologies/management/knowledge-graph/graph.yaml (mode reason),
#          mgmt:catalog/contract/people-strategy (guarantee 3)
# rules: mgmt:catalog/invariant/only-management-ends-employment
# Not covered, because undecided: what a programme holds; support for people whose employment has ended
# or for an employee's family; when support starts in a collective separation; an outside provider and
# what may be given to it; the level of aggregation in a small group.
# See Open questions in capabilities/well-being-programmes.md.
Feature: Well-being programmes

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
    When the collective separation reaches outplacement and well-being support
    Then well-being support is available to the people affected
    And the support ends nobody's employment
    And who is affected remains as the measure recorded it

  Scenario: Only an agreed people strategy is carried into a well-being programme
    Given a people strategy has been drafted
    And the Management Team has not agreed it
    When a well-being programme is designed
    Then nothing is carried from the drafted strategy into the programme
