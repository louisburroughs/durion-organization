# id: bss:catalog/specification/tmlu-commitment-mediation
# status: draft
# steward: TBD
# capability: bss:capability/tmlu-commitment-mediation
# Roles named here are candidate roles from the graph; none is agreed.
# The capability's label is "TMLU commitment conflict coaching"; its id keeps the earlier name.
# Written for bss:journey/tmlu-commitment-dispute, stages 3 and 5, where the team is a Product Team.
# No scenario covers whether direct discussion and renegotiation are a condition, who the people
# concerned are and who must ask, what the hand-over from TMLU facilitation carries, when an
# engagement ends and whether its outcome may be told, whether conflict coaching must come before
# an escalation, a settlement that changes the commitment, or the other teams' journeys: all are
# open questions in the capability entry.
Feature: TMLU commitment conflict coaching
  The people concerned with an unfulfilled TMLU commitment are coached, at their request, and
  advised on ways through it, so that they settle it themselves.

  Scenario: The people concerned are coached and settle the matter themselves
    Given a team has found that a member's TMLU commitment is not being fulfilled
    And direct discussion and renegotiation have not settled it
    And the people concerned have asked for conflict coaching
    When the Conflict coach coaches them and advises them on ways through it
    Then any settlement is the people's own
    And the Conflict coach settles nothing for them

  Scenario: The Conflict coach is never a neutral go-between and decides nothing about the commitment
    Given the Conflict coach is coaching the people concerned with an unfulfilled TMLU commitment
    When the Conflict coach is asked to carry proposals between them, to say whether the commitment was fulfilled, or to say what the commitment should now be
    Then the Conflict coach declines
    And a commitment is agreed only by the member and the team

  Scenario: Conflict coaching is given without the TMLU record
    Given the people concerned with an unfulfilled TMLU commitment have been given conflict coaching
    When the matter is settled or left unsettled
    Then Business Support holds no TMLU record
    And any outcome is recorded by the team in its own TMLU records

  Scenario: What is said in conflict coaching stays behind the confidentiality wall
    Given the people concerned with an unfulfilled TMLU commitment have been given conflict coaching
    When somebody outside the engagement asks what was said
    Then nothing that was said is passed on
    And on escalation the Management Team learns only that conflict coaching took place

  Scenario: An unsettled commitment is the team's to escalate
    Given the people concerned have been given conflict coaching and the commitment stays unresolved
    When the team considers taking the matter to the Management Team
    Then the decision to escalate is the team's own
    And no approval and no recommendation from Conflict coaching & advice is given
