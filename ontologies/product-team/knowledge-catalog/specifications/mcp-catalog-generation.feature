# id: pt:catalog/specification/mcp-catalog-generation
# status: draft
# steward: TBD
# capability: pt:capability/mcp-catalog-generation
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason);
#          ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stage 20);
#          guidelines/product-ontology/05-contracts-and-tools.md; guidelines/product-ontology/README.md (rules 8 and 9);
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 7, 8, 10 and 19)
# rules: none in the catalog; guidelines rules 8 and 9 (Established)
# Decided 7 December 2026: the catalog holds every documented operation and is generated in the pipeline from
# OpenAPI.yaml and permissions.yaml after implementation; exposure selects a subset for the product's agent; the lexicon
# is produced here (Product Ontology 7). An operation with a missing input is left out and named, and the catalog is
# marked incomplete; "stale" means out of step with the capability contract or the OpenAPI document (Product Ontology 8).
# Tooling reports go to the team's release decision; only an approved standard, or a check the team adopts into its own
# pipeline, blocks (Product Ontology 10). A faulty generator version is warned of, and moving is advised, not required
# (Product Ontology 19). See Open questions in capabilities/mcp-catalog-generation.md.
Feature: MCP catalog generation

  Scenario: The MCP tool catalog is generated from the API documentation and the permissions
    Given the product's API documentation is current
    And permissions.yaml lists the permissions each operation requires
    When the MCP tool catalog is generated with the Technical Team's generators
    Then each documented operation's tool carries its documentation and the permission it requires
    And the catalog is available to Product engineering

  Scenario: The catalog is regenerated when an operation changes
    Given an operation's behaviour, contract, schema or permissions has changed
    When the change passes through the team's delivery pipeline
    Then the MCP tool catalog is regenerated automatically

  Scenario: A catalog generated from incomplete inputs is not given as complete
    Given an operation lacks complete documentation or a permissions.yaml entry
    When the MCP tool catalog is generated
    Then the catalog is not given as complete
    And the Contract and tool curator is told which operation is lacking

  Scenario: The tool catalog does not replace authorization
    Given the MCP tool catalog has been generated
    When an AI agent calls one of its tools
    Then authorization is still enforced when the tool runs
