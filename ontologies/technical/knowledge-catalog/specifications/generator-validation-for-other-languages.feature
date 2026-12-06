# id: tech:catalog/specification/generator-validation-for-other-languages
# status: draft
# steward: TBD
# capability: tech:capability/generator-validation-for-other-languages
# sources: ontologies/technical/domain-models/domain-map.md (MCP tool generation; purpose rules; scope decision
#          "Production operations"), ontologies/technical/domain-models/journey-map.md (Taking up a change to the MCP
#          specification, stage 3; Validating a generator written in another language),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate mode and reason)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production
# Not covered, because undecided: whether a finding recorded before a specification change still holds after it; the
# reference set of inputs and what counts as equivalent; the routes for a finding and a difference report outside
# MCP tool generation; whether OpenAPI and permissions generation in another technology is validated here. See Open
# questions in capabilities/generator-validation-for-other-languages.md.
Feature: Generator validation for other languages

  Scenario: A generator in another language is recorded as equivalent only after its catalog is compared from the same inputs
    Given a generator written for another language is to be validated
    And a reference generator version has been released by MCP tool catalog generation
    When both generators are run on the same OpenAPI.yaml and permissions.yaml
    And the comparison finds their MCP tool catalogs equivalent
    Then the generator in another language is recorded as equivalent to that reference generator version

  Scenario: An AI-written test suite is used only once the MCP generator maintainer approves it
    Given a test suite for the comparison has been written with AI
    When the MCP generator maintainer has not approved it
    Then no finding rests on it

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
