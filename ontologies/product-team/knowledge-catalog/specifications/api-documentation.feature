# id: pt:catalog/specification/api-documentation
# status: draft
# steward: TBD
# capability: pt:capability/api-documentation
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason);
#          guidelines/product-ontology/05-contracts-and-tools.md (Document at the point of implementation; Generate the
#          human and machine interfaces; both Established); guidelines rule 8 (Established)
# rules: none in a catalog; guidelines rules 7 and 8 (Established)
# Not covered, because undecided: whether missing or stale documentation is rejected in the pipeline (rule 14,
# Proposed); which source wins when the implementation metadata and the contract differ; the limits on
# AI-written text. See Open questions in capabilities/api-documentation.md.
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

  Scenario: AI-written explanatory text is reviewed after it is published
    Given explanatory text for an operation has been written by AI within set limits
    When the documentation is published
    Then the Contract and tool curator reviews the text afterwards
