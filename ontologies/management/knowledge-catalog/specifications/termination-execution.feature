# id: mgmt:catalog/specification/termination-execution
# status: accepted
# version: 1.0.0
# steward: mgmt:role/employment-and-separation-officer
# capability: mgmt:capability/termination-execution
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Human Resources, Employment & separation),
#          ontologies/management/knowledge-graph/graph.yaml (mode reason; edge to Payroll & benefits),
#          ontologies/management/domain-models/journey-map.md (termination; collective-separation),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 2),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Management 15)
# rules: mgmt:catalog/invariant/only-management-ends-employment
# Not covered, because undecided: whether access is revoked before the person is told; when the
# employment ends and what is owed by then (the law is not in the RAG).
# See Open questions in capabilities/termination-execution.md.
Feature: Termination execution

  Scenario: The team is told when the member is told, never before
    Given a decision to terminate a team member's employment is recorded
    And a person has not yet told the member
    When the member's team is to be told of the departure
    Then nothing is passed to the team
    And the team is told the fact of the departure only once the member has been told

  @proposed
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

  Scenario: Termination execution hands over no final pay
    Given a decision to terminate an employee's employment is recorded
    When the termination is carried out
    Then termination execution pays nothing and hands no final pay to Payroll & benefits
    And final pay is handed over by offboarding, as for every leaver

  Scenario: Settlement after a resignation or a death is not asked of termination execution
    Given an employee has resigned, is retiring or has died
    And no termination has been decided
    When the settlement of final pay is to start
    Then termination execution carries out nothing
    And the settlement starts from offboarding

  Scenario: A person whose termination is carried out is passed on to offboarding
    Given an employee has been told that the employment is ended
    When the termination is recorded as carried out
    Then the person is passed on to offboarding
