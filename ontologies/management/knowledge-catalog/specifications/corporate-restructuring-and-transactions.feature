# id: mgmt:catalog/specification/corporate-restructuring-and-transactions
# status: accepted
# version: 1.0.0
# steward: mgmt:role/chief-executive-officer
# capability: mgmt:capability/corporate-restructuring-and-transactions
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Strategy; Governance; Decisions from review,
#          "Who owns restructuring, mergers, acquisitions and exit?", "Who owns people strategy, workforce planning,
#          collective redundancy and outplacement?", "Who owns employment termination?"),
#          ontologies/management/domain-models/context-map.md (section 2, Strategy & Governance to Human Resources),
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1, 9)
# rules: mgmt:catalog/policy/product-level-and-company-level-moves, mgmt:catalog/invariant/only-management-ends-employment
# Not covered, because undecided: which transactions also need a shareholder vote under Delaware law or the
# corporate documents; who signs for the corporation; the people of an acquired company; what "exit" covers.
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

  Scenario: A company-level transaction goes to the board
    Given the Management Team has agreed to propose a company-level transaction
    When the transaction is to be decided
    Then it is put to the board through board reporting
    And it is not signed until the board has resolved on it and any required vote has been certified

  Scenario: Counterparty diligence is led from Strategy
    Given a company-level transaction is in negotiation
    When diligence on the counterparty is needed
    Then it is led from Strategy using Due diligence support

  Scenario: Nothing is announced before signature
    Given a company-level transaction is in negotiation
    When notices to employees, investors or others are needed
    Then they are prepared during the negotiation
    And they are sent only after the transaction is signed

  Scenario: A failed vote ends the transaction as abandoned
    Given a company-level transaction needs a vote
    When the vote fails, or the signature does not take place
    Then the transaction is recorded as abandoned with the reasons in the corporate records
    And the notices and other items prepared for it are withdrawn
