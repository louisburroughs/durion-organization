# id: tech:catalog/specification/mcp-catalog-refresh
# status: accepted
# version: 1.0.0
# steward: tech:role/pipeline-tooling-engineer
# capability: tech:capability/mcp-catalog-refresh
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (CI/CD practices & pipeline tooling; purpose; scope
#          decisions), ontologies/technical/domain-models/context-map.md ("tool-catalog refresh"; "pipeline tooling,
#          CI checks"; domain coupling), ontologies/product-team/domain-models/journey-map.md (Responding to a change
#          in a shared model, generator or validation tool, stages 4 and 5),
#          tech:catalog/contract/mcp-tool-generation-to-ci-cd-practices-pipeline-tooling-tool-catalog-refresh
#          (Permitted interactions), tech:catalog/contract/tool-catalog-refresh-in-pipelines (guarantee 1),
#          guidelines rule 8 and guide 5 (Established), graph mode and mode reason (candidate),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 8 and 19)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production
# Not covered, because undecided: the line with Tool-catalog refresh in pipelines; what happens to the offer of a
# step that runs a withdrawn generator version; whether it refreshes against the delivered or the deployed API
# version.
# The step is released on the row "pipeline tooling, CI checks" (Delivery Practices & Tooling 4, open register
# tech-033); whether it also travels on "MCP generators" is open.
# See Open questions in capabilities/mcp-catalog-refresh.md.
Feature: MCP catalog refresh

  Scenario: A catalog refresh step is offered to the Product Teams as pipeline tooling
    Given a catalog refresh step has been made available on the tool-catalog refresh link
    When the Pipeline tooling engineer offers it as pipeline tooling
    Then every Product Team's DevOps can take it into the pipeline the team runs
    And the offer says which released generator version the step runs
    And no Product Team is required to take it

  Scenario: The offer leaves the step as it was made available
    Given a catalog refresh step has been made available on the tool-catalog refresh link
    When it is offered to the Product Teams
    Then it runs the same released generator version and produces what it produced when it was made available
    And nothing is offered as a catalog refresh step that was not made available on that link

  @proposed
  Scenario: A team's own pipeline refreshes its MCP tool catalog after a shared asset change
    Given a Product Team has taken a catalog refresh step into its own pipeline
    And the team has adapted its model and contracts after a notice of a change in a shared asset
    When the team delivers its product
    Then the step refreshes the team's MCP tool catalog from the team's current OpenAPI.yaml and permissions.yaml
    And the same inputs and generator version give the same catalog on every run
    And the refreshed catalog is the team's to revalidate

  Scenario: The refresh assumes nothing and decides nothing for the team
    Given a team's pipeline runs a catalog refresh step
    When the step refreshes the team's MCP tool catalog
    Then no tool is given a permission that permissions.yaml does not list for its operation
    And none of the team's contracts, API documentation or permission entries is changed
    And the catalog is not offered as access control

  Scenario: The Technical Team runs the step for no team
    Given a Product Team asks the Technical Team to run the refresh in the team's pipeline or in production
    When the request reaches CI/CD practices & pipeline tooling
    Then the request is declined
    And the team runs the step in its own pipeline

  Scenario: An operation with a missing input is left out and named
    Given a team's pipeline runs a catalog refresh step
    And an operation has no permissions entry or no maintained documentation standard
    When the step refreshes the team's MCP tool catalog
    Then the operation is left out of the catalog and named
    And the catalog is marked incomplete

  Scenario: Teams that adopted a step running a faulty generator version are advised, not required, to move
    Given a Product Team runs a catalog refresh step whose generator version has been found faulty
    When the fault is known
    Then the team is warned at once with the risk and a workaround
    And the team is advised, not required, to move to a corrected version
    And nothing is removed from the team's pipeline
