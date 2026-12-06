# id: tech:catalog/specification/observability-pattern-design
# status: draft
# steward: TBD
# capability: tech:capability/observability-pattern-design
# sources: ontologies/technical/domain-models/domain-map.md (Reference architectures & patterns, "including how
#          to observe them"; purpose, "Practices and tooling, not execution" and "Demonstrate, don't police";
#          scope decisions "DevOps, CI/CD & reliability" and "Production operations"; Decisions from review
#          "Who approves technical standards?"),
#          ontologies/technical/domain-models/context-map.md (section 1, "observability patterns"),
#          ontologies/technical/domain-models/journey-map.md (Reference architecture from proven pattern to
#          retirement, stage 3),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production (point 1)
# Not covered, because undecided: what a pattern contains; what "workable" is checked against; whether the
# Observability tooling engineer's view is needed before approval; whether the demonstration must be
# confirmed first; personal data a pattern may tell a team to capture; revision and retirement. See Open
# questions in capabilities/observability-pattern-design.md.
Feature: Observability pattern design

  Scenario: An observability pattern is made available once the Reference architect approves it
    Given a reference architecture is being prepared from a proven pattern
    And an observability pattern for it has been drafted with AI
    When the Reference architect approves the pattern as workable for a team that runs the architecture
    Then the observability pattern is made available to Reliability & observability practices
    And it is recorded with the reference architecture it describes

  Scenario: A drafted pattern that is not approved, or is declined, is made available to no one
    Given an observability pattern has been drafted with AI
    When the Reference architect has not approved it, or declines it
    Then the pattern is not made available to Reliability & observability practices
    And the patterns already made available are unchanged

  Scenario: An observability pattern describes how to observe, and the Technical Team runs nothing
    Given an observability pattern has been made available
    When a Product Team runs a product built on the reference architecture
    Then the team decides whether and how to observe its product
    And the Technical Team installs, operates and monitors nothing in the product

  Scenario: An observability pattern binds no team
    Given an observability pattern has been made available
    When a team considers it
    Then the team is free not to use it
    And only a standard approved in the Management Team's Standards subdomain would bind the team
