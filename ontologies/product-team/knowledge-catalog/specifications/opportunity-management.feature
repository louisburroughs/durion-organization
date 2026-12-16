# id: pt:catalog/specification/opportunity-management
# status: accepted
# version: 1.0.0
# steward: pt:role/account-executive
# capability: pt:capability/opportunity-management
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/domain-models/context-map.md (Marketing to Sales & customer contracts, leads;
#          Business Support Team, contract drafts for deals), ontologies/product-team/knowledge-graph/graph.yaml,
#          ontologies/business-support/domain-models/journey-map.md (Contract from request to signature, stage 1),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 2, 3 and 15),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-134)
# rules: bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team
# Not covered, because undecided: what makes a lead qualified; what an AI agent may decide alone for a
# self-service opportunity; a prospect who withdraws.
# See Open questions in capabilities/opportunity-management.md.
Feature: Opportunity management

  Scenario: A lead from Marketing is qualified as a sales opportunity
    Given a lead has been handed from Marketing to Sales & customer contracts
    When the Account executive decides that the lead is worth pursuing
    Then the lead is recorded as a qualified sales opportunity
    And the decision is the Account executive's

  Scenario: Every opportunity ends with a recorded outcome
    Given a qualified sales opportunity
    When the Account executive closes the opportunity
    Then its outcome is recorded as won or as lost

  Scenario: An opportunity that reaches the contract stage becomes a contract request
    Given a qualified sales opportunity that has reached the contract stage
    When the Account executive asks for a contract for the deal
    Then the contract request and the deal facts are handed to Contract support
    And the deal and its commercial terms remain the team's

  Scenario: An opportunity binds nobody
    Given a qualified sales opportunity
    When the opportunity is worked
    Then no commercial terms are agreed by opportunity management
    And no contract is signed by opportunity management

  Scenario: A blocked screening result closes the opportunity
    Given a qualified sales opportunity
    And a blocked trade-screening result for the prospect has come back from Compliance
    When the result is recorded
    Then the opportunity is closed
    And it is not worked further

  Scenario: An expansion opportunity ends on signature and change
    Given a qualified expansion opportunity for an existing customer
    When the contract is signed and the subscription has changed
    Then the opportunity is closed as won
    And if the expansion fails instead, the opportunity is closed as lost

  Scenario: An expansion that commits capacity needs the team's consensus
    Given an expansion opportunity would commit capacity
    And the team has not reached consensus to pursue it
    When it is to be worked further
    Then it is not worked further until the team has reached consensus

  Scenario: A new-customer opportunity is won at signature
    Given a qualified opportunity for a new customer
    And the customer contract has been signed within the delegated limit or by the Management Team
    When the signed contract is recorded in the customer contract register
    Then the opportunity can be closed as won
    And whether the subscription is active does not change that it is won

  Scenario: Agreed terms alone do not make a new-customer opportunity won
    Given a qualified opportunity for a new customer whose terms are agreed
    And the register holds no entry for a signed customer contract
    When the Account executive asks to close the opportunity as won
    Then it is not closed as won
    And the Account executive is told the contract is not in the register
