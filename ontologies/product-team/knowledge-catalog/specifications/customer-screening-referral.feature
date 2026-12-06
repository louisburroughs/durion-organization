# id: pt:catalog/specification/customer-screening-referral
# status: draft
# steward: TBD
# capability: pt:capability/customer-screening-referral
# sources: ontologies/product-team/domain-models/domain-map.md (Decisions from review, trade compliance),
#          ontologies/management/domain-models/journey-map.md (referral of the party; action on the result),
#          ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason)
# Not covered, because undecided: whether terms, signature or activation wait for a result; what the team
# does on an adverse result; self-service sign-ups; a result that changes for an existing customer.
# See Open questions in capabilities/customer-screening-referral.md.
Feature: Customer screening referral

  Scenario: A prospective customer is referred to Compliance for trade screening
    Given a prospective customer is known to Sales & customer contracts
    And terms have not been agreed with it
    When the prospect is referred
    Then the prospect's details are passed to Compliance for trade screening

  Scenario: The referral screens nobody
    Given a prospective customer has been referred
    When a screening result is asked of the Product Team
    Then the Product Team gives none of its own
    And the screening and its result remain Compliance's

  Scenario: The result is recorded against the prospect
    Given Compliance has returned the result of the screening
    When the result is received
    Then it is recorded against the prospect
    And the Account executive is told the result

  Scenario: An adverse result is acted on by a person
    Given Compliance has returned an adverse result
    When the result is recorded
    Then nothing is done about the prospect by rule alone
    And the Account executive acts on it
