# id: mgmt:catalog/specification/benefits-programme-design
# status: draft
# steward: TBD
# capability: mgmt:capability/benefits-programme-design
# sources: ontologies/management/domain-models/domain-map.md (Human Resources; Organizational
#          well-being; Payroll & benefits), ontologies/management/domain-models/context-map.md
#          (Benefits & wellness providers and Organizational well-being),
#          ontologies/management/knowledge-graph/graph.yaml (the capability's description, mode and
#          provider), mgmt:catalog/contract/benefits-administration (precondition 2, guarantee 2)
# rules: mgmt:catalog/policy/benefits-notices-to-a-new-employee
# Not covered, because undecided: which plans are offered and to whom; what an adviser may be given
# about the workforce; whether the Management Team's consensus or a budget approval is needed; how
# Procurement and Compliance join; a programme changed or ended while employees are enrolled.
# See Open questions in capabilities/benefits-programme-design.md.
Feature: Benefits programme design

  Scenario: A benefits programme is chosen from the options the benefits adviser prepares
    Given a benefits adviser has prepared options for the benefits programme
    When the Well-being and safety coordinator chooses among the options and approves a programme
    Then that programme is the benefits programme offered to employees
    And the choice is Durion's, not the adviser's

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
