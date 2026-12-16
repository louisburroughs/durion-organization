# id: pt:catalog/specification/mandatory-change-planning
# status: accepted
# version: 1.0.0
# steward: pt:role/work-coordinator
# capability: pt:capability/mandatory-change-planning
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (candidate),
#          ontologies/product-team/domain-models/context-map.md (Project management row on mandatory cross-team changes),
#          ontologies/product-team/domain-models/journey-map.md (Fitting a mandatory change into the team's work),
#          mgmt:catalog/contract/mandatory-cross-team-change-coordination (guarantees 1 and 4),
#          mgmt:catalog/contract/shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates
# rules: mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management,
#        pt:catalog/invariant/consensus-not-voting
# Not covered, because undecided: what progress consists of and how often it is reported; whether the team may ask
# for a later date or an exception; what follows a missed date; how the members approve the plan.
# See Open questions in capabilities/mandatory-change-planning.md.
Feature: Mandatory change planning

  @proposed
  Scenario: A declared mandatory change is planned into the team's work
    Given Shared services management has published a change declared mandatory with its fixed date
    When a plan that fits the change against the team's other commitments is drafted
    And the members approve the plan
    Then the change is part of the team's planned work toward the fixed date

  @proposed
  Scenario: A drafted plan is not the team's plan
    Given a plan for a declared mandatory change has been drafted with AI help
    When the members have not approved it
    Then nothing in the draft is the team's planned work

  Scenario: Other work displaced by the change is re-planned only on the team's decision
    Given a plan for a declared mandatory change would displace other planned work
    When the trade-off is put to the team
    Then the other work is re-planned only once the team has decided the trade-off by consensus
    And the mandatory change itself is not set aside

  Scenario: The team's plan is not put to the Management Team for approval
    Given the team has approved its plan for a declared mandatory change
    When the plan is ready
    Then it is not submitted to Shared services management for approval
    And the team's progress toward the fixed date is reported back to Shared services management

  Scenario: A change that has not been declared is not planned as mandatory
    Given a change has been prepared but not declared mandatory
    When the team is told of it
    Then the team does not plan it as a mandatory change
