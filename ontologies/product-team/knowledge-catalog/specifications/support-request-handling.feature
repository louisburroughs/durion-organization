# id: pt:catalog/specification/support-request-handling
# status: accepted
# version: 1.0.0
# steward: pt:role/support-specialist
# capability: pt:capability/support-request-handling
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode and mode reason, role edges),
#          ontologies/product-team/domain-models/context-map.md (rows "support requests", "grounded answers",
#          "questions & complaints", "Approved outside messages in a declared emergency"),
#          ontologies/product-team/domain-models/journey-map.md (Resolving a customer support request),
#          ontologies/business-support/domain-models/journey-map.md (Notifying a personal data breach, stage 3),
#          pt:catalog/contract/catalog-stewardship-change-control-to-customer-support-grounded-answers,
#          mgmt:catalog/contract/brand-corporate-communications-to-customer-support-emergency-messages,
#          bss:catalog/contract/breach-notification (guarantee 2)
# rules: mgmt:catalog/policy/outside-communications-in-the-corporations-name (points 3 and 4)
# decisions: ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 4, 5 and 6;
#            Product Ontology 13); ontologies/business-support/domain-models/decisions-steward-survey.md
#            (Data Management & Security 5 and 7); ontologies/management/domain-models/reviews/open-register-2/
#            confirm-apply/BOARD-ANSWERS.md (C-24)
# Not covered, because undecided: the content of the limits a team's support service design sets; routing of
# requests about an individual's personal data; what is kept about a request.
# See Open questions in capabilities/support-request-handling.md.
Feature: Support request handling

  Scenario: A customer's support request is answered from the approved catalog and its resolution recorded
    Given a customer has raised a support request through a support channel
    When the request is triaged and answered, or the customer is guided to a resolution
    Then the answer rests on the published language of the approved catalog
    And the resolution is recorded

  @proposed
  Scenario: A person takes an escalated, disputed or sensitive case
    Given a support request has been triaged
    And the case is escalated, disputed or sensitive
    When it is handled
    Then the Support specialist takes it, and it is not answered by AI alone

  Scenario: Whether a breach is notified is not decided in Customer support
    Given a support request concerns a security incident that may involve the customer's personal data
    And the Privacy officer has recorded no decision on notification
    When the request is handled in Customer support
    Then whether Durion notifies anyone of a breach is not decided there
    And it gives no breach notice to the customer, which reaches customers through Customer success & accounts

  # The Board's answer C-24 (second confirmation cycle, 10 December 2026; open register 2, Q-141):
  # Incident intake and reporting alone delivers the approved emergency message.
  Scenario: In a declared emergency the approved outside message is not delivered through support request handling
    Given the Management Team has declared an emergency
    And Brand & corporate communications has approved the outside message for the team's customers
    When a support request is handled during the emergency
    Then support request handling delivers no message as the emergency message
    And the approved message reaches the team's customers through Incident intake and reporting

  Scenario: Questions and complaints from support requests reach Customer feedback & discovery
    Given support requests have raised questions and complaints
    When their resolutions are recorded
    Then the questions and complaints are passed to Customer feedback & discovery

  Scenario: A complaint is recorded as a support request marked as a complaint
    Given a customer expresses dissatisfaction with the product, the service or the team's handling
    When the request is recorded in Customer support
    Then it is recorded as a support request marked as a complaint
    And the remedy chosen or the dispute referral is recorded with its resolution

  Scenario: Request handling follows the agreed support service design
    Given the team has agreed a support service design
    When a support request is triaged
    Then AI answers it on its own only within the answering limits the design sets
    And a case the design makes escalated, disputed or sensitive is taken by the Support specialist

  Scenario: Until a support service design is agreed, a person handles every request
    Given the team has not yet agreed a support service design
    When a support request is triaged
    Then the Support specialist handles it
    And no request is answered by AI alone

  Scenario: A support case is raised for the customer from Customer success & accounts, with its agreement
    Given the customer has agreed that a support case be opened for it from Customer success & accounts
    When the Customer success partner opens the case
    Then the case is recorded as a support request of the customer, marked as raised by Customer success & accounts
    And it is handled as any other support request

  Scenario: A customer's security report out of hours goes straight to Security operations & incident response
    Given a customer reports a possible security incident
    When the report arrives outside support hours
    Then it goes straight to Security operations & incident response
    And a report that arrives in hours goes to SRE as a reported incident

  Scenario: Customers given a wrong answer are told from the correction notice
    Given a catalog entry has been corrected in Catalog stewardship & change control
    And the correction notice has been sent on grounded answers, naming the answers given from the entry
    When the notice reaches Customer support
    Then the customers given those answers are told that the answer was wrong and what the corrected answer is
