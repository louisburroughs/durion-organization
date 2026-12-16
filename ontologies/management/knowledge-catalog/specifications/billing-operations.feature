# id: mgmt:catalog/specification/billing-operations
# status: accepted
# version: 1.0.0
# steward: mgmt:role/billing-operations-specialist
# capability: mgmt:capability/billing-operations
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Revenue collection & billing operations;
#          Tax & statutory filings; Decisions from review, "Who decides customer credit and what happens on
#          non-payment?"),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/subscription-billing-to-cash
#          stage 2; mgmt:journey/non-payment-stop-and-resume stage 1),
#          ontologies/product-team/domain-models/journey-map.md (pt:journey/self-service-subscription),
#          pt:catalog/contract/pricing-subscriptions-to-revenue-collection-billing-operations-billing-data
# rules: mgmt:catalog/policy/billing-and-collection-through-the-standard-billing-service,
#        pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment
# Not covered, because undecided: what billing operations does when a self-service order and payment
# method are taken; whether a subscription is active before its first fee is collected; whether billing
# waits for trade screening; when fees fall due and what an invoice contains; billing in another currency.
# See Open questions in capabilities/billing-operations.md.
Feature: Billing operations

  Scenario: A subscription fee is invoiced and collected through the standard billing service
    Given a customer has an active subscription on a published plan
    And the subscription is set up to be paid by card on file or by prepayment
    When a fee falls due on the subscription
    Then the fee is invoiced through the standard billing service
    And the fee is collected from the card on file or drawn from the prepayment

  Scenario: Every product is billed through the one standard billing service
    Given a product has subscriptions
    When its fees are invoiced and collected
    Then they are invoiced and collected through the standard billing service
    And the Product Team does not invoice or collect them itself

  Scenario: Billing applies the team's plan and price and changes neither
    Given a fee falls due on a subscription
    When the fee is invoiced
    Then the fee is the one the subscription's plan and price give
    And no price, plan or agreed term is changed by billing

  Scenario: A payment that is not collected is found and no credit is given
    Given a fee has been invoiced on a subscription
    When the card payment fails or the prepayment is exhausted
    Then the failed payment is detected
    And the fee is not left owing on customer credit
    And the failed payment is passed on for follow-up

  Scenario: A first fee within the approved offering is collected with no person present
    Given a customer starts a subscription within the approved offering
    When the first fee is collected by card on file or prepayment
    Then no person confirms the fee
    And the fee is no higher than the highest first-period price in the approved offering

  Scenario: A start outside the approved offering goes to a person
    Given a customer starts a subscription outside the approved offering
    When the first fee is to be collected
    Then the charge is held for a person to confirm

  # Rests on The Board's P-30 (third open register, item mgmt3-074, 10 December 2026, draft):
  # the cap is the highest first-period price in the approved offering; no dollar figure.
  Scenario: A first fee above the highest first-period price is held for a person
    Given the cap held in billing service configuration is the highest first-period price in the approved offering
    When a first fee above the cap is to be collected
    Then the charge is held for a person to decide

  Scenario: Sales tax on a billed fee is handled by the billing provider
    Given a fee is invoiced through the standard billing service
    When sales tax applies to the fee
    Then the sales tax is handled by the billing provider
