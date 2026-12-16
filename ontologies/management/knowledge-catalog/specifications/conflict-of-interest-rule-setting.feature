# id: mgmt:catalog/specification/conflict-of-interest-rule-setting
# status: accepted
# version: 1.0.0
# steward: mgmt:role/governance-rules-steward
# capability: mgmt:capability/conflict-of-interest-rule-setting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Decisions from review, code of conduct and
#          conflict-of-interest rule), ontologies/management/domain-models/context-map.md (Governance and the
#          other teams), ontologies/management/domain-models/journey-map.md (Revising an operating rule),
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1 and 3;
#          Team Management 9 and 10), ontologies/product-team/domain-models/decisions-steward-survey.md
#          (Management other 18; Finance 2),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-27, P-40)
# rules: mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance
# Not covered, because undecided: whether the rule reaches a board nominee; a change while a decision is
# under way; whether interests are declared ahead of a matter.
# See Open questions in capabilities/conflict-of-interest-rule-setting.md.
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
    And only a disputed stake goes to Governance's intake, or to complaint intake in Employment & separation when the person works in Governance

  Scenario: The rule says declare and stand aside, and a shared stake goes ahead
    Given a conflict-of-interest rule is in force
    When the rule is read
    Then it says that a member with a stake particular to that member declares it and stands aside
    And it says that a decision every decider shares in goes ahead with every stake declared
    And it says that anyone may raise a stake and the handling is recorded only if the stake is disputed

  Scenario: A change to the rule is decided by the Management Team's consensus
    Given the Governance rules steward has drafted a change to the conflict-of-interest rule
    When the Management Team decides the change by consensus
    Then the change may be brought into force without the board's approval

  Scenario: Applying the rule to a case is the deciding team's
    Given a team is about to take a deadlock decision or open an investigation
    When it is asked whether a person has a conflict of interest in the matter
    Then the deciding team applies the check under the rule
    And this capability makes no finding about the person

  # open-register-3/FINAL-SET.md (P-27)
  Scenario: A member's own TMLU is a stake, and the member stays a party
    Given a conflict-of-interest rule is in force
    When the rule is read for a team deciding on a member's own TMLU
    Then it says that the member declares the stake and may give facts and views
    And it says that the member does not count when the team consents on its side
    And it says that the member still agrees or declines as a party to the TMLU

  # open-register-3/FINAL-SET.md (P-40)
  Scenario: Standing aside means facts when asked, then leaving
    Given a conflict-of-interest rule is in force
    When the rule is read for a member who stands aside from a decision
    Then it says that the member may give facts when asked
    And it says that the member then leaves the discussion and takes no part in consensus
    And it says that the record notes in one line that and why the member stood aside
