# id: tech:catalog/specification/standards-check-definition
# status: draft
# steward: TBD
# capability: tech:capability/standards-check-definition
# sources: ontologies/technical/domain-models/domain-map.md (Technical standards; CI/CD practices & pipeline
#          tooling; scope decisions; Decisions from review, "Who approves technical standards?"),
#          ontologies/technical/domain-models/context-map.md ("standards checks"),
#          ontologies/technical/domain-models/journey-map.md (Turning an approved standard into a documentation
#          and permissions check), ontologies/technical/knowledge-graph/graph.yaml (description, mode, roles)
# rules: none in a catalog (see "Rules it depends on" in the entry)
# Not covered, because undecided: whether Standards also confirms a definition; whether a check may be made
# mandatory in team pipelines; how a shortfall found by a check reaches Standards; definitions for standards
# that embed a security policy; revised and retired standards. See Open questions in
# capabilities/standards-check-definition.md.
Feature: Standards check definition

  Scenario: A confirmed check definition is available to pipeline tooling
    Given Standards has approved a standard that a pipeline can test
    And the testable rules for it have been drafted with AI help
    When the Standards proposer confirms that the rules mean what Standards approved
    Then the check definition is available to CI/CD practices & pipeline tooling to implement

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
