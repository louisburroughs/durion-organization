# id: bss:catalog/specification/product-p-l-reporting
# status: draft
# steward: TBD
# capability: bss:capability/product-p-l-reporting
# sources: ontologies/business-support/domain-models/domain-map.md (Financial Advisory; Decisions from review, "Who handles finance transactions?"),
#          ontologies/business-support/domain-models/context-map.md (rows "team books & actuals" and "product results"),
#          ontologies/management/domain-models/context-map.md (row "Team books and actuals, so Business Support can explain each team's numbers")
# rules: bss:catalog/policy/financial-advice-is-advisory
# Roles named here are candidates from the knowledge graph. Scenarios cover only what recorded sources settle;
# when the view is built, the cost allocation method and the report definitions are open questions in the capability entry.
Feature: Product P&L reporting
  Builds each team's product-level profit-and-loss view from the books and actuals the Management Team keeps.
  The view informs; it decides nothing.

  Background:
    Given a Product Team with a product
    And the team books and actuals for that team have been received from Accounting & financial reporting

  Scenario: A team's product-level P&L view is built from the books the Management Team keeps
    When the product-level P&L view is built for the team
    Then the view shows the product's results as the team books and actuals record them
    And the view is available as product results to Pricing, budgeting & expense advisory

  Scenario: Costs are assigned to products in one consistent way
    When the product-level P&L view is built for the team
    Then shared and direct costs are assigned to the product by the same cost allocation method that is applied to every product
    And the product's results can be compared like with like with another product's

  Scenario: Building the view changes nothing in the books
    When the product-level P&L view is built for the team
    Then the team books and actuals stay as the Management Team keeps them
    And no finance transaction is recorded by the Business Support Team

  Scenario: The view informs and decides nothing
    Given the product-level P&L view has been built for the team
    When the view is used to ground advice to the team
    Then the decision on the team's budget, prices and spending stays with the team
    And the view is never an approval or a refusal of anything the team plans
