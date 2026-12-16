# id: tech:catalog/specification/standards-check-definition
# status: accepted
# version: 1.0.0
# steward: tech:role/standards-proposer
# capability: tech:capability/standards-check-definition
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Technical standards; CI/CD practices & pipeline
#          tooling; scope decisions; Decisions from review, "Who approves technical standards?"),
#          ontologies/technical/domain-models/context-map.md ("standards checks"),
#          ontologies/technical/domain-models/journey-map.md (Turning an approved standard into a documentation
#          and permissions check), ontologies/technical/knowledge-graph/graph.yaml (description, mode, roles),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-058)
# rules: tech:catalog/policy/engineering-principles-architecture (EP-ARC-04, -14), tech:catalog/policy/engineering-principles-security (EP-SEC-02, -05, -11), tech:catalog/policy/engineering-principles-delivery (EP-OPS-01, -04), tech:catalog/policy/engineering-principles-user-experience (EP-UX-04)
# Not covered, because undecided: whether Standards also confirms a definition; whether a check may be made
# mandatory in team pipelines; how a shortfall found by a check reaches Standards; definitions for standards
# that embed a security policy; revised and retired standards. See Open questions in
# capabilities/standards-check-definition.md.
Feature: Standards check definition

  Scenario: A confirmed check definition is available to pipeline tooling
    Given a standard that a pipeline can test has been approved in Standards
    And the testable rules for it have been drafted with AI help
    When the Standards proposer confirms that the rules mean what was approved in Standards
    Then the check definition is available to CI/CD practices & pipeline tooling to implement

  @proposed
  Scenario: A drafted definition that is not confirmed goes nowhere
    Given testable rules for an approved standard have been drafted with AI help
    When the Standards proposer declines them, or has not confirmed them
    Then no check definition is available to pipeline tooling
    And the definitions already confirmed are unchanged

  Scenario: No check is defined for a standard that is not approved
    Given a proposed standard has not been approved in Standards
    When a check definition is sought for it
    Then no check definition is made
    And the proposal does not bind any team

  Scenario: The definition adds nothing to the approved standard and runs nothing
    Given a check definition has been confirmed for an approved standard
    When the check is implemented and run
    Then the definition requires nothing that the approved standard does not require
    And the check runs in each Product Team's own pipeline, not in the Technical Team
    And the approved standard is unchanged by the definition
