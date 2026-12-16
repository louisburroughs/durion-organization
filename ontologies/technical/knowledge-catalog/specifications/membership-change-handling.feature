# id: tech:catalog/specification/membership-change-handling
# status: accepted
# version: 1.0.0
# steward: tech:role/membership-coordinator
# capability: tech:capability/membership-change-handling
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/domain-models/domain-map.md (Membership & hiring; Decisions from review,
#          "Where is a team member's resignation handled?" and "Who decides a transfer?"),
#          ontologies/technical/domain-models/context-map.md (Management Team, "A team member's resignation,
#          passed on for the employment side"), ontologies/technical/domain-models/journey-map.md
#          (member-resignation; membership-adjustment-after-transfer),
#          ontologies/management/domain-models/journey-map.md (employee-transfer-between-teams, stages 1 to 5),
#          ontologies/technical/knowledge-graph/graph.yaml (relations and contributing roles of the capability),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 6),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 10)
# rules: mgmt:catalog/invariant/only-management-ends-employment,
#        tech:catalog/policy/transfer-needs-selection-by-the-receiving-team
# Not covered, because undecided: a withdrawn resignation; a departure other than by resignation or selection;
# how the move date is agreed and whether the team can delay a move; a person coming into the team; what a
# resignation passed on holds; any time limit.
# See Open questions in capabilities/membership-change-handling.md.
Feature: Membership change handling
  Receiving a member's resignation and passing it to Employment & separation, and adjusting the Technical Team's membership when a member leaves or is selected by another team.

  Scenario: A member's resignation is received in the team and passed on for the employment side
    Given a Technical Team member has told the team that the member is resigning
    When the Membership coordinator receives the resignation
    Then the resignation is passed to Employment & separation for the employment side
    And the TMLU steward is told that the member is leaving, so that the member's responsibilities can be reallocated

  Scenario: The team does not handle the employment side of a resignation
    Given a Technical Team member's resignation has been received in the team
    When the resignation has been passed to Employment & separation
    Then the member's employment is ended by nothing the team does
    And the ending of the employment, final pay and benefits remain to be handled in the Management Team

  Scenario: A member selected by another team leaves the Technical Team's membership
    Given a Technical Team member was made available for selection
    And a Product Team or the Business Support Team has selected the member
    And the hand-over for the move has been made
    When the Membership coordinator adjusts the team's membership for the move
    Then the member is no longer a member of the Technical Team
    And the TMLU steward is told that the member is leaving, so that the member's responsibilities can be reallocated
    And the member's role, pay, employment record and access are changed by nothing the team does

  Scenario: The membership is not adjusted before the hand-over is made
    Given another team has selected a Technical Team member
    And the hand-over for the move has not been made, or has stopped
    When the team's membership is to be adjusted for the move
    Then the membership is unchanged
    And the member remains a member of the Technical Team

  Scenario: The membership does not change for a member who is only available for selection
    Given a Technical Team member is available for selection
    And no Product Team and not the Business Support Team has selected the member
    When an adjustment of the team's membership for a transfer of the member is asked for
    Then the membership is not adjusted
    And the member remains a member of the Technical Team

  Scenario: A move the member withdraws before it takes effect leaves the membership unchanged
    Given a receiving team has selected a Technical Team member
    And the member withdraws from the move before it takes effect
    When an adjustment of the team's membership for the move is asked for
    Then the membership is not adjusted
    And the member remains a member of the Technical Team
