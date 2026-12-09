# id: pt:catalog/specification/customer-breach-notice-delivery
# status: draft
# steward: TBD
# capability: pt:capability/customer-breach-notice-delivery
# sources: ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-056),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 7),
#          bss:catalog/contract/breach-notification (guarantee 2)
# Not covered, because undecided: who tells the individuals when Durion serves a business customer; the law and
# timing of telling customers; the channel and the record of delivery. See Open questions in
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
    And Customer success & accounts writes or alters no notice text

  Scenario: Delivery waits for the row from Privacy & data protection
    Given the row from Privacy & data protection to Customer success & accounts is not recorded
    When delivery of a notice is asked for
    Then nothing is delivered on an unrecorded route

  Scenario: Service credits after a breach are not decided by the delivery
    Given customers have been told of a breach
    When a service credit is asked for
    Then it goes to Service credit and refund decisions, within the team pricing limit
    And a credit above the limit goes to the Management Team
