# id: tech:catalog/specification/generator-validation-for-other-languages
# status: accepted
# version: 1.0.0
# steward: tech:role/mcp-generator-maintainer
# capability: tech:capability/generator-validation-for-other-languages
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (MCP tool generation; purpose rules; scope decision
#          "Production operations"), ontologies/technical/domain-models/journey-map.md (Taking up a change to the MCP
#          specification, stage 3; Validating a generator written in another language),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate mode and reason),
#          ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 4)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production
# Not covered, because undecided: the reference set of inputs and what counts as equivalent; the routes for a finding
# and a difference report outside MCP tool generation. See Open questions in
# capabilities/generator-validation-for-other-languages.md.
Feature: Generator validation for other languages

  Scenario: A generator in another language is recorded as equivalent only after its catalog is compared from the same inputs
    Given a generator written for another language is to be validated
    And a reference generator version has been released by MCP tool catalog generation
    When both generators are run on the same OpenAPI.yaml and permissions.yaml
    And the comparison finds their MCP tool catalogs equivalent
    Then the generator in another language is recorded as equivalent to that reference generator version

  @proposed
  Scenario: An AI-written test suite is used only once the MCP generator maintainer approves it
    Given a test suite for the comparison has been written with AI
    When the MCP generator maintainer has not approved it
    Then no finding rests on it

  @proposed
  Scenario: A difference the comparison cannot explain waits for the MCP generator maintainer
    Given the comparison finds a difference between the two catalogs that it cannot explain
    When the MCP generator maintainer has not approved a finding on that difference
    Then no finding is recorded for the generator in another language

  Scenario: A generator whose catalog differs is not recorded as equivalent
    Given the comparison finds the catalogs are not equivalent
    When the finding is recorded
    Then the generator in another language is not recorded as equivalent
    And the differences found are reported to the generator's authors

  Scenario: Validation runs only in tools-development sandboxes and binds no team
    Given a generator in another language is being validated
    When it is run for the comparison
    Then it runs only in a Technical Team tools-development sandbox and for no product
    And no team is required by the finding to use or to stop using any generator

  Scenario: A change to the MCP specification marks generators in other languages not yet validated
    Given a generator in another language is recorded as equivalent to a reference generator version
    When MCP specification tracking records a change to the MCP specification
    Then the generator in another language is marked not yet validated
    And it is recorded as equivalent again only after a new comparison with the updated reference generator

  Scenario: Only MCP generators in other languages are validated here
    Given OpenAPI or permissions generation written for another technology is offered for validation
    When validation is asked for
    Then it is not validated here
    And it is left to API documentation & contract tooling
