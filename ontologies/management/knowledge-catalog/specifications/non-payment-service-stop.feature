# id: mgmt:catalog/specification/non-payment-service-stop
# status: accepted
# version: 1.0.0
# steward: mgmt:role/billing-operations-specialist
# capability: mgmt:capability/non-payment-service-stop
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Revenue collection & billing operations;
#          Decisions from review, "Who decides customer credit and what happens on non-payment?",
#          "Who stops and resumes service on non-payment, and who tells the customer?"),
#          ontologies/management/domain-models/context-map.md (Product Teams, Revenue collection & billing
#          operations, "Status of service stopped or resumed for non-payment, for the team to see"),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/non-payment-stop-and-resume
#          stages 3 to 5)
# rules: mgmt:catalog/policy/non-payment-stops-service-in-central-billing,
#        mgmt:catalog/policy/billing-and-collection-through-the-standard-billing-service,
#        pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment
# Also: ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 5, 6)
# Also: ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-33: the set time is
#       4 hours after the payment is confirmed; P-34: the set period is 90 days after the stop, with
#       reminders at 30 and 60 days; draft figures The Board accepted, "needs evidence")
# Not covered, because undecided: what a stop withholds. See Open questions in
# capabilities/non-payment-service-stop.md.
Feature: Non-payment service stop

  Scenario: The billing integration applies the stop and reports back
    Given a stop or a resumption has been set in the billing service in Revenue collection & billing operations
    When the product's billing integration applies it
    Then the integration reports back that it took effect
    And only then are the customer and the Product Team told it is in effect

  Scenario: A paid customer whose resumption is pending is told so
    Given a stopped customer's overdue fee has been collected
    And the billing integration has not yet applied the resumption
    When the customer asks about the service
    Then the stopped-service status shows "paid, resumption pending"
    And the answer, which AI may give from the status, says so

  Scenario: A pending resumption past the set time becomes an incident
    Given a customer's status has shown "paid, resumption pending"
    When 4 hours have passed since the payment was confirmed without the resumption applied
    Then it becomes an incident for Revenue collection & billing operations

  Scenario: A dispute of a stop returns to Revenue collection
    Given a customer disputes a stop for non-payment with the Product Team's customer support
    When the dispute is passed on
    Then it returns to Revenue collection & billing operations

  Scenario: A subscription stopped past the set period ends and passes to off-boarding
    Given a customer's service has stayed stopped for non-payment past the set period
    When the period ends
    Then the subscription ends
    And off-boarding is carried out in Customer success & accounts in the Product Team

  Scenario: A stopped subscription ends 90 days after the stop, after two reminders
    Given a customer's service was stopped for non-payment and has not been paid
    When 30 days and then 60 days have passed since the stop
    Then the customer is reminded in-app and by email each time
    And when 90 days have passed since the stop, the subscription ends

  Scenario: Service is stopped when a failed payment is still unpaid after follow-up
    Given a customer's card payment failed or prepayment ran out
    And failed payment follow-up has ended without the overdue fee being paid
    When the failed payment reaches the non-payment service stop
    Then the customer's service is stopped
    And the customer is told, mostly in-app, that service has stopped
    And the stopped-service status is there for the Product Team to see

  Scenario: Service is resumed once payment is received
    Given a customer's service is stopped for non-payment
    When the overdue fee is collected
    Then the customer's service is resumed
    And the customer is told, mostly in-app, that service has resumed
    And the stopped-service status shows the resumption for the Product Team to see

  Scenario: Service is not resumed without payment
    Given a customer's service is stopped for non-payment
    When resumption is asked for before the overdue fee is collected
    Then service stays stopped
    And no credit is given and no later payment is agreed

  Scenario: The stop is not a case-by-case decision and the Product Team does not act on it
    Given failed payment follow-up has ended without the overdue fee being paid
    When an exception for one customer is asked for
    Then service is stopped as it is for every customer
    And the Product Team neither stops nor resumes the service nor tells the customer

  # Rests on The Board's P-08 (fifth open register, 11 December 2026, draft; mgmt5-048).
  # The 90 days is The Board's figure, with no outside source; state law is not checked (E-03 parked).
  Scenario: The stop notice and the reminders each carry a fixed list of facts
    Given a customer's service is stopped for non-payment
    When the stop notice is sent
    Then it says that service is stopped, why, the amount overdue, how to pay, that service resumes on payment, and how to dispute the stop
    And on the 30th and 60th days a reminder says the service is still stopped, the amount overdue, how to pay, and the date the subscription ends, 90 days after the stop
    And each notice is sent in-app and by email
