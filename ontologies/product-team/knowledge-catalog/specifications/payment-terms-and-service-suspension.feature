# id: pt:catalog/specification/payment-terms-and-service-suspension
# status: accepted
# version: 1.0.0
# steward: pt:role/pricing-steward
# capability: pt:capability/payment-terms-and-service-suspension
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/domain-models/domain-map.md (Decisions from review: customer credit and
#          non-payment; who stops and resumes service), ontologies/product-team/domain-models/context-map.md
#          (status of service stopped or resumed for non-payment),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 3),
#          ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 5)
# rules: pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment
# Not covered, because undecided: a later change of payment method.
# See Open questions in capabilities/payment-terms-and-service-suspension.md.
Feature: Subscription payment terms

  Scenario: A subscription is set up to be paid by card on file or prepayment
    Given a subscription order has been taken
    And the customer has given a card to keep on file or has chosen prepayment
    When the subscription's payment terms are set up
    Then the subscription is to be paid by card on file or by prepayment

  Scenario: With no usable payment method the order stays taken and not active
    Given a subscription order has been taken
    And the customer has given no card and chosen no prepayment, or the method given cannot be used
    When the subscription's payment terms are to be set up
    Then no payment terms are set up
    And the order stays taken and not active

  Scenario: No subscription is set up on credit
    Given a customer asks to pay subscription fees on credit
    When the subscription's payment terms are set up
    Then no customer credit is set up
    And payment is by card on file or prepayment

  Scenario: The team does not stop or resume service for non-payment
    Given a customer has not paid
    When service is stopped or resumed and the customer is told
    Then the stop or resumption is set, and the customer told, in Revenue collection & billing operations
    And the product's billing integration applies it automatically and reports back
    And no member of the Product Team takes any action

  Scenario: The team can see what has happened to its customer
    Given service has been stopped or resumed for a customer's non-payment
    When the team looks at the customer's status
    Then it sees that service was stopped or resumed
