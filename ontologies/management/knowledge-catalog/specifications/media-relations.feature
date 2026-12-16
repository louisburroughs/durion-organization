# id: mgmt:catalog/specification/media-relations
# status: accepted
# version: 1.0.0
# steward: mgmt:role/brand-communications-steward
# capability: mgmt:capability/media-relations
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Brand & corporate communications; Decisions from review),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/media-enquiry, trigger and outcome;
#          mgmt:journey/emergency-communications, stage 5), ontologies/management/knowledge-graph/graph.yaml (candidate)
# rules: mgmt:catalog/policy/outside-communications-in-the-corporations-name,
#        mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
# Decided in Strategy & Governance 10 (decisions-steward-survey.md): an answer a person gives needs no approval beyond the gate.
# Not covered, because undecided: who is the spokesperson for an enquiry; how a member approached directly passes an enquiry on;
# correcting an answer already given. See Open questions in capabilities/media-relations.md.
Feature: Media relations

  Scenario: An enquiry about Durion is answered by a person with an answer that has passed the disclosure gate
    Given a journalist has asked Durion for comment about the corporation
    And an answer has been drafted for the journalist
    And the answer has passed the disclosure gate
    When a spokesperson gives the answer to the journalist
    Then the enquiry is answered in the corporation's name
    And the enquiry and the answer given are recorded

  Scenario: A media answer a person gives needs no approval beyond the disclosure gate
    Given a journalist has asked Durion for comment about the corporation
    And the answer has passed the disclosure gate
    When a person gives the answer
    Then no further approval is needed

  Scenario: An answer that has not passed the disclosure gate does not reach the journalist
    Given a journalist has asked Durion for comment
    And the drafted answer has not passed the disclosure gate
    When the answer is asked to be given
    Then nothing is said to the journalist in the corporation's name

  Scenario: An enquiry about a product brand is referred to the Product Team
    Given a journalist has asked for comment about a product brand
    When the enquiry is received in Brand & corporate communications
    Then no answer is given in the corporation's name
    And the enquiry is referred to the Product Team for its own product brand
    And the referral is recorded

  Scenario: An enquiry the corporation will not answer is declined and recorded
    Given a journalist has asked Durion for comment
    When it is decided that the corporation will not comment
    Then the enquiry is declined
    And the enquiry and the decision to decline are recorded

  Scenario: In a declared emergency the press is told only the approved outside message
    Given Enterprise risk has declared an emergency
    And an outside message for the press has been approved in Emergency communications coordination
    When a journalist asks Durion for comment about the emergency
    Then the journalist is given the approved outside message and nothing beyond it
    And what was said to the press is recorded for the review of the emergency
