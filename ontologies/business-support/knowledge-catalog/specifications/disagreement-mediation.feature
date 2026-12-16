# id: bss:catalog/specification/disagreement-mediation
# status: accepted
# version: 1.0.0
# steward: bss:role/mediator
# capability: bss:capability/disagreement-mediation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# Roles named here are roles from the graph, accepted in approval round 4a.
# The capability's label is "Conflict coaching"; its id keeps the earlier name.
# Written for pt:journey/member-removal, stage 1, where the team is a Product Team. The case of
# an unfulfilled TMLU commitment is one case of this capability (steward survey, Coaching &
# Advice 8); its scenarios come from the former specification of TMLU commitment conflict
# coaching. Who may ask, how a request arrives and closes, and what is told follow Coaching &
# Advice 2 to 4. Between teams and a complaint raised in coaching follow the Product Team's
# steward survey, Management 14. No scenario covers whether resolution must be attempted before
# a removal, what else is kept of an engagement, or a complaint of which law puts the employer
# on notice: all are open questions in the capability entry or belong to other capabilities.
Feature: Conflict coaching
  The people in a disagreement are coached, at their request, and advised on ways through it,
  so that they reach their own resolution.

  Scenario: People in a disagreement who ask are coached and reach their own resolution
    Given people in a disagreement within a team have asked for conflict coaching
    When the Conflict coach coaches them and advises them on ways through it
    Then any resolution is the people's own
    And the Conflict coach settles nothing for them

  Scenario: The Conflict coach is never a neutral go-between
    Given the Conflict coach is coaching people in a disagreement within a team
    When the Conflict coach is asked to carry proposals between them or to stand between them as a neutral party
    Then the Conflict coach declines
    And the people are coached and advised on ways to work it through themselves

  Scenario: The Conflict coach is no go-between between teams either
    Given people of two different teams are in a disagreement and have asked for conflict coaching
    When the Conflict coach is asked to carry proposals between the teams or to stand between them as a neutral party
    Then the Conflict coach declines
    And each person who asked is coached on ways to work it through

  Scenario: A complaint raised in conflict coaching is pointed to Human Resources
    Given a person in conflict coaching raises a complaint
    And no law puts the employer on notice of it
    When the Conflict coach answers
    Then the person is pointed to Human Resources, to take the complaint there themselves
    And the Conflict coach passes nothing of it on

  Scenario: Conflict coaching gives no approval of a removal and no opinion on it
    Given members who raised that a member should leave the team have been given conflict coaching
    When the team takes the removal to its own consensus decision
    Then the Conflict coach takes no part in the decision
    And no approval and no recommendation from Conflict coaching & advice is given

  Scenario: What is said in conflict coaching stays behind the confidentiality wall
    Given people in a disagreement have been given conflict coaching
    When somebody outside the engagement asks what was said
    Then nothing that was said is passed on
    And on escalation the Management Team learns only that conflict coaching took place

  Scenario: One member who asks alone is coached
    Given two members of a team are in a disagreement
    And only one of them has asked for conflict coaching
    When the request reaches Conflict coaching & advice through Service request intake
    Then the member who asked is coached
    And the member who did not ask is not coached

  Scenario: Whether the people settled is told to nobody
    Given people in a disagreement have been given conflict coaching
    When the team, or the Management Team on escalation, asks whether they settled
    Then whether they settled is not told
    And the people coached may tell their team themselves

  Scenario: Business Support reports when its help ends
    Given people in a disagreement have been given conflict coaching at their request
    When the conflict coaching ends
    Then Business Support reports that its help has ended, so that the record of the request closes
    And no outcome is reported

  Scenario: The people concerned with an unfulfilled TMLU commitment are coached and settle it themselves
    Given a team has found that a member's TMLU commitment is not being fulfilled
    And the people concerned have asked for conflict coaching
    When the Conflict coach coaches them and advises them on ways through it
    Then any settlement is the people's own
    And the Conflict coach does not say whether the commitment was fulfilled or what it should now be
    And a commitment is agreed only by the member and the team

  Scenario: Conflict coaching on a TMLU commitment is given without the TMLU record
    Given the people concerned with an unfulfilled TMLU commitment have been given conflict coaching
    When the matter is settled or left unsettled
    Then Business Support holds no TMLU record
    And any outcome is recorded by the team in its own TMLU records

  Scenario: An unsettled TMLU commitment goes to consensus facilitation, then escalation
    Given the people concerned have been given conflict coaching and the commitment stays unresolved
    When the team cannot settle it by consensus
    Then the team may ask for consensus facilitation, then escalate to the Management Team for a decision
    And no approval and no recommendation from Conflict coaching & advice is given
