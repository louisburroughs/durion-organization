# id: mgmt:catalog/specification/conflict-of-interest-rule-setting
# status: draft
# steward: TBD
# capability: mgmt:capability/conflict-of-interest-rule-setting
# sources: ontologies/management/domain-models/domain-map.md (Decisions from review, code of conduct and
#          conflict-of-interest rule), ontologies/management/domain-models/context-map.md (Governance and the
#          other teams), ontologies/management/domain-models/journey-map.md (Revising an operating rule)
# rules: mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance
# Not covered, because undecided: what the rule says; who decides it; whether it reaches decisions that are
# not consensus decisions; whether checking a person or a decision against the rule belongs here; a change
# while a decision is under way. See Open questions in capabilities/conflict-of-interest-rule-setting.md.
Feature: Conflict-of-interest rule setting

  Scenario: Every team receives the conflict-of-interest rule in force
    Given a conflict-of-interest rule is in force
    When a team's Consensus decisions & escalation asks for the rule
    Then the team receives the conflict-of-interest rule in force
    And it is the same rule for every team

  Scenario: A drafted change to the rule is not in force until it is decided
    Given the Governance rules steward has drafted a change to the conflict-of-interest rule
    And the change has not been decided
    When a team asks for the rule
    Then the team receives the rule in force without the drafted change

  Scenario: A team applies the rule and does not set it
    Given a team applies the conflict-of-interest rule in its consensus decisions
    When the team wants the rule to say something else
    Then the team's request is taken in Governance as a change need
    And the conflict-of-interest rule in force stands until a change is decided

  Scenario: Setting the rule handles nobody's personal stake
    Given a conflict-of-interest rule is in force
    When a member of a team has a personal stake in a matter the team is deciding
    Then the stake is handled in that team under the rule
    And nothing about the member or the stake passes to Governance through the rule
