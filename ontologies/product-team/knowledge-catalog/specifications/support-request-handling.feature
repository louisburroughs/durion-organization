# id: pt:catalog/specification/support-request-handling
# status: draft
# steward: TBD
# capability: pt:capability/support-request-handling
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode and mode reason, role edges),
#          ontologies/product-team/domain-models/context-map.md (rows "support requests", "grounded answers",
#          "questions & complaints", "Approved outside messages in a declared emergency"),
#          ontologies/product-team/domain-models/journey-map.md (Resolving a customer support request),
#          ontologies/business-support/domain-models/journey-map.md (Notifying a personal data breach, stage 3),
#          pt:catalog/contract/catalog-stewardship-change-control-to-customer-support-grounded-answers,
#          mgmt:catalog/contract/brand-corporate-communications-to-customer-support-emergency-messages,
#          bss:catalog/contract/breach-notification (guarantee 2)
# rules: mgmt:catalog/policy/outside-communications-in-the-corporations-name (points 3 and 4)
# Not covered, because undecided: which Product Team role and route tell customers of a breach; who notifies
# the individuals when Durion serves a business customer; who approves a breach notice outside a declared
# emergency; the set limits for AI and what makes a case sensitive; routing of requests about an individual's
# personal data; what is kept about a request; adapting an approved emergency message.
# See Open questions in capabilities/support-request-handling.md.
Feature: Support request handling

  Scenario: A customer's support request is answered from the approved catalog and its resolution recorded
    Given a customer has raised a support request through a support channel
    When the request is triaged and answered, or the customer is guided to a resolution
    Then the answer rests on the published language of the approved catalog
    And the resolution is recorded

  Scenario: A person takes an escalated, disputed or sensitive case
    Given a support request has been triaged
    And the case is escalated, disputed or sensitive
    When it is handled
    Then the Support specialist takes it, and it is not answered by AI alone

  Scenario: Whether a breach is notified is not decided in Customer support
    Given a support request concerns a security incident that may involve the customer's personal data
    And the Privacy officer has recorded no decision on notification
    When Customer support handles the request
    Then it does not decide whether Durion notifies anyone of a breach
    And it gives no breach notice to the customer

  Scenario: In a declared emergency the team delivers the approved outside message to its own customers
    Given the Management Team has declared an emergency
    And Brand & corporate communications has approved the outside message for the team's customers
    When the message reaches Customer support
    Then the team delivers the approved message to its own customers
    And it delivers no other message to them as the emergency message

  Scenario: Questions and complaints from support requests reach Customer feedback & discovery
    Given support requests have raised questions and complaints
    When their resolutions are recorded
    Then the questions and complaints are passed to Customer feedback & discovery
