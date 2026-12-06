# id: tech:catalog/specification/agent-tooling-from-methods
# status: draft
# steward: TBD
# capability: tech:capability/agent-tooling-from-methods
# sources: ontologies/technical/domain-models/domain-map.md (Domain agent methods; Automation & agent tooling; purpose
#          rules "Practices and tooling, not execution" and "Demonstrate, don't police"),
#          ontologies/technical/domain-models/context-map.md (section 1, "agent tooling"; section 3, anti-corruption layer),
#          ontologies/technical/domain-models/journey-map.md (Turning agent methods into reusable tooling),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate mode and reason),
#          guidelines/product-ontology/README.md (rule 5)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        tech:catalog/policy/one-register-of-recommendations-and-adoptions
# Not covered, because undecided: when a method is in "enough use" and how a method is selected; what happens to
# approved tooling when its method is revised; which data may be used for testing in a sandbox; whether a later
# release step approves again. See Open questions in capabilities/agent-tooling-from-methods.md.
Feature: Agent tooling from methods

  Scenario: Tooling is built only from a published domain agent method, in a tools-development sandbox
    Given a domain agent method has been published to Product Teams
    And the method has been selected for tooling
    And a tools-development sandbox is ready
    When the tooling is built and tested
    Then it implements that method and no other
    And it is built and tested in the Technical Team's tools-development sandbox and not in production

  Scenario: Built tooling does not go on until the Agent methods engineer finds it still matches the method
    Given tooling has been built from a method with AI
    And the Agent methods engineer has not approved it
    When validation beyond the originating team is to start
    Then the tooling does not go on to validation, packaging or any team

  Scenario: Tooling the Agent methods engineer declines does not stand
    Given the Agent methods engineer has found that built tooling departs from its method
    When the decline is recorded
    Then the tooling does not go on
    And tooling approved earlier for the method is unchanged

  Scenario: The tooling leaves meaning to human stewards
    Given approved tooling implements a domain agent method
    When a team runs it on its own ontology work
    Then what the tooling produces stays a proposal for the team's human stewards to decide
    And no rule enters a team's catalog because the tooling proposed it

  Scenario: Approved tooling goes on to validation and binds no team
    Given the Agent methods engineer has approved the built tooling
    When the approval is recorded
    Then the tooling is available for validation beyond the originating team
    And no team is required to adopt it
