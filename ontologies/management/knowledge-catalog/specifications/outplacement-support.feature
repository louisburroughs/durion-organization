# id: mgmt:catalog/specification/outplacement-support
# status: draft
# steward: TBD
# capability: mgmt:capability/outplacement-support
# sources: ontologies/management/domain-models/domain-map.md (Human Resources, Employment & separation;
#          Procurement), ontologies/management/knowledge-graph/graph.yaml (mode reason; edges to
#          Procurement and Organizational well-being), ontologies/management/domain-models/journey-map.md
#          (collective-separation, stage 7),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 4, 18)
# rules: mgmt:catalog/invariant/only-management-ends-employment
# Not covered, because undecided: whether a resignation or a retirement counts as a separation by
# Durion; what happens when the provider does not deliver or when the person does not take the
# help up; which facts are handed to the provider; whose budget carries the cost.
# See Open questions in capabilities/outplacement-support.md.
Feature: Outplacement support

  Scenario: Help to find the next work is arranged for a departing employee
    Given an employee's departure is established
    And an outplacement provider has been contracted through Procurement
    When the Employment and separation officer approves the arrangement for that departure
    Then the departing employee is handed over to the outplacement provider
    And what comes back from the provider is recorded

  Scenario: An arrangement takes effect only when a role holder has approved it
    Given an arrangement has been prepared for a departing employee
    When the arrangement has not been approved
    Then the departing employee is not handed over to the outplacement provider

  Scenario: The outplacement provider is contracted in Procurement
    Given no outplacement provider has been contracted
    When help is to be arranged for a departing employee
    Then the contracting of a provider is asked of Procurement
    And no provider is contracted in Employment & separation

  Scenario: Arranging help decides nothing about the separation
    Given help is arranged for a departing employee
    When the arrangement is approved
    Then the arrangement ends nobody's employment
    And the arrangement changes no termination decision
