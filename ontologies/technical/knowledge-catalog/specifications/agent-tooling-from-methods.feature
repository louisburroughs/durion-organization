# id: tech:catalog/specification/agent-tooling-from-methods
# status: accepted
# version: 1.0.0
# steward: tech:role/agent-methods-engineer
# capability: tech:capability/agent-tooling-from-methods
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/domain-models/domain-map.md (Domain agent methods; Automation & agent tooling; purpose
#          rules "Practices and tooling, not execution" and "Demonstrate, don't police"),
#          ontologies/technical/domain-models/context-map.md (section 1, "agent tooling"; section 3, anti-corruption layer),
#          ontologies/technical/domain-models/journey-map.md (Turning agent methods into reusable tooling),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate mode and reason),
#          guidelines/product-ontology/README.md (rule 5),
#          ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 1, 8, 11 and 12;
#          Experimentation & Innovation 15),
#          ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (R-07, tech4-085)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        tech:catalog/policy/one-register-of-recommendations-and-adoptions
# Use beyond the origin means at least one Product Team other than the origin team (P-77, third open register);
# test data is synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts only (P-78).
# The Agent methods engineer approves the selection and the Agent tooling engineer prepares it (R-07, fourth open register).
# Not covered, because undecided: what happens to approved tooling when its method is revised.
# See Open questions in capabilities/agent-tooling-from-methods.md.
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

  Scenario: A method is selected for tooling only once it is used beyond its origin
    Given a published domain agent method is used only by the team it came from
    When tooling for it is asked for
    Then the method is not selected for tooling yet

  Scenario: Use by one Product Team besides the origin team counts as use beyond the origin
    Given a published domain agent method is used by the team it came from and by one other Product Team
    When tooling for it is asked for
    Then the method counts as used beyond its origin and may be selected for tooling

  Scenario: The Agent tooling engineer prepares the selection and the Agent methods engineer approves it
    Given a published domain agent method is used by at least one Product Team other than the origin team
    When the Agent tooling engineer has prepared the selection and shown that use
    Then the method is selected for tooling only once the Agent methods engineer approves the selection

  Scenario: Only allowed data (synthetic data, the team's own test accounts, public data that relates to no person, Durion's non-personal artifacts) are used to test the tooling
    Given tooling is being built from a selected method in a tools-development sandbox
    When customer or personal data is offered to test it
    Then the data does not go into the sandbox
    And the tooling is tested only with synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts

  Scenario: Approved tooling follows the full innovation path
    Given the Agent methods engineer has approved the built tooling
    When it goes on towards adoption
    Then it is validated in use beyond its origin team, in at least one product
    And the validation checks that it still leaves meaning to human stewards in other teams' contexts
    And it passes reuse readiness, a licence check, component intake and adoption documentation
    And adopting teams are helped through Component adoption support

  Scenario: A failed validation or packaging withdraws the approval and returns the tooling for change
    Given the Agent methods engineer has approved the built tooling
    When its validation beyond the origin team or its packaging fails
    Then the approval is withdrawn
    And the tooling returns to be changed and does not go on to any team

  Scenario: A released version is entered in the one register
    Given the Agent methods engineer has approved the release of the tooling
    When it is released
    Then the version is entered in the one register of recommendations and adoptions, with the teams that adopt it
