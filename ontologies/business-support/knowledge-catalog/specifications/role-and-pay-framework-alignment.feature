# id: bss:catalog/specification/role-and-pay-framework-alignment
# status: accepted
# version: 1.0.0
# steward: bss:role/people-practice-trainer
# capability: bss:capability/role-and-pay-framework-alignment
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# Roles named here are roles from the graph, accepted in approval round 4a.
# sources: ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml
# rules: bss:catalog/policy/people-practice-materials-follow-management-frameworks,
#        mgmt:catalog/policy/published-roles-and-base-pay
Feature: Role and pay framework alignment
  Training and materials on hiring, interviewing, onboarding and feedback
  stay consistent with the Management Team's role and pay frameworks.

  Scenario: Materials used for a vacancy match the published frameworks
    Given the Management Team has published its role and pay frameworks
    And a Product Team is opening a vacancy within corporate hiring procedures
    When the team uses the people-practice materials for that vacancy
    Then what the materials say about roles and pay matches the published frameworks

  Scenario: A change to a framework is carried into the materials
    Given people-practice training and materials are aligned with the current frameworks
    When the Management Team changes a role and pay framework
    Then the affected training and materials are corrected to match the changed framework
    And the people-practice trainer has approved each correction

  Scenario: A doubt about the framework goes back to the Management Team
    Given a comparison finds that the materials and a framework differ
    And the difference appears to be a fault in the framework itself
    When the people-practice trainer reviews the difference
    Then the difference is referred to the Management Team
    And the materials do not state a role or a pay rate that the framework does not state
