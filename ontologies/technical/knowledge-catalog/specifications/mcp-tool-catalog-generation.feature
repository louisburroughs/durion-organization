# id: tech:catalog/specification/mcp-tool-catalog-generation
# status: accepted
# version: 1.0.0
# steward: tech:role/mcp-generator-maintainer
# capability: tech:capability/mcp-tool-catalog-generation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/domain-models/domain-map.md (MCP tool generation; purpose rules; scope decision
#          "Production operations"), ontologies/technical/domain-models/context-map.md (sections 1 and 4),
#          ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stage 20),
#          ontologies/technical/domain-models/journey-map.md (Releasing an MCP tool catalog generator),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate mode and reason),
#          guidelines/product-ontology/README.md (rule 8), guidelines/product-ontology/05-contracts-and-tools.md,
#          ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 1, 3, 4 and 8),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 8 and 19)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production
# Not covered, because undecided: what happens while no standard setting the permission-mapping rules is approved; the
# row for the register entry. See Open questions in
# capabilities/mcp-tool-catalog-generation.md.
Feature: MCP tool catalog generation

  Scenario: A generator version reaches Product Teams only once the MCP generator maintainer approves its release
    Given a generator version has been written with AI and tested in a tools-development sandbox
    When the MCP generator maintainer has not approved its release, or has declined it
    Then it is not released to any Product Team

  Scenario: Release waits on the permission-mapping test against the approved standard
    Given a generator version has been tested in a tools-development sandbox
    And its permission mapping has not passed the test against the permission-mapping rules of the approved standard
    When its release is asked for
    Then it is not released to any Product Team

  Scenario: A mapping that grants more than permissions.yaml allows is referred to Business Support
    Given the permission-mapping test finds that a generator version grants more than permissions.yaml allows
    When the result is recorded
    Then the version is not released
    And the finding is referred to Business Support's Data Management & Security

  Scenario: A released version is entered in the one register
    Given the MCP generator maintainer has approved the release of a generator version that passed its tests
    When it is released
    Then the version is entered in the one register of recommendations and adoptions, with the teams that adopt it

  Scenario: A failed validation or packaging withdraws the approval
    Given the MCP generator maintainer has approved a generator version's build or release
    When a later validation or packaging of that version fails
    Then the approval is withdrawn
    And the version is not offered as released

  Scenario: A released generator turns a product's OpenAPI.yaml and permissions.yaml into its MCP tool catalog
    Given a Product Team has a released generator version
    And the product's OpenAPI.yaml and permissions.yaml are complete
    When the team runs the generator in its own pipeline
    Then the team has its product's MCP tool catalog, each tool described from the API documentation
    And each tool carries the permission permissions.yaml lists for its operation

  Scenario: No tool is given an assumed permission
    Given an operation in a product's OpenAPI.yaml has no entry in permissions.yaml
    When a released generator is run on the product's files
    Then no tool for that operation carries a permission the generator assumed

  Scenario: An operation lacking documentation or a permissions entry is left out and reported without stopping delivery
    Given an operation in a product's OpenAPI.yaml lacks documentation or has no entry in permissions.yaml
    When a released generator is run on the product's files in the team's pipeline
    Then the catalog holds no tool for that operation
    And the generator reports the operation left out, by name, and why
    And the catalog is marked incomplete
    And the team's delivery is not stopped by the generator

  Scenario: The team, not the Technical Team, runs the generator and owns the catalog
    Given a generator version has been released to Product Teams
    When a team generates its MCP tool catalog
    Then the team runs the generator itself and the catalog belongs to the team
    And the Technical Team runs it for no product and decides nothing about which tools the product's agent is given
    And no team is required by the release to use it

  Scenario: A generated catalog is not access control
    Given a team has generated its MCP tool catalog
    When the product's AI agent calls a tool from it
    Then the product still checks the caller's authorization when the call is made
