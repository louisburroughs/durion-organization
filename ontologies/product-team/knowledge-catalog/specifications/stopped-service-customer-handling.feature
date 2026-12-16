# id: pt:catalog/specification/stopped-service-customer-handling
# status: accepted
# version: 1.0.0
# steward: pt:role/support-specialist
# capability: pt:capability/stopped-service-customer-handling
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 4 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode and mode reason, relates_to and role edges),
#          ontologies/product-team/domain-models/domain-map.md (Decisions from review, non-payment),
#          ontologies/product-team/domain-models/context-map.md (row "Status of service stopped or resumed for non-payment"),
#          ontologies/product-team/domain-models/journey-map.md (Answering a customer whose service is stopped for non-payment),
#          ontologies/management/domain-models/journey-map.md (Stopping and resuming service for non-payment, stage 4 and outcome)
# rules: pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment
# decisions: ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 6);
#            ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-34: 90 days, draft);
#            ontologies/management/domain-models/reviews/open-register-4/README.md (pt4-022)
# Not covered, because undecided: the steps a customer takes to pay; whether customer success acts on a
# stopped account; whether billing shows the team the stop date; whether a credit or refund may be
# considered for a stopped account.
# See Open questions in capabilities/stopped-service-customer-handling.md.
Feature: Stopped-service customer handling

  @proposed
  Scenario: A customer whose service is stopped for non-payment is told why and what restores it
    Given central billing has stopped a customer's service for non-payment
    And the stopped-service status is visible to the team
    When the customer asks why the service has stopped
    Then the customer is told, from the stopped-service status, that the service was stopped for non-payment and that payment restores it
    And the answer is given without a person approving it first and is recorded for the Support specialist to review afterwards

  Scenario: The team neither resumes nor waives a stop, nor grants credit
    Given a customer's service is stopped for non-payment
    When the customer asks the team to resume service without payment, or to pay later on credit
    Then the team neither resumes service nor waives the stop
    And no customer credit is given, and the customer is pointed to card on file or prepayment

  @proposed
  Scenario: A disputed stop is taken by a person and sent to Revenue collection
    Given a customer's service is stopped for non-payment
    When the customer disputes the stop or the charge
    Then the Support specialist takes the case
    And it is not answered by AI alone
    And a dispute of the stop is sent to Revenue collection & billing operations, where it is decided

  @proposed
  Scenario: Customer success learns that an account's service has stopped
    Given central billing has stopped a customer's service for non-payment
    When the stop is seen in Customer support
    Then Customer success & accounts is told that the account's service has stopped
    And nothing is decided for the account by that notice alone

  Scenario: A customer is told that service has resumed
    Given central billing has resumed a customer's service after payment
    When the customer asks whether the service is back
    Then the customer is told, from the stopped-service status, that the service has resumed
    And the team itself has resumed nothing

  @proposed
  Scenario: A paid customer whose service is not yet resumed is told that resumption is pending
    Given a customer has paid after a stop for non-payment
    And the stopped-service status shows "paid, resumption pending"
    When the customer asks whether the service is back
    Then the customer is told, from the status and without a person approving it first, that payment is received and resumption is pending
    And the team itself resumes nothing

  Scenario: A customer is told what happens to a long-stopped subscription
    Given a customer's service is stopped for non-payment
    When the customer asks whether the subscription will end because of the stop
    Then the customer is told that a subscription stopped past a set period is ended in Revenue collection & billing operations and then off-boarded
    And no exact end date is stated that billing has not shown the team

  # Open register 3, P-34 (The Board, 10 December 2026; draft, needs evidence). Open register 4, pt4-022: the
  # answer rests on P-34 as decided draft policy, without waiting for a further publication.
  Scenario: The customer is told the subscription ends 90 days after the stop
    Given a customer's service is stopped for non-payment
    When the customer asks whether the subscription will end because of the stop
    Then the customer is told that it ends 90 days after the stop unless paid, with reminders at 30 and 60 days
