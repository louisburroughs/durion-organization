# id: mgmt:catalog/specification/corporate-restructuring-and-transactions
# status: draft
# steward: TBD
# capability: mgmt:capability/corporate-restructuring-and-transactions
# sources: ontologies/management/domain-models/domain-map.md (Strategy; Governance; Decisions from review,
#          "Who owns restructuring, mergers, acquisitions and exit?", "Who owns people strategy, workforce planning,
#          collective redundancy and outplacement?", "Who owns employment termination?"),
#          ontologies/management/domain-models/context-map.md (section 2, Strategy & Governance to Human Resources)
# rules: mgmt:catalog/policy/product-level-and-company-level-moves, mgmt:catalog/invariant/only-management-ends-employment
# Not covered, because undecided: which transactions need the board's approval or a shareholder vote;
# who signs for the corporation; diligence as acquirer; the people of an acquired company; what "exit" covers.
# See Open questions in capabilities/corporate-restructuring-and-transactions.md.
Feature: Corporate restructuring and transactions

  Scenario: A company-level move is handled in Strategy
    Given an opportunity for a merger arises that concerns the company as a whole
    When the move is taken up
    Then it is planned and led in Strategy as a company-level move

  Scenario: A move of one product only is not handled as a company-level transaction
    Given a proposed move concerns the sale of one product only
    When it is put forward as a company-level transaction
    Then it is not planned as a company-level transaction
    And it goes to Product portfolio management as a product-level move

  Scenario: A restructuring ends nobody's employment by itself
    Given a company-level restructuring has been decided
    When many people will leave as a result
    Then the restructuring itself ends nobody's employment
    And the collective measures are planned in Employment & separation
    And each ending of employment is a termination decision in Employment & separation

  Scenario: The signal of the restructuring names no person
    Given a company-level restructuring has been decided
    When the change is signalled to Employment & separation
    Then the signal says which restructuring or transaction
    And the signal names no person

  Scenario: An abandoned transaction is recorded with its reasons
    Given a company-level transaction has been planned
    When the transaction is abandoned
    Then it is recorded as abandoned with the reasons
