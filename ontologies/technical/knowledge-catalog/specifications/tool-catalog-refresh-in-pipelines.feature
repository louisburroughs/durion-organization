# id: tech:catalog/specification/tool-catalog-refresh-in-pipelines
# status: draft
# steward: TBD
# capability: tech:capability/tool-catalog-refresh-in-pipelines
# sources: ontologies/technical/domain-models/domain-map.md (MCP tool generation; Delivery Practices & Tooling;
#          purpose; scope decisions), ontologies/technical/domain-models/context-map.md ("tool-catalog refresh";
#          domain coupling), ontologies/technical/domain-models/journey-map.md (Putting the MCP catalog refresh
#          into a product's pipeline; Setting up the MCP catalog refresh in a team's pipeline),
#          ontologies/product-team/domain-models/journey-map.md (Changing product behavior through the catalog
#          first, stage 6), guidelines rule 8 and guide 5 (Established), tech:catalog/contract/mcp-tool-catalog-generation
#          (guarantee 3), graph mode and mode reason (candidate)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production
# Not covered, because undecided: the line with MCP catalog refresh; which row carries the step on to a Product
# Team; what the step does with missing or stale documentation or permission entries; whether it refreshes
# against the delivered or the deployed API version; whether a step needs a test result before it is made
# available, and how a faulty step is withdrawn.
# See Open questions in capabilities/tool-catalog-refresh-in-pipelines.md.
Feature: Tool-catalog refresh in pipelines

  Scenario: Only a released generator version is packaged as a catalog refresh step
    Given the MCP generator maintainer has approved the release of a generator version
    When the version is packaged as a catalog refresh step in a tools-development sandbox
    Then the catalog refresh step runs that released generator version
    And no generator version awaiting release is packaged

  Scenario: A catalog refresh step is made available to pipeline tooling
    Given a catalog refresh step has been packaged
    When it is made available
    Then CI/CD practices & pipeline tooling can offer it as a pipeline step
    And no Product Team is required to use it

  Scenario: A Product Team's own pipeline regenerates its MCP tool catalog on every delivery
    Given a Product Team has taken the catalog refresh step into its own pipeline
    And the team has updated its API documentation and permissions.yaml for a change in behavior
    When the team delivers the change
    Then the step regenerates the team's MCP tool catalog from its current OpenAPI.yaml and permissions.yaml
    And the catalog is the team's
    And the Technical Team runs no pipeline and nothing in production

  Scenario: The refresh assumes nothing and decides nothing for the team
    Given a Product Team's pipeline runs the catalog refresh step
    When the MCP tool catalog is regenerated
    Then no tool carries a permission that permissions.yaml does not list for its operation
    And no contract, API documentation or permissions.yaml entry of the team is changed by the step
    And which tools the product's AI agent is given remains the team's decision
    And the catalog is not offered as access control
