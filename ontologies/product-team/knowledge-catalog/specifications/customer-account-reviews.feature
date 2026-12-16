# id: pt:catalog/specification/customer-account-reviews
# status: accepted
# version: 1.0.0
# steward: pt:role/customer-success-partner
# capability: pt:capability/customer-account-reviews
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode and mode reason, role edges),
#          ontologies/product-team/domain-models/journey-map.md (Customer account review cycle, stages 2 to 4;
#          Recovering an at-risk account, stages 2 and 5),
#          ontologies/product-team/domain-models/context-map.md ("renewal & expansion signals"; Customers, "renewals, reviews"),
#          pt:catalog/contract/account-health-monitoring, pt:catalog/contract/renewal-management,
#          pt:catalog/contract/account-expansion, pt:catalog/contract/feedback-collection-and-consolidation,
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 3 and 4)
# Not covered, because undecided: how often a review falls due; which data may be used and whether an
# outcome or signal may name a person. See Open questions in capabilities/customer-account-reviews.md.
Feature: Customer account reviews

  @proposed
  Scenario: A review is held with the customer by a person and its outcome is recorded
    Given an account is with Customer success & accounts
    And an account review has fallen due or been requested
    And the account's health and usage have been prepared as evidence
    When the Customer success partner holds the review with the customer
    Then the value the customer is getting and what it needs next are recorded as the review's outcome
    And no outcome is recorded from the prepared evidence alone

  Scenario: Follow-up actions are agreed with the customer and recorded
    Given a review has been held with the customer
    When the Customer success partner and the customer agree follow-up actions
    Then the follow-up actions are recorded with the review's outcome

  Scenario: The cause of an at-risk account is diagnosed with the customer
    Given an account has been flagged at risk, or a risk has been seen in a customer account review
    When the Customer success partner, with the Support specialist, diagnoses the cause with the customer
    Then the cause of the risk is recorded as diagnosed with the customer
    And the at-risk flag alone is never recorded as the cause

  Scenario: A review agrees no terms and decides nothing that sits in another capability
    Given a review or a diagnosis has been held with the customer
    When what it found bears on a renewal, an expansion, a service credit or refund, or the customer's terms
    Then it is passed to the capability where that decision sits
    And the review agrees no terms, renews or expands nothing, grants no credit or refund and changes no subscription

  Scenario: Signals from a review reach Customer feedback & discovery
    Given a review has recorded what the customer values or needs, or a diagnosis has recorded the cause of a risk
    When the review or diagnosis is complete
    Then those signals are passed to Customer feedback & discovery, where the Customer insight steward takes them in

  Scenario: A risk seen in a review counts as an at-risk flag
    Given an account has no at-risk flag from Account health monitoring
    When the Customer success partner sees a risk to the account in a customer account review
    Then the risk is recorded as an at-risk flag
    And recovery of the account may start from it

  Scenario: Recovery actions for an at-risk account are agreed as review follow-ups
    Given the cause of an at-risk account has been diagnosed with the customer
    When the Customer success partner and the customer agree recovery actions
    Then the recovery actions are recorded as follow-up actions of the review

  Scenario: The next review checks the result of recovery actions
    Given recovery actions for an at-risk account were recorded as follow-ups of a review
    When the next review is held with the customer
    Then the result of the recovery actions is checked and recorded with that review's outcome

  Scenario: A declined review or an accepted risk is recorded with its reasons and the team is told
    Given an account is at risk
    When the customer declines a review or a diagnosis, or the team accepts the risk instead of recovering the account
    Then it is recorded in Customer account reviews with its reasons
    And the team is told

  Scenario: A support case is opened for the customer from Customer success & accounts, with its agreement
    Given recovery of an at-risk account calls for support
    And the customer agrees that a support case be opened for it
    When the Customer success partner opens the support case
    Then the case is raised in Customer support for the customer, marked as raised by Customer success & accounts
    And no support case is opened for the customer without its agreement
