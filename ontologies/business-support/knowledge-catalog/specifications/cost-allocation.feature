# id: bss:catalog/specification/cost-allocation
# status: accepted
# version: 1.0.0
# steward: bss:role/product-economics-analyst
# capability: bss:capability/cost-allocation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/domain-models/domain-map.md (Financial Advisory; Decisions from review, "Who handles finance transactions?"),
#          ontologies/business-support/knowledge-graph/graph.yaml (description and reason for the mode of bss:capability/cost-allocation),
#          ontologies/management/domain-models/journey-map.md ("Adjusting published pay for inflation", stages 2 and 3),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 1),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 2),
#          ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 10),
#          ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-29); CONFIRMATIONS-5.md (L-53)
# rules: bss:catalog/policy/financial-advice-is-advisory
# Roles named here are accepted roles (approval round 4a). Scenarios cover only what recorded sources settle.
# Planned costs, the yearly inflation adjustment included, are not allocated here (Financial Advisory 1).
Feature: Cost allocation
  Applies one consistent method for assigning shared and direct costs to products
  so that product results compare like with like. It applies the method and decides nothing.

  Scenario: Costs are assigned to every product by the same method
    Given a cost allocation method has been agreed
    And the costs to be assigned have been received as the Management Team's books record them for a closed period
    When the cost allocation method is applied to the costs
    Then costs are assigned to each product by the same cost allocation method
    And the allocated costs of one product can be compared like with like with another product's

  Scenario: Applying the method changes nothing in the books
    Given the costs to be assigned have been received as the Management Team's books record them for a closed period
    When the cost allocation method is applied to the costs
    Then the books stay as the Management Team keeps them
    And no finance transaction is recorded by the Business Support Team

  Scenario: The method is applied as it stands
    Given a cost allocation method has been agreed
    And the costs to be assigned have been received as the Management Team's books record them for a closed period
    When the cost allocation method is applied to the costs
    Then the allocated costs follow the cost allocation method as it was agreed
    And the cost allocation method itself is not changed by applying it

  Scenario: An allocation informs and decides nothing
    Given the cost allocation method has been applied to the costs
    When the allocated costs are used in a product-level P&L view
    Then no pay rate is set by applying the method
    And the allocated costs are never an approval or a refusal of a pay rate or of a team's budget

  Scenario: A planned cost is not allocated
    Given a cost is planned and is not in the Management Team's books, such as a planned pay adjustment
    When an allocation of that cost is asked for
    Then the cost is not allocated to any product
    And the question goes to Pricing, budgeting & expense advisory

  Scenario: Costs of a period that is not closed are not allocated
    Given the period has not been closed in the Management Team's books
    When an allocation of its costs is asked for
    Then no allocation is made for that period

  Scenario: Until a method is agreed, costs are assigned by a provisional method
    Given no cost allocation method has been agreed
    And the costs to be assigned have been received as the Management Team's books record them for a closed period
    When the costs are assigned to products
    Then they are assigned to every product by the same interim method
    And the interim method is stated in the allocation
    And the allocation is labelled provisional
