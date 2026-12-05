# id: bss:catalog/specification/cost-allocation
# status: draft
# steward: TBD
# capability: bss:capability/cost-allocation
# sources: ontologies/business-support/domain-models/domain-map.md (Financial Advisory; Decisions from review, "Who handles finance transactions?"),
#          ontologies/business-support/knowledge-graph/graph.yaml (description and reason for the mode of bss:capability/cost-allocation),
#          ontologies/management/domain-models/journey-map.md ("Adjusting published pay for inflation", stages 2 and 3)
# rules: bss:catalog/policy/financial-advice-is-advisory
# Roles named here are candidates from the knowledge graph. Scenarios cover only what recorded sources settle.
# No scenario is written for the costing of the yearly inflation adjustment itself: how the adjustment reaches
# each team's budget and P&L, and whether the method applies to a planned cost, are open questions in the capability entry.
Feature: Cost allocation
  Applies one consistent method for assigning shared and direct costs to products
  so that product results compare like with like. It applies the method and decides nothing.

  Background:
    Given a cost allocation method has been agreed
    And the costs to be assigned have been received as the Management Team's books record them

  Scenario: Costs are assigned to every product by the same method
    When the cost allocation method is applied to the costs
    Then shared and direct costs are assigned to each product by the same cost allocation method
    And the allocated costs of one product can be compared like with like with another product's

  Scenario: Applying the method changes nothing in the books
    When the cost allocation method is applied to the costs
    Then the books stay as the Management Team keeps them
    And no finance transaction is recorded by the Business Support Team

  Scenario: The method is applied as it stands
    When the cost allocation method is applied to the costs
    Then the allocated costs follow the cost allocation method as it was agreed
    And the cost allocation method itself is not changed by applying it

  Scenario: An allocation informs and decides nothing
    Given the cost allocation method has been applied to the costs
    When the allocated costs are used in the costing of the yearly inflation adjustment
    Then the agreement of the adjusted published pay rates stays with the Management Team
    And the allocated costs are never an approval or a refusal of a pay rate or of a team's budget
