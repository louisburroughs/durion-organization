# id: mgmt:catalog/specification/termination-execution
# status: draft
# steward: TBD
# capability: mgmt:capability/termination-execution
# sources: ontologies/management/domain-models/domain-map.md (Human Resources, Employment & separation),
#          ontologies/management/knowledge-graph/graph.yaml (mode reason; edge to Payroll & benefits),
#          ontologies/management/domain-models/journey-map.md (termination; collective-separation)
# rules: mgmt:catalog/invariant/only-management-ends-employment
# Not covered, because undecided: whether access is revoked before the person is told; what the
# person's team is told; when the employment ends and what is owed by then (the law is not in the
# RAG); settlement after a resignation or a death, which two journeys place here.
# See Open questions in capabilities/termination-execution.md.
Feature: Termination execution

  Scenario: A decided termination is carried out and a person tells the employee
    Given a decision to terminate an employee's employment is recorded
    When the termination is carried out
    Then a person tells the employee that the employment is ended
    And the employee is not told by an AI agent

  Scenario: No termination is carried out without a recorded decision
    Given no decision to terminate an employee's employment is recorded
    When a termination of that employee is asked for
    Then nothing is carried out
    And the person is still an employee of Durion

  Scenario: Final pay and benefits are settled in Payroll & benefits
    Given a decision to terminate an employee's employment is recorded
    When the termination is carried out
    Then the settlement of the employee's final pay and benefits is passed to Payroll & benefits
    And carrying out the termination pays nothing itself

  Scenario: A person whose termination is carried out is passed on to offboarding
    Given an employee has been told that the employment is ended
    And the settlement of final pay and benefits has been passed to Payroll & benefits
    When the termination is recorded as carried out
    Then the person is passed on to offboarding
