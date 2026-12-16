# id: pt:catalog/specification/customer-screening-referral
# status: accepted
# version: 1.0.0
# steward: pt:role/account-executive
# capability: pt:capability/customer-screening-referral
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/domain-models/domain-map.md (Decisions from review, trade compliance),
#          ontologies/management/domain-models/journey-map.md (referral of the party; action on the result),
#          ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 2)
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-023, pt-066)
# Not covered, because undecided: the wording of the message to a blocked prospect (the wording is approved once in Compliance; legal
# evidence needed); a result that changes for an existing customer. See Open questions in capabilities/customer-screening-referral.md.
Feature: Customer screening referral

  Scenario: A prospective customer is referred to Compliance for trade screening
    Given a prospective customer is known to Sales & customer contracts
    And no contract is signed and no subscription activated for it
    When the prospect is referred
    Then the prospect's details are passed to Compliance for trade screening

  Scenario: The referral screens nobody
    Given a prospective customer has been referred
    When a screening result is asked of the Product Team
    Then the Product Team gives none of its own
    And the screening and its result remain Compliance's

  Scenario: The result is recorded against the prospect
    Given the result of the screening has come back from Compliance
    When the result is received in Sales & customer contracts
    Then it is recorded against the prospect
    And the Account executive is told the result

  Scenario: Negotiation may go on while a match is pending
    Given a prospect has been referred
    And no result has come back from Compliance yet, or a match is pending
    When the Account executive negotiates terms with the prospect
    Then the negotiation may go on
    And the contract is not signed and no subscription is activated until the result is clear

  Scenario: A blocked result closes the opportunity
    Given a blocked result for a prospect has come back from Compliance
    When the result is recorded
    Then the result binds the team
    And the opportunity is closed
    And no contract is signed and no subscription is activated for the prospect

  Scenario: A blocked prospect is told one fixed message
    Given a blocked result for a prospect has come back from Compliance
    When the prospect is told from Sales & customer contracts
    Then the prospect is told one fixed message: Durion cannot go ahead with the sale
    And the message gives no reason, no screening detail and no result
    And any question from the prospect is referred to Compliance and not answered in Sales & customer contracts
    And the opportunity is closed

  Scenario: A self-service sign-up is not billed until its result is clear
    Given a customer has signed up by self-service
    And no clear result for it has come back from Compliance
    When the first fee would be billed
    Then the sign-up is not billed
    And no subscription is activated
