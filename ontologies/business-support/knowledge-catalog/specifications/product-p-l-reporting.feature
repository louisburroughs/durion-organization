# id: bss:catalog/specification/product-p-l-reporting
# status: accepted
# version: 1.0.0
# steward: bss:role/product-economics-analyst
# capability: bss:capability/product-p-l-reporting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/domain-models/domain-map.md (Financial Advisory; Decisions from review, "Who handles finance transactions?"),
#          ontologies/business-support/domain-models/context-map.md (rows "team books & actuals" and "product results"),
#          ontologies/management/domain-models/context-map.md (row "Team books and actuals, so Business Support can explain each team's numbers"),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 1),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 2),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 3),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 7),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-10),
#          ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-29, P-09)
# rules: bss:catalog/policy/financial-advice-is-advisory
# Roles named here are accepted roles (approval round 4a). Scenarios cover only what recorded sources settle;
# the cost allocation method is decided (direct costs only, P-29 A) but not yet in force, and the report definitions are open; see the capability entry's open questions.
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

  Scenario: The view is built once for each closed period
    Given a period has been closed in the Management Team's books
    When the product-level P&L view is built for the team
    Then the view covers that closed period
    And the view is the standing basis for cost driver analysis

  Scenario: No view is built from a period that is not closed
    Given the period has not been closed in the Management Team's books
    When a product-level P&L view is asked for that period
    Then no view is built for that period

  Scenario: A planned cost is not put into the view
    Given a cost is planned and is not in the team books and actuals
    When the product-level P&L view is built for the team
    Then the planned cost is not in the view
    And questions on the planned cost go to Pricing, budgeting & expense advisory

  Scenario: Until the method and definitions are agreed, the view is built on a provisional method
    Given the cost allocation method, the report definitions or the reporting standards are not yet agreed
    When the product-level P&L view is built for the team
    Then the view is built on an interim method stated in the view
    And the view is labelled provisional

  Scenario: Costs are assigned to products in one consistent way
    When the product-level P&L view is built for the team
    Then costs are assigned to the product by the same cost allocation method that is applied to every product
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

  # Third open register, R-10 (10 December 2026).
  Scenario Outline: Only the named readers outside Financial Advisory read the view
    Given the product-level P&L view has been built for the team
    When <reader> asks to read the view
    Then the view is <outcome>

    Examples:
      | reader                                                              | outcome     |
      | the team that owns the product                                      | handed over |
      | the Financial controller                                            | handed over |
      | the Portfolio steward, for a portfolio decision on that product     | handed over |
      | the Portfolio steward, for anything other than such a decision      | not handed over |
      | another team                                                        | not handed over |
