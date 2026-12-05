# id: mgmt:catalog/specification/reserved-authority-definition
# status: draft
# steward: TBD
# capability: mgmt:capability/reserved-authority-definition
# sources: ontologies/management/domain-models/domain-map.md (Scope; Governance),
#          ontologies/product-team/domain-models/context-map.md (design rule 4, Reserved decisions are explicit),
#          ontologies/management/domain-models/journey-map.md (Revising an operating rule),
#          mgmt:rag/organizational-operating-model (Product Teams; Corporate governance)
# rules: mgmt:catalog/invariant/only-management-ends-employment,
#        mgmt:catalog/policy/venture-authorization-reserved-to-the-management-team,
#        mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team,
#        mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team,
#        mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance
# Not covered, because undecided: who agrees the definition; which list is the definition; who may change the
# business model; whether the residual rule holds for teams other than Product Teams.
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

  Scenario: A drafted change to the definition is not in force until it is agreed
    Given the Governance rules steward has drafted a change to the reserved and delegated decision rights
    And the change has not been agreed
    When a team asks whether a matter is its own to decide
    Then the answer rests on the definition in force without the drafted change

  Scenario: The definition takes no reserved decision
    Given a matter is reserved to the Management Team
    When the definition is read for that matter
    Then the matter is decided where the reserved decision sits
    And reading the definition decides nothing about the matter
