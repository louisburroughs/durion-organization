# id: mgmt:catalog/specification/overdue-payment-follow-up
# status: accepted
# version: 1.0.0
# steward: mgmt:role/billing-operations-specialist
# capability: mgmt:capability/overdue-payment-follow-up
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Revenue collection & billing operations;
#          Decisions from review, "Who decides customer credit and what happens on non-payment?",
#          "Who stops and resumes service on non-payment, and who tells the customer?"),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/non-payment-stop-and-resume
#          stages 1 to 3), mgmt:catalog/contract/billing-operations (guarantee 4)
# rules: mgmt:catalog/policy/non-payment-stops-service-in-central-billing,
#        mgmt:catalog/policy/billing-and-collection-through-the-standard-billing-service,
#        pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment
# Not covered, because undecided: the number and timing of retries; whether and how the customer is
# reminded; what "resolved" means beside paid; the limits on AI answers to payment questions.
# See Open questions in capabilities/overdue-payment-follow-up.md.
Feature: Failed payment follow-up

  Scenario: A failed payment is followed up until it is paid
    Given billing operations has found that a customer's card payment failed or prepayment is exhausted
    And the failed payment has been passed on for follow-up
    When the overdue fee is collected during follow-up
    Then the follow-up of that failed payment ends
    And the collected payment is passed to central revenue collection

  Scenario: No credit is given while a payment is followed up
    Given a failed payment is being followed up
    When payment later, on customer credit, is asked for
    Then no credit is given and no later payment is agreed
    And the fee is still to be paid by card on file or by prepayment

  Scenario: A payment still unpaid when follow-up ends goes to the service stop
    Given a failed payment is being followed up
    When follow-up ends without the overdue fee being paid
    Then the failed payment is passed to the non-payment service stop
    And follow-up itself neither stops service nor tells the customer of a stop

  Scenario: Follow-up is not a case-by-case decision
    Given a failed payment is being followed up
    When an exception for one customer is asked for
    Then the follow-up runs as it does for every customer
    And the Product Team takes no part in following up the payment
