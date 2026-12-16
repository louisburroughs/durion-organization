# id: mgmt:catalog/specification/member-resignation-intake
# status: accepted
# version: 1.0.0
# steward: mgmt:role/management-membership-steward
# capability: mgmt:capability/member-resignation-intake
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/knowledge-graph/graph.yaml (the capability's description, mode reason and relations),
#          ontologies/management/domain-models/domain-map.md (Team Management, Membership & hiring; Decisions from review,
#          "Where is a team member's resignation handled?"),
#          ontologies/management/domain-models/context-map.md (Membership & hiring to Employment & separation),
#          ontologies/management/domain-models/journey-map.md (voluntary-separation stages 1 and 2;
#          mgmt-member-departure-handover stages 1 and 2),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 2)
# rules: mgmt:catalog/invariant/only-management-ends-employment
# Not covered, because undecided: what a resignation holds beyond the fact; a withdrawn resignation; any time
# within which it is passed on; who takes it when the role holder is the one resigning; how a founder-role resignation
# reaches Governance; when and by whom the rest of the team is told. No law on resignation is stated: it is not in the RAG.
# See Open questions in capabilities/member-resignation-intake.md.
Feature: Member resignation intake
  Receiving a Management Team member's resignation and passing it to Employment & separation,
  where the employment side is handled.

  Scenario: A member's resignation is received in the team and passed on for the employment side
    Given a Management Team member has told the team that the member is resigning
    When the Management Team membership steward receives the resignation
    Then the resignation is passed to Employment & separation for the employment side
    And the team's side of the resignation stays with the team

  Scenario: Receiving a resignation ends nothing of the employment
    Given a Management Team member's resignation has been received in the team
    When the resignation is passed on
    Then nothing of the member's employment is ended, settled or changed in Membership & hiring
    And the member is still an employee of Durion until Employment & separation has handled the employment side

  Scenario: The resigning member's responsibilities are taken up in the team
    Given a Management Team member's resignation has been received in the team
    When the resignation is passed on
    Then the Management Team responsibilities steward is told that the member's responsibilities need reallocating
    And nothing more about the resignation is passed to Responsibilities & TMLUs

  Scenario: A team's removal of a member is not a resignation
    Given the Management Team has removed a member from the team
    And the member has not resigned
    When a resignation is to be passed to Employment & separation
    Then nothing is passed on as a resignation
    And the person is still an employee of Durion

  Scenario: A retirement follows the resignation route
    Given a Management Team member has told the team that the member is retiring
    When the Management Team membership steward receives the retirement
    Then it is passed to Employment & separation as a resignation is
    And the Management Team responsibilities steward is told that the member's responsibilities need reallocating

  Scenario: A C-suite member's resignation starts in the team
    Given a Management Team member who holds a C-suite role has told the team that the member is resigning
    When the Management Team membership steward receives the resignation
    Then the resignation is passed to Employment & separation for the employment side
    And the member's responsibilities are taken up in the team

  Scenario: A founder role's resignation also goes to the board through Governance
    Given the Management Team member who resigns holds the CEO or the CTO founder role
    When the resignation has been received in the team and passed on
    Then the resignation is taken to the board in Governance, and the board sets the C-level roles
    And the intake in the team does not take it to the board itself
