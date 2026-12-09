# id: pt:catalog/specification/opportunity-management
# status: draft
# steward: TBD
# capability: pt:capability/opportunity-management
# sources: ontologies/product-team/domain-models/context-map.md (Marketing to Sales & customer contracts, leads;
#          Business Support Team, contract drafts for deals), ontologies/product-team/knowledge-graph/graph.yaml,
#          ontologies/business-support/domain-models/journey-map.md (Contract from request to signature, stage 1),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 2 and 15)
# rules: bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team
# Not covered, because undecided: what makes a lead qualified; what an AI agent may decide alone for a
# self-service opportunity; what makes an opportunity won; a prospect who withdraws.
# See Open questions in capabilities/opportunity-management.md.
Feature: Opportunity management

  Scenario: A lead from Marketing is qualified as a sales opportunity
    Given Marketing has handed a lead to Sales & customer contracts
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
    And Compliance has returned a blocked trade-screening result for the prospect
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
