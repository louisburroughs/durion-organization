# id: pt:catalog/specification/mcp-catalog-generation
# status: accepted
# version: 1.0.0
# steward: pt:role/contract-and-tool-curator
# capability: pt:capability/mcp-catalog-generation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason);
#          ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stage 20);
#          guidelines/product-ontology/05-contracts-and-tools.md; guidelines/product-ontology/README.md (rules 8 and 9);
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 7, 8, 10 and 19)
# rules: tech:catalog/policy/engineering-principles-security (EP-SEC-06, EP-SEC-13); tech:catalog/policy/engineering-principles-delivery (EP-OPS-06); tech:catalog/policy/engineering-principles-ai (EP-AI-08); guidelines rules 8 and 9 (Established)
# Decided 7 December 2026: the catalog holds every documented operation and is generated in the pipeline from
# OpenAPI.yaml and permissions.yaml after implementation; exposure selects a subset for the product's agent; the lexicon
# is produced here (Product Ontology 7). An operation with a missing input is left out and named, and the catalog is
# marked incomplete; "stale" means out of step with the capability contract or the OpenAPI document (Product Ontology 8).
# Tooling reports go to the team's release decision; only an approved standard, or a check the team adopts into its own
# pipeline, blocks (Product Ontology 10). A faulty generator version is warned of, and moving is advised, not required
# (Product Ontology 19). See Open questions in capabilities/mcp-catalog-generation.md.
Feature: MCP catalog generation

  Scenario: The MCP tool catalog is generated from the API documentation and the permissions
    Given the product's operations are implemented
    And OpenAPI.yaml documents them
    And permissions.yaml lists the permissions each operation requires
    When the MCP tool catalog is generated in the delivery pipeline with the Technical Team's generators
    Then every documented operation has a tool carrying its documentation and the permission it requires
    And the catalog and its lexicon are available to Product engineering

  Scenario: The catalog holds every documented operation, whatever is exposed to the agent
    Given Agent tool exposure has selected some operations for the product's AI agent
    When the MCP tool catalog is generated
    Then the catalog holds every documented operation, not only the exposed ones
    And the exposure is the subset of the catalog offered to the product's AI agent

  Scenario: The catalog is regenerated when an operation changes
    Given an operation's behaviour, contract, schema or permissions has changed
    When the change passes through the team's delivery pipeline
    Then the MCP tool catalog is regenerated automatically

  Scenario: An operation with a missing input is left out and named
    Given an operation lacks complete documentation or a permissions.yaml entry
    When the MCP tool catalog is generated
    Then that operation is left out of the catalog
    And the generation result names it
    And the catalog is marked incomplete
    And the other operations are generated as usual

  Scenario: A stale input is reported to the team, not rejected by the tooling
    Given an operation's documentation is out of step with its capability contract or with the OpenAPI document
    When the MCP tool catalog is generated
    Then the operation is reported as stale in the generation result
    And the report goes to the team's release decision
    And the generation is not stopped unless an approved standard, or a check the team adopted into its own pipeline, makes it blocking

  Scenario: A faulty generator version is the team's to weigh
    Given the team generates its catalog with a generator version later found faulty
    When the Technical Team warns the adopting teams with the risk and a workaround
    Then the team decides when to move to the corrected version
    And moving is advised, not required

  Scenario: The tool catalog does not replace authorization
    Given the MCP tool catalog has been generated
    When an AI agent calls one of its tools
    Then authorization is still enforced when the tool runs
