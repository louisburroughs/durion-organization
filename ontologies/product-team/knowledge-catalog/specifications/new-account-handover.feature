# id: pt:catalog/specification/new-account-handover
# status: accepted
# version: 1.0.0
# steward: pt:role/account-executive
# capability: pt:capability/new-account-handover
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/domain-models/context-map.md (section 1: "new accounts"),
#          ontologies/product-team/domain-models/journey-map.md (Winning a customer, stages 6 to 8),
#          ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 3),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-134:
#          a customer is won when its signed contract is recorded in the register)
# rules: pt:catalog/policy/team-keeps-its-customer-contract-register
# Not covered, because undecided: the fixed trigger that starts the handover once the customer is won; a handover to
# Customer onboarding & education; a self-service customer; a handover found wrong on review.
# See Open questions in capabilities/new-account-handover.md.
Feature: New account handover

  Scenario: A won customer and its agreed terms are passed to customer success
    Given a customer has been won
    And its signed contract has a confirmed entry in the customer contract register
    When the new account is handed over
    Then the new account and its agreed terms are passed to Customer success & accounts

  Scenario: The handover changes no term
    Given a new account is being handed over
    When its agreed terms are assembled
    Then they are the terms the customer contract register holds
    And nothing is agreed or changed with the customer by the handover

  @proposed
  Scenario: Customer success reviews the handover afterwards
    Given a new account has been handed over with no person present
    When the Customer success partner reviews the handover
    Then the review comes after the handover
    And the handover did not wait for it

  Scenario: A failed activation does not stop the handover
    Given a customer has been won and its signed contract is confirmed in the register
    And its subscription is taken and not active because activation failed
    When the new account is handed over
    Then the customer is handed over as won
    And Customer success & accounts is told the subscription is not active
