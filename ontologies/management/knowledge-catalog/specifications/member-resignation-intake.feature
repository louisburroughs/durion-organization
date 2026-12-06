# id: mgmt:catalog/specification/member-resignation-intake
# status: draft
# steward: TBD
# capability: mgmt:capability/member-resignation-intake
# sources: ontologies/management/knowledge-graph/graph.yaml (the capability's description, mode reason and relations),
#          ontologies/management/domain-models/domain-map.md (Team Management, Membership & hiring; Decisions from review,
#          "Where is a team member's resignation handled?"),
#          ontologies/management/domain-models/context-map.md (Membership & hiring to Employment & separation),
#          ontologies/management/domain-models/journey-map.md (voluntary-separation stages 1 and 2;
#          mgmt-member-departure-handover stages 1 and 2)
# rules: mgmt:catalog/invariant/only-management-ends-employment
# Not covered, because undecided: what a resignation holds beyond the fact; a retirement; a withdrawn resignation; any time
# within which it is passed on; who takes it when the role holder is the one resigning; a C-level executive's resignation;
# when and by whom the rest of the team is told. No law on resignation is stated: it is not in the RAG.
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
