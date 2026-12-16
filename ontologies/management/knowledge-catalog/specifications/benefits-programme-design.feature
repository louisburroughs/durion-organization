# id: mgmt:catalog/specification/benefits-programme-design
# status: accepted
# version: 1.0.0
# steward: mgmt:role/well-being-and-safety-coordinator
# capability: mgmt:capability/benefits-programme-design
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Human Resources; Organizational
#          well-being; Payroll & benefits), ontologies/management/domain-models/context-map.md
#          (Benefits & wellness providers and Organizational well-being),
#          ontologies/management/knowledge-graph/graph.yaml (the capability's description, mode and
#          provider), mgmt:catalog/contract/benefits-administration (precondition 2, guarantee 2),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 17, Human Resources 18)
# rules: mgmt:catalog/policy/benefits-notices-to-a-new-employee
# Not covered, because undecided: which plans are offered and to whom; whether the Management Team's
# consensus or a budget approval is needed; how Compliance joins; a programme changed or ended while
# employees are enrolled.
# See Open questions in capabilities/benefits-programme-design.md.
Feature: Benefits programme design

  @proposed
  Scenario: A benefits programme is chosen from the options the benefits adviser prepares
    Given a benefits adviser has prepared options for the benefits programme
    When the Well-being and safety coordinator chooses among the options and approves a programme
    Then that programme is the benefits programme offered to employees
    And the choice is Durion's, not the adviser's

  @proposed
  Scenario: Nothing is on offer until a programme is approved
    Given a benefits programme has been proposed
    When it has not been approved by the Well-being and safety coordinator
    Then none of its plans is a benefit plan on offer

  Scenario: The plans of an approved programme are the plans administered
    Given a benefits programme has been approved
    When its plans are passed on to be administered
    Then they are the benefit plans on offer in Payroll & benefits
    And employees are enrolled only in those plans

  Scenario: Designing a programme enrols nobody
    Given a benefits programme has been approved
    When the design is complete
    Then no employee has been enrolled in a plan by the design
    And enrolment remains benefits administration in Payroll & benefits

  Scenario: Well-being chooses the provider and Procurement contracts it
    Given a benefits provider has been chosen in Organizational well-being
    When the provider is to be engaged
    Then the provider is sourced and contracted in Procurement, and the contract is held there
    And the provider is engaged in advance of any need

  Scenario: A plan is offered only with a plan document and named fiduciaries
    Given a benefits programme has been approved
    And one of its plans has no plan document or no named fiduciaries
    When the plans are to be offered
    Then that plan is not offered

  Scenario: A failed renewal extends the current plans
    Given a benefit plan is on offer
    When its renewal fails
    Then the current plan is extended and stays on offer

  Scenario: Benefits advisers receive aggregates only
    Given a benefits adviser prepares options
    When facts about the workforce are given to the adviser
    Then they are given in aggregate only
