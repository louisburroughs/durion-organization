# id: pt:catalog/specification/subscription-order-handling
# status: accepted
# version: 1.0.0
# steward: pt:role/pricing-steward
# capability: pt:capability/subscription-order-handling
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/domain-models/domain-map.md (Decisions from review: off-boarding; customer
#          credit; service credits and refunds), ontologies/product-team/knowledge-graph/graph.yaml
#          (description and mode reason), ontologies/product-team/domain-models/context-map.md (billing data),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 2, 3, 4, 14, 15),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 15),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 3),
#          ontologies/product-team/domain-models/domain-map.md (Pricing & subscriptions; pt5-063),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-35, P-36, pt3-048)
# rules: pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment
# Not covered, because undecided: a self-service customer's acceptance of standard terms.
# See Open questions in capabilities/subscription-order-handling.md.
# A change the plan's rules do not cover: settled by the third open register, pt3-048 (10 December 2026).
Feature: Subscription order handling

  # Third open register pt3-048 (pt.declined.subscription-change-outside-plan-rules)
  Scenario: A change the plan's rules do not cover is declined and referred
    Given a customer has an active subscription
    When a change is asked for that the plan's rules do not cover
    Then the change is declined and the subscription is unchanged
    And the request is referred to Customer terms negotiation as a contract change

  Scenario: An order is taken on a signed contract in the register
    Given a customer contract is signed
    And it has a confirmed entry in the customer contract register
    When the order is taken
    Then the order is recorded as taken and not active
    And its payment terms are set after it is taken

  Scenario: A taken order becomes an active subscription once a payment method is usable
    Given an order has been taken
    And the plan and price ordered are configured in the billing service
    And the subscription's payment terms are set and the payment method is usable
    And the customer's trade-screening result is clear
    When the subscription is activated
    Then the subscription is active on the plan and price agreed and in place in the billing service
    And its billing data reaches Revenue collection & billing operations

  Scenario: No subscription is activated without card on file or prepayment
    Given an order has been taken
    And the customer has given no card on file and chosen no prepayment, or the method given cannot be used
    When the subscription is to be activated
    Then the subscription is not activated

  Scenario: A failed activation leaves the order taken and the customer won
    Given an order has been taken on a signed contract
    When activation fails because the payment method cannot be used or the billing service does not put the subscription in place
    Then the order stays taken and not active
    And the customer is still won
    And Customer success & accounts is told

  Scenario: No subscription is activated or billed before a clear screening result
    Given an order has been taken, or a customer has signed up by self-service
    And the customer's trade-screening result is pending or has not come back
    When the subscription is to be activated or the first fee billed
    Then the subscription is not activated
    And nothing is billed

  Scenario: A self-service first fee runs with no person present
    Given a customer has signed up by self-service on a published plan
    And its trade-screening result is clear
    And it has given a card on file or chosen prepayment
    When the order is taken and activated
    Then no person from Durion needs to be present
    And a person confirms any irreversible or outward effect beyond the approved offering

  Scenario: A self-service start outside the approved offering goes to a person
    Given a customer starts a subscription by self-service
    And the plan or first fee asked for is outside the approved offering
    When the order is to be taken and activated
    Then it is not charged unattended
    And a person confirms it

  Scenario: A change to a subscription follows the plan's rules
    Given a customer has an active subscription
    When an upgrade, a downgrade or a cancellation is asked for
    Then the change is carried out as the plan's rules say
    And nothing about the change is decided case by case

  Scenario: A self-service upgrade within the plan's rules comes straight to order handling
    Given a customer has an active subscription
    When the customer upgrades by itself within the plan's rules
    Then the upgrade is carried out here
    And it does not pass through Account expansion or Sales & customer contracts

  Scenario: A negotiated expansion changes the subscription only once its setup is agreed
    Given a negotiated expansion has been signed through Sales & customer contracts
    And its setup has not been agreed
    When the subscription change is asked for
    Then the subscription is not changed

  Scenario: Existing customers keep their terms until renewal
    Given the team has changed a price or a plan
    And a customer holds a subscription on the old price or plan
    When the change is published
    Then the customer's subscription is not changed before its renewal
    And at renewal the subscription is changed when the customer is moved from Customer success & accounts

  Scenario: Order handling sets no price and decides no refund
    Given a change to a subscription is asked for
    When a different price, a new term, a service credit or a refund is asked for with it
    Then order handling agrees none of them
    And the plans and prices remain the ones the team has set

  Scenario: The subscription is ended when the customer is off-boarded
    Given a customer is being off-boarded
    When the off-boarding is carried out in Customer success & accounts
    Then the customer's subscription is ended

  Scenario: A subscription stopped for non-payment is recorded as ended, not ended here
    Given a subscription has been stopped for non-payment in Revenue collection & billing operations
    And central billing has ended it after the set period and sent "The end of a long-stopped subscription" to Customer success & accounts
    When the off-boarding carries billing's end date to order handling
    Then order handling records the end on billing's end date
    And it does not end the subscription again, sets no period and ends no stopped subscription itself

  Scenario: A subscription ended by a product's retirement respects the notice and refund minimums
    Given a product is being retired
    And the retirement sets a subscription's end date
    When order handling ends the subscription
    Then the end date gives customers at least the notice P-35 sets before billing ends
    And a customer contract or a law that asks for more wins
    And order handling sets neither minimum and gives no refund
