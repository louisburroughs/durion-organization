# id: mgmt:catalog/specification/emergency-communications-coordination
# status: accepted
# version: 1.0.0
# steward: mgmt:role/brand-communications-steward
# capability: mgmt:capability/emergency-communications-coordination
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Decisions from review, who coordinates and approves
#          what Durion says outside during a declared emergency; which subdomain declares an emergency),
#          ontologies/management/domain-models/context-map.md (Enterprise risk to Brand & corporate communications;
#          Product Teams and Brand & corporate communications; External parties, the disclosure gate),
#          ontologies/business-support/domain-models/journey-map.md (Notifying a personal data breach, stage 4),
#          ontologies/management/domain-models/journey-map.md (Communicating during a declared emergency),
#          ontologies/management/knowledge-graph/graph.yaml (candidate capability and mode)
# rules: mgmt:catalog/policy/outside-communications-in-the-corporations-name,
#        mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
# Decided in Data Management & Security 7 (ontologies/business-support/domain-models/decisions-steward-survey.md):
# a breach notice is approved in Privacy and data protection; only public messages are approved here.
# Not covered, because undecided: who approves (the Brand and
# communications steward or the CEO); in which order the disclosure gate and the approval come; correction of a
# released message; what law requires of a breach notice.
# Decided in Strategy & Governance 10 (decisions-steward-survey.md), carried by
# ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16): the approved outside message governs.
# See Open questions in capabilities/emergency-communications-coordination.md.
Feature: Emergency communications coordination

  Scenario: In a declared emergency, what Durion says outside is coordinated and approved for every audience
    Given Enterprise risk has declared an emergency
    When public messages are prepared for the outside audiences that need them
    Then each public message is coordinated and approved in Brand & corporate communications
    And a record of what was said, and to which audience, is kept for the review of the emergency

  Scenario: A message that is not approved, or has not passed the disclosure gate, does not leave
    Given an emergency has been declared
    And a message for an outside audience has been drafted with AI help
    When no role holder has approved it, or it has not passed the disclosure gate
    Then the message does not leave the company

  Scenario: The Product Team delivers the approved message to its own customers
    Given an emergency has been declared
    And an outside message for a product's customers has been approved
    When the message is to reach the product's customers
    Then the approved message is passed to the product's Product Team
    And the team delivers it to its own customers

  Scenario: The approved outside message governs in an emergency
    Given an emergency has been declared
    And an outside message for a product's customers has been approved
    When the Product Team wants to change or add to the message
    Then the team delivers the approved message as approved
    And the change leaves only once it is approved here as a new draft and has passed the disclosure gate

  Scenario: Outside a declared emergency nothing is approved here
    Given no emergency has been declared
    When a Product Team sends a message to its own customers
    Then no approval is sought from Brand & corporate communications
    And the message stays the team's own

  Scenario: A breach notice is approved in Privacy and data protection, not here
    Given a personal data breach is part of a declared emergency
    When a notice to an authority or to affected individuals is brought for approval
    Then no notice is approved here
    And the notice is approved in Privacy and data protection
    And whether to notify stays the Privacy officer's decision
