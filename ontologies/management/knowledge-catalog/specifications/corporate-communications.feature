# id: mgmt:catalog/specification/corporate-communications
# status: accepted
# version: 1.0.0
# steward: mgmt:role/brand-communications-steward
# capability: mgmt:capability/corporate-communications
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Brand & corporate communications; Decisions from review),
#          ontologies/management/domain-models/context-map.md (sections 1 and 3),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/corporate-communication-release;
#          mgmt:journey/product-sale-or-spin-off, stage 7), ontologies/management/knowledge-graph/graph.yaml (candidate)
# rules: mgmt:catalog/policy/outside-communications-in-the-corporations-name,
#        mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
# Decided in Strategy & Governance 9 (decisions-steward-survey.md): notices are prepared during negotiation and sent
# only after signature.
# Not covered, because undecided: who approves which kind of message;
# the channel; correction or withdrawal; a communication that names a person.
# See Open questions in capabilities/corporate-communications.md.
Feature: Corporate communications

  Scenario: An approved communication that has passed the disclosure gate is released
    Given a communication in the corporation's name has been drafted for an outside audience
    And the communication has passed the disclosure gate
    When the approving role holder approves the communication
    Then the communication is released to its outside audience

  Scenario: A drafted communication is not released until it is approved
    Given a communication in the corporation's name has been drafted
    And no role holder has approved it
    When the communication is asked to be released
    Then the communication does not leave the company

  Scenario: A communication that has not passed the disclosure gate is not released
    Given a communication in the corporation's name has been drafted
    And the communication has not passed the disclosure gate
    When the communication is asked to be released
    Then the communication does not leave the company

  Scenario: A communication that is not approved is withheld with reasons
    Given a communication in the corporation's name has been drafted
    When the approving role holder decides it is not to be released
    Then the communication is withheld with reasons

  Scenario: Nothing about a transaction or a product sale is announced before signature
    Given a notice about a company-level transaction or a product sale has been prepared during negotiation
    And the transaction or sale has not been signed
    When the notice is asked to be sent
    Then the notice does not leave the company
    And it is sent after signature

  Scenario: In a declared emergency the Product Team delivers the approved outside message to its own customers
    Given Enterprise risk has declared an emergency
    And an outside message has been approved in Brand & corporate communications
    When the approved outside message reaches the Product Team
    Then the Product Team delivers the message to its own customers
    And the message reaches the team from emergency communications coordination only, not as a second message from corporate communications
