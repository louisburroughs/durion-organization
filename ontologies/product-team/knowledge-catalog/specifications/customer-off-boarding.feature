# id: pt:catalog/specification/customer-off-boarding
# status: accepted
# version: 1.0.0
# steward: pt:role/customer-success-partner
# capability: pt:capability/customer-off-boarding
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/domain-models/domain-map.md (Customer success & accounts; Decisions from review:
#          off-boarding, the subdomains that hold it, legal holds and retention, product retirement),
#          ontologies/product-team/domain-models/context-map.md (the off-boarding process; data rules; tools),
#          ontologies/product-team/domain-models/journey-map.md (Off-boarding a customer; Retiring a product),
#          pt:catalog/contract/subscription-order-handling (guarantee 4)
# rules: pt:catalog/policy/team-carries-out-customer-off-boarding,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything,
#        mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team,
#        bss:catalog/policy/privacy-requirements-published-once-for-every-team
# decisions: ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 8 and 9);
#            ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 9 and 13);
#            ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 6);
#            ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-34: 90 days, draft)
# Not covered, because undecided: an ending before the process is published or the tools exist; a withdrawn cancellation; a customer who does not answer on
# data return; a credit or refund due at the ending; what is returned, in what form and by when.
# See Open questions in capabilities/customer-off-boarding.md.
Feature: Customer off-boarding

  Scenario: An off-boarding is carried out by the published process and ends complete
    Given a customer has cancelled or does not renew
    And the off-boarding process and the data rules have been supplied to the team
    And the Customer success partner has approved the off-boarding case
    When the off-boarding is carried out
    Then the subscription is ended in Pricing & subscriptions and the customer's environment is closed in DevOps
    And the customer's data is returned, kept or deleted as the data rules say
    And the off-boarding is recorded as complete only when each of those is done, and completion is confirmed to the customer

  @proposed
  Scenario: Nothing irreversible happens until a person has approved the case
    Given an off-boarding case has been prepared for a customer
    And the Customer success partner has not approved it
    When the ending of the subscription, the closure of the environment or the deletion of data is called for
    Then none of them is carried out
    And the customer's service and data are unchanged

  Scenario: Customer data under a legal hold or kept by the retention schedule is not deleted
    Given an approved off-boarding case
    And a legal hold or the retention schedule keeps some of the customer's data
    When the customer's data is to be deleted
    Then that data is kept
    And the off-boarding is not recorded as complete on the ground that it was deleted

  Scenario: Every customer of a product is off-boarded only on a retirement the Management Team has decided
    Given the off-boarding of every customer of a product is asked for
    When the Management Team has not decided to retire the product
    Then no customer is off-boarded on that ground

  Scenario: The reasons a customer gives for leaving reach Customer feedback & discovery
    Given a customer is being off-boarded
    When the customer gives its reasons for leaving in the exit conversation
    Then the reasons are recorded and passed to Customer feedback & discovery

  Scenario: Leaving reasons that name a contact are passed on with the contact removed
    Given a customer being off-boarded has given reasons for leaving
    And a reason names a contact person
    When the reasons are passed to Customer feedback & discovery
    Then the reason as given stays in the off-boarding record
    And it is passed on with the contact removed
    And the Customer success partner is told that it was held back

  Scenario: A product retirement opens one off-boarding case per customer
    Given the Management Team has decided to retire a product
    When the retirement is carried out in Product succession & continuity
    Then one off-boarding case is opened in Customer success & accounts for each customer of the product
    And no case covers more than one customer

  Scenario: In a retirement each customer's environment closure is called for and approved per customer
    Given off-boarding cases have been opened for every customer of a retired product
    When the closure of the customers' environments is to be called for
    Then the closure is called for each customer on its own case, once the Customer success partner has approved that case
    And no single approval covers the closures of several customers

  Scenario: A departure from a part that does not bind is recorded with its reason
    Given the published off-boarding process has been read for an ending
    When the team departs from a part of it
    Then the departure stands only if the part is not one of the data rules, legal holds or contract obligations inside the process
    And the departure is recorded with its reason

  Scenario: A customer non-renewal goes to off-boarding
    Given a non-renewal has been recorded in the customer contract register
    When the contract reaches its end
    Then the customer is off-boarded by the published process
    And a written notice is prepared and signed only where the contract requires one

  Scenario: A subscription stopped past the set period is off-boarded
    Given central billing has stopped a customer's subscription for non-payment
    When the subscription is ended in Revenue collection & billing operations after the set period
    Then the customer's off-boarding is carried out in Customer success & accounts
    And no stopped subscription is off-boarded before it has been ended

  # Open register 3, P-34 (The Board, 10 December 2026; draft, needs evidence).
  Scenario: A subscription stopped for non-payment is off-boarded after 90 days
    Given central billing stopped a customer's subscription for non-payment
    And the customer was reminded in the app and by email 30 and 60 days after the stop
    When 90 days have passed since the stop and the subscription has been ended in Revenue collection & billing operations
    Then the customer is off-boarded in Customer success & accounts
