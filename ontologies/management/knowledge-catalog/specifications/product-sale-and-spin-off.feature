# id: mgmt:catalog/specification/product-sale-and-spin-off
# status: accepted
# version: 1.0.0
# steward: mgmt:role/portfolio-steward
# capability: mgmt:capability/product-sale-and-spin-off
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Product portfolio management; Governance; Decisions from
#          review, "Who owns restructuring, mergers, acquisitions and exit?", "Who owns employment termination?"),
#          ontologies/management/domain-models/context-map.md (section 2, Strategy & Governance to Human Resources),
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1, 9, 13)
# rules: mgmt:catalog/policy/product-level-and-company-level-moves, mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team, mgmt:catalog/invariant/only-management-ends-employment
# Not covered, because undecided: which votes the law or the corporate documents require; who signs for the
# corporation; a buyer who withdraws before the vote or signature; whether team members transfer to the buyer;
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

  Scenario: A product sale goes to the board before it is signed
    Given the Management Team has agreed to propose the sale or spin-off of a product
    When the sale is to be signed
    Then it is signed only once the board has resolved on it and any required vote has been certified

  Scenario: The IP assignments wait for the decision to sell and the draft IP clauses
    Given the sale of a product is in negotiation
    And the decision to sell has not been taken, or the draft IP clauses are not ready
    When the assignments of the product's intellectual property are to be prepared for approval
    Then no assignment is put forward for approval

  Scenario: Nothing about the sale is announced before signature
    Given the sale of a product is in negotiation
    When notices to customers, employees or others are needed
    Then they are prepared during the negotiation
    And they are sent only after the sale is signed

  Scenario: A failed vote ends the sale as abandoned
    Given the sale of a product needs a vote
    When the vote fails, or the signature does not take place
    Then the sale is recorded as abandoned with the reasons in the corporate records
    And the items prepared for it are withdrawn
