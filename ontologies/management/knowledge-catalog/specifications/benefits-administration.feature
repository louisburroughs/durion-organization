# id: mgmt:catalog/specification/benefits-administration
# status: draft
# steward: TBD
# capability: mgmt:capability/benefits-administration
# sources: ontologies/management/domain-models/domain-map.md (Human Resources: Organizational
#          well-being; Payroll & benefits), ontologies/management/domain-models/context-map.md
#          (Benefits & wellness providers and Payroll & benefits),
#          ontologies/management/domain-models/journey-map.md (new-hire-employment, stage 7;
#          benefits-enrolment-and-claims, outcome and stages 2 and 3),
#          ontologies/management/knowledge-graph/graph.yaml (the capability's description and edges)
# Scope: the enrolment of a new employee only (mgmt:journey/new-hire-employment, stage 7).
# No benefits law is stated: none is in the RAG.
# Not covered, because outside this journey: life-event changes, claims, programme renewal.
# Not covered, because undecided: which plans are on offer; who is eligible, from when and how long a
# new employee has to choose; an employee who makes no choice; a provider that does not confirm;
# benefits that differ by where the person works.
# See Open questions in capabilities/benefits-administration.md.
Feature: Benefits administration

  Scenario: A new employee is enrolled in the benefit plans the employee chose
    Given a new employee's employment record is open and states where the person works
    And benefit plans are on offer
    When the employee has chosen among the plans on offer
    And the Payroll and benefits administrator enrols the employee with the benefits provider
    Then the employee is enrolled in the plans the employee chose

  Scenario: Enrolment is only in plans that are on offer
    Given the benefit plans on offer are the ones designed in Organizational well-being
    When a new employee is enrolled
    Then the employee is enrolled only in plans that are on offer
    And no plan has been designed, added or changed by the enrolment

  Scenario: The payroll deductions match the enrolment
    Given a new employee has been enrolled in the plans the employee chose
    When the enrolment is complete
    Then the deductions that follow from the enrolment have been passed to payroll processing
    And the deductions match the plans the employee is enrolled in
