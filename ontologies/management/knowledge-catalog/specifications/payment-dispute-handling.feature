# id: mgmt:catalog/specification/payment-dispute-handling
# status: accepted
# version: 1.0.0
# steward: mgmt:role/billing-operations-specialist
# capability: mgmt:capability/payment-dispute-handling
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Revenue collection & billing operations; Decisions from
#          review, "Where do card chargebacks end and disputes begin ...?", "When does a card chargeback become a
#          legal claim?"),
#          ontologies/management/domain-models/context-map.md (Revenue collection & billing operations to Disputes &
#          claims, "Chargebacks the billing provider hands back"),
#          ontologies/management/domain-models/journey-map.md (Handling a card chargeback; Handling a chargeback
#          handed back as a legal claim),
#          ontologies/product-team/domain-models/journey-map.md (Referring a customer contract dispute, stage 2),
#          ontologies/management/knowledge-graph/graph.yaml (candidate mode and relates_to links),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 16, Go-to-Market 17),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-034)
# rules: mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims,
#        mgmt:catalog/policy/books-kept-per-team-and-consolidated
# Not covered, because undecided: the limits for routine handling and what is "large";
# deadlines; what is passed to the books; whether the team or the customer is told; whether the
# hand-over needs an approval. See Open questions in capabilities/payment-dispute-handling.md.
Feature: Payment dispute handling

  Scenario: Chargeback evidence is asked of Sales & customer contracts
    Given the billing provider reports a chargeback on a customer's card payment
    When the facts of the customer's account and service are needed for the response
    Then the evidence is asked of Sales & customer contracts
    And the evidence is drawn from the contract register
    And the request is for facts, not an approval the team must give

  Scenario: A routine chargeback is answered through the billing provider and its outcome recorded
    Given the billing provider reports a chargeback on a customer's card payment
    And the Product Team concerned has supplied the facts of the customer's account and service
    When the chargeback is handled as routine
    Then the response goes through the billing provider
    And the outcome, won or accepted, is recorded in Revenue collection & billing operations

  Scenario: A chargeback the billing provider has not handed back stays here
    Given a chargeback the billing provider has not handed back to Durion
    When it is asked whether it goes to Disputes & claims
    Then it is not handed to Disputes & claims
    And it is handled as routine in Revenue collection & billing operations

  Scenario: A chargeback handed back by the billing provider goes to Disputes & claims as a legal claim
    Given the billing provider hands a chargeback back to Durion
    When it is handled
    Then it is handed to Disputes & claims with the evidence gathered for it
    And Lawsuit and claim intake records it as a claim on the hand-back alone
    And it is no longer handled as routine here

  Scenario: The outcome reaches the books, which are not changed here
    Given a chargeback has been won or accepted
    When its outcome is recorded
    Then the reversed revenue and the dispute costs are passed to Accounting & financial reporting to be recorded
    And nothing in the books is changed in Revenue collection & billing operations

  Scenario: A chargeback is not issued as a refund
    Given a chargeback has been accepted
    When its outcome is recorded
    Then no service credit or refund is issued for it through central billing
