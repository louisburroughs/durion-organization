# id: mgmt:catalog/specification/reserved-authority-definition
# status: accepted
# version: 1.0.0
# steward: mgmt:role/governance-rules-steward
# capability: mgmt:capability/reserved-authority-definition
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Scope; Governance),
#          ontologies/product-team/domain-models/context-map.md (design rule 4, Reserved decisions are explicit),
#          ontologies/management/domain-models/journey-map.md (Revising an operating rule),
#          mgmt:rag/organizational-operating-model (Product Teams; Corporate governance),
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1),
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 2),
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance other 19)
# rules: mgmt:catalog/invariant/only-management-ends-employment,
#        mgmt:catalog/policy/venture-authorization-reserved-to-the-management-team,
#        mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team,
#        mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team,
#        mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance
# Not covered, because undecided: which list is the definition.
# See Open questions in capabilities/reserved-authority-definition.md.
Feature: Reserved authority definition

  Scenario: A decision named as reserved is the Management Team's
    Given the definition in force names a decision as reserved to the Management Team
    When a Product Team asks whether a matter of that kind is its own to decide
    Then the team is told the matter is reserved
    And the team makes no decision on it

  Scenario: A decision not named as reserved is the Product Team's to decide by consensus
    Given the definition in force does not name a decision as reserved
    When a Product Team asks whether a matter of that kind is its own to decide
    Then the team is told the matter is the team's to decide by consensus
    And the definition asks for no approval of the team's decision

  Scenario: Inside another team a role holder's approval suffices for routine internal work
    Given a team other than a Product Team does routine internal work
    When the work is approved by the role holder concerned
    Then no consensus of the team is needed
    And what the team reports or commits outward needs the team's consensus, recorded in its decision record

  Scenario: A drafted change to the definition is not in force until it is agreed
    Given the Governance rules steward has drafted a change to the reserved and delegated decision rights
    And the change has not been agreed
    When a team asks whether a matter is its own to decide
    Then the answer rests on the definition in force without the drafted change

  Scenario: An agreed change waits for the board's approval
    Given the Management Team has agreed a change to the reserved and delegated decision rights by consensus
    And the board has not approved the change
    When the change is to be put in force
    Then the change is not in force
    And the definition in force stands until the board approves the change

  Scenario: The business model is decided by Management Team consensus
    Given a change to Durion's business model is proposed
    When it is asked who may decide the change
    Then the answer is the Management Team, by consensus, in Strategy
    And the change does not need the board's approval as a reserved matter

  Scenario: The definition takes no reserved decision
    Given a matter is reserved to the Management Team
    When the definition is read for that matter
    Then the matter is decided where the reserved decision sits
    And reading the definition decides nothing about the matter
