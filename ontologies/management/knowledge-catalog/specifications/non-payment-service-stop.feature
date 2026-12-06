# id: mgmt:catalog/specification/non-payment-service-stop
# status: draft
# steward: TBD
# capability: mgmt:capability/non-payment-service-stop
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
# Not covered, because undecided: how this capability and the Product Team's subscription payment terms
# divide the work; when a stopped subscription ends and passes to off-boarding; what a stop withholds;
# what the notice says. See Open questions in capabilities/non-payment-service-stop.md.
Feature: Non-payment service stop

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
