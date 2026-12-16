# id: pt:catalog/specification/customer-breach-notice-delivery
# status: accepted
# version: 1.0.0
# steward: pt:role/customer-success-partner
# capability: pt:capability/customer-breach-notice-delivery
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-056),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-019),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 7),
#          bss:catalog/contract/breach-notification (guarantee 2),
#          ontologies/management/domain-models/reviews/open-register/CONFIRMATIONS.md (point 16)
# rules: bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
# Not covered, because undecided: who tells the individuals when Durion serves a business customer; the law and
# timing of telling customers (open register 2, pt2-020). See Open questions in
# capabilities/customer-breach-notice-delivery.md.
Feature: Customer breach notice delivery

  Scenario: An approved breach notice is delivered to the affected customers
    Given Privacy & data protection has approved a breach notice for the team's customers
    And the row from Privacy & data protection has carried the approved notice to Customer success & accounts
    When the notice is delivered
    Then it goes to the affected customers through the Customer success partner and Customer support
    And customers' replies go to Support request handling

  Scenario: A notice that is not approved is not delivered
    Given a breach notice has not been approved in Privacy & data protection
    When delivery is asked for
    Then nothing is delivered to customers

  Scenario: The delivery adds no wording of its own
    Given an approved breach notice
    When it is delivered
    Then the customer is told only what the approved notice says
    And no notice text is written or altered in Customer success & accounts

  @proposed
  Scenario: Delivery waits for the row from Privacy & data protection
    Given the row from Privacy & data protection to Customer success & accounts is not recorded
    When delivery of a notice is asked for
    Then nothing is delivered on an unrecorded route

  Scenario: The notice goes in writing to the recorded notice contact and to the open support channel
    Given an approved breach notice for an affected customer
    When the notice is delivered
    Then the Customer success partner sends it in writing to the customer's notice contact recorded in the customer contract register
    And the same text is posted to the customer's open support channel
    And the customer's replies reach Support request handling

  Scenario: The record of delivery is kept per customer
    Given an approved breach notice has been sent to an affected customer
    When the delivery is recorded
    Then the record of delivery in Customer success & accounts holds the notice id and version, the contact, the channel, the time sent, and delivered or failed

  Scenario: A failed delivery is retried and reported
    Given the delivery of an approved notice to a customer's notice contact has failed
    When the failure is recorded
    Then the notice is sent again to the account's other recorded contact
    And the failed delivery is reported to Privacy & data protection

  Scenario: Notice delivered is returned for the breach record
    Given an approved breach notice has been delivered to an affected customer
    When the delivery is recorded
    Then "notice delivered" for that customer is returned to Privacy & data protection for the breach record

  Scenario: Service credits after a breach are not decided by the delivery
    Given customers have been told of a breach
    When a service credit is asked for
    Then it goes to Service credit and refund decisions, within the team pricing limit
    And a credit above the limit goes to the Management Team
