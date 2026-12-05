# id: mgmt:catalog/specification/code-of-conduct-stewardship
# status: draft
# steward: TBD
# capability: mgmt:capability/code-of-conduct-stewardship
# sources: ontologies/management/domain-models/domain-map.md (Decisions from review, code of conduct and
#          conflict-of-interest rule), ontologies/management/domain-models/context-map.md (Governance to
#          Employment & separation; Governance and the other teams),
#          ontologies/management/domain-models/journey-map.md (Revising an operating rule)
# rules: mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance
# Not covered, because undecided: what the code says; who decides it and whether the board approves it; what
# happens while no code is in force; a change during an investigation.
# See Open questions in capabilities/code-of-conduct-stewardship.md.
Feature: Code of conduct stewardship

  Scenario: Every team receives the code of conduct in force
    Given a code of conduct is in force
    When a team's Consensus decisions & escalation asks for the code of conduct
    Then the team receives the code of conduct in force
    And it is the same code for every team

  Scenario: Investigations measure conduct against the code Governance sets
    Given a code of conduct is in force
    When Employment & separation investigates a complaint
    Then the code it measures conduct against is the code of conduct in force
    And Governance decides nothing about the complaint

  Scenario: A drafted change to the code is not in force until it is decided
    Given the Governance rules steward has drafted a change to the code of conduct
    And the change has not been decided
    When a team asks for the code of conduct
    Then the team receives the code in force without the drafted change

  Scenario: A team that wants the code changed brings a change need to Governance
    Given a team applies the code of conduct
    When the team wants the code to say something else
    Then the team's request is taken in Governance as a change need
    And the code of conduct in force stands until a change is decided
