# id: mgmt:catalog/specification/product-sale-and-spin-off
# status: draft
# steward: TBD
# capability: mgmt:capability/product-sale-and-spin-off
# sources: ontologies/management/domain-models/domain-map.md (Product portfolio management; Governance; Decisions from
#          review, "Who owns restructuring, mergers, acquisitions and exit?", "Who owns employment termination?"),
#          ontologies/management/domain-models/context-map.md (section 2, Strategy & Governance to Human Resources)
# rules: mgmt:catalog/policy/product-level-and-company-level-moves, mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team, mgmt:catalog/invariant/only-management-ends-employment
# Not covered, because undecided: how the decision is reached and whether the board or shareholders take part;
# who signs for the corporation; a buyer who withdraws; whether team members transfer to the buyer;
# how the proceeds reach Capital planning. See Open questions in capabilities/product-sale-and-spin-off.md.
Feature: Product sale and spin-off

  Scenario: The sale of one product is handled in Product portfolio management
    Given a buyer approaches for one product of the portfolio
    When the move is taken up
    Then it is handled in Product portfolio management as a product-level move
    And it is not handled as a company-level transaction

  Scenario: A company-level move is not handled as a product sale
    Given a proposed move concerns the company as a whole
    When it is put forward as the sale of a product
    Then it is not decided as a product sale
    And it goes to Strategy as a company-level move

  Scenario: The product's intellectual property passes only on an approved assignment
    Given the sale of a product has been decided
    And the assignment of the product's intellectual property has not been approved
    When the product is to pass to the buyer
    Then the intellectual property does not pass

  Scenario: The sale ends nobody's employment
    Given the sale of a product has been decided
    When members of the product's team will leave Durion as a result
    Then the sale itself ends nobody's employment
    And each ending of employment is a termination decision in Employment & separation

  Scenario: The signal of the sale names no person
    Given the sale or spin-off of a product has been decided
    When the change is signalled to Employment & separation
    Then the signal says which product and which decision
    And the signal names no person
