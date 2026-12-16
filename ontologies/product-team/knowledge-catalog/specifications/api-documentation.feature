# id: pt:catalog/specification/api-documentation
# status: accepted
# version: 1.0.0
# steward: pt:role/contract-and-tool-curator
# capability: pt:capability/api-documentation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason);
#          guidelines/product-ontology/05-contracts-and-tools.md (Document at the point of implementation; Generate the
#          human and machine interfaces; both Established); guidelines rule 8 (Established);
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 8 and 10)
# rules: tech:catalog/policy/engineering-principles-architecture (EP-ARC-03); guidelines rules 7 and 8 (Established)
# Decided 7 December 2026: documentation goes on to guide 5 when no Technical standard is maintained; "stale" means out
# of step with the capability contract or the OpenAPI document (Product Ontology 8); missing or stale documentation is a
# finding for the team's release decision, blocking only under an approved standard or a check the team adopted
# (Product Ontology 10).
# Decided 10 December 2026 (third open register, pt3-043.4): documentation is generated from the implementation
# metadata and checked against the contracts; a difference is a finding, not a stop (covered by the stale-documentation
# scenario).
# Not covered, because undecided: the limits on AI-written text. See Open questions in capabilities/api-documentation.md.
Feature: API documentation

  Scenario: Every API operation is documented completely
    Given the product exposes an API operation
    When its documentation is generated
    Then it states the operation's purpose and when to use it
    And it states its inputs and outputs, their schemas, its return codes and its error conditions

  Scenario: The documentation is kept in step with the contracts
    Given an approved contract has changed
    When the API documentation is generated again
    Then the documentation of the operations that realize it matches the approved contract
    And it adds no obligation the contract does not hold

  Scenario: An operation's description stays within eight sentences
    Given an operation's description tells people and models its business intent, how to choose it and its limits
    When the documentation is generated
    Then the description is at most eight sentences long

  @proposed
  Scenario: AI-written explanatory text is reviewed after it is published
    Given explanatory text for an operation has been written by AI within set limits
    When the documentation is published
    Then the Contract and tool curator reviews the text afterwards

  Scenario: Documentation goes on to guide 5 when no Technical standard is maintained
    Given the Technical Team maintains no documentation standard the team has adopted
    When the API documentation is generated
    Then it is written to guide 5
    And it is not held back for want of a standard

  Scenario: Stale documentation is a finding for the team's release decision
    Given an operation's documentation is out of step with its capability contract or with the OpenAPI document
    When the documentation is checked in the pipeline
    Then it is reported as stale to the team's release decision
    And the release is stopped by it only if an approved standard, or a check the team adopted into its own pipeline, makes it blocking
