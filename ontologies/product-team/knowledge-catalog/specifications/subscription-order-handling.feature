# id: pt:catalog/specification/subscription-order-handling
# status: draft
# steward: TBD
# capability: pt:capability/subscription-order-handling
# sources: ontologies/product-team/domain-models/domain-map.md (Decisions from review: off-boarding; customer
#          credit; service credits and refunds), ontologies/product-team/knowledge-graph/graph.yaml
#          (description and mode reason), ontologies/product-team/domain-models/context-map.md (billing data)
# rules: pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment
# Not covered, because undecided: notice to existing subscribers and their migration between plans; a change
# the plan's rules do not cover; a self-service customer's acceptance of standard terms; an order before a
# trade-screening result. See Open questions in capabilities/subscription-order-handling.md.
Feature: Subscription order handling

  Scenario: An agreed order becomes an active subscription
    Given an order has been agreed with a customer
    And the plan and price ordered are set up in the billing service
    And the subscription is set up to be paid by card on file or prepayment
    When the order is taken
    Then the subscription is active on the plan and price agreed
    And its billing data reaches Revenue collection & billing operations

  Scenario: No subscription is activated without card on file or prepayment
    Given an order has been agreed with a customer
    And the customer has given no card on file and chosen no prepayment
    When the order is taken
    Then the subscription is not activated

  Scenario: A change to a subscription follows the plan's rules
    Given a customer has an active subscription
    When an upgrade, a downgrade or a cancellation is asked for
    Then the change is carried out as the plan's rules say
    And nothing about the change is decided case by case

  Scenario: Order handling sets no price and decides no refund
    Given a change to a subscription is asked for
    When a different price, a new term, a service credit or a refund is asked for with it
    Then order handling agrees none of them
    And the plans and prices remain the ones the team has set

  Scenario: The subscription is ended when the customer is off-boarded
    Given a customer is being off-boarded
    When Customer success & accounts carries out the off-boarding
    Then the customer's subscription is ended
