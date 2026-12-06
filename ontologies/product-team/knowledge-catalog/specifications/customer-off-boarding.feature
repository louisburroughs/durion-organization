# id: pt:catalog/specification/customer-off-boarding
# status: draft
# steward: TBD
# capability: pt:capability/customer-off-boarding
# sources: ontologies/product-team/domain-models/domain-map.md (Customer success & accounts; Decisions from review:
#          off-boarding, the subdomains that hold it, legal holds and retention, product retirement),
#          ontologies/product-team/domain-models/context-map.md (the off-boarding process; data rules; tools),
#          ontologies/product-team/domain-models/journey-map.md (Off-boarding a customer; Retiring a product),
#          pt:catalog/contract/subscription-order-handling (guarantee 4)
# rules: pt:catalog/policy/team-carries-out-customer-off-boarding,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything,
#        mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team
# Not covered, because undecided: an ending before the process is published or the tools exist; a subscription
# stopped for non-payment passing to off-boarding; a withdrawn cancellation; a customer who does not answer on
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
