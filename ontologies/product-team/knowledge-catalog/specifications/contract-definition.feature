# id: pt:catalog/specification/contract-definition
# status: accepted
# version: 1.0.0
# steward: pt:role/contract-and-tool-curator
# capability: pt:capability/contract-definition
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason);
#          ontologies/product-team/domain-models/context-map.md ("rules to enforce"; "contracts, MCP catalog");
#          guidelines/product-ontology/05-contracts-and-tools.md (Backend contracts, Established)
# rules: pt:catalog/policy/catalog-updated-before-behavior-changes; tech:catalog/policy/engineering-principles-delivery (EP-OPS-01, EP-OPS-02, EP-OPS-03)
# Decided (Product Development 3): the Technical Team's template is an optional input and binds only once approved
# as a standard; no scenario is added for it here (confirmations of 10 December 2026, point 16).
# Not covered, because undecided: what follows an incompatible
# contract change; whether a contract binding another domain needs more than the curator's approval.
# See Open questions in capabilities/contract-definition.md.
Feature: Contract definition

  Scenario: A contract makes approved catalog rules enforceable and adds none of its own
    Given the catalog holds approved rules for a capability
    When its contract is written
    Then each obligation in the contract points to an approved rule or scenario
    And the contract adds no rule of its own

  Scenario: A contract stands only once the Contract and tool curator has approved it
    Given a contract has been drafted
    When the Contract and tool curator has not approved it
    Then the contract does not stand
    And no code is built to it in Product engineering

  Scenario: A rule not yet approved in the catalog is not made enforceable
    Given a rule is still a proposal or a draft
    When a contract is written for its capability
    Then the rule is not made an obligation of the contract

  Scenario: A contract follows the catalog when meaning changes
    Given an approved change of meaning has been recorded in the catalog
    And it reaches an existing contract
    When the contract is maintained
    Then the contract is updated after the catalog, never before it

  @proposed
  Scenario: A cross-domain contract is written only for a link the context maps carry
    Given something is to pass from one domain to another
    And no context-map link carries it
    When a cross-domain contract is considered
    Then none is written
    And the missing link is raised as an open question
