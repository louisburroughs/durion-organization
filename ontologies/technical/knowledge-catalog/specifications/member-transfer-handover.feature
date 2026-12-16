# id: tech:catalog/specification/member-transfer-handover
# status: accepted
# version: 1.0.0
# steward: tech:role/mentor
# capability: tech:capability/member-transfer-handover
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Talent Development; Decisions from review,
#          "Who decides a transfer?"),
#          ontologies/technical/domain-models/journey-map.md (Transferring a member to a Product Team;
#          Adjusting membership after a member is selected by another team),
#          ontologies/management/domain-models/journey-map.md (Moving an employee between teams, stage 1),
#          graph description and mode reason of tech:capability/member-transfer-handover (candidate),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 4 and 5),
#          open-register-2/confirm-apply/BOARD-ANSWERS.md (C-29) and ROUND-3-OUTCOME.md (Q-126),
#          open-register-3/FINAL-SET.md (tech3-029, tech3-037, tech3-044, A9),
#          open-register-4/FINAL-SET.md (tech4-071: a decline and an objection to part of the content)
# rules: tech:catalog/policy/transfer-needs-selection-by-the-receiving-team,
#        mgmt:catalog/invariant/only-management-ends-employment
# Not covered, because undecided: what the receiving team needs to know and may keep; a selection
# withdrawn before the hand-over; the order against the adjustment of the Technical Team's membership;
# the hand-over to the Business Support Team on its row (C50). The Management Team's row is decided
# (tech5-045, fifth open register): see the last scenario.
# See Open questions in capabilities/member-transfer-handover.md.
Feature: Member transfer handover

  Scenario: A selected member's skills and remaining development needs are handed over with the member
    Given a Product Team has selected a member of the Technical Team
    And the Capability assessor's summary of the member's assessed skills and remaining development needs is available
    When the Mentor hands the summary over to the receiving team with the member taking part
    Then the receiving team's Membership coordinator has what the team needs to know about the member's skills and remaining development needs
    And the member knows what the receiving team has been handed

  Scenario: Nothing is handed over about a member no receiving team has selected
    Given no Product Team and not the Business Support Team has selected a member
    When a hand-over about the member is asked for
    Then nothing about the member's skills or development needs is handed over
    And the member remains a member of the Technical Team

  @proposed
  Scenario: A drafted summary is not the hand-over
    Given a receiving team has selected a member
    And a hand-over summary has been drafted for the Mentor
    When the member has not taken part in the hand-over
    Then the receiving team is handed nothing about the member
    And the draft stays in the Technical Team

  Scenario: The hand-over leaves the member's employment and membership as they are
    Given a receiving team has selected a member
    When the Mentor hands the summary over to the receiving team with the member taking part
    Then the member's employment is not ended or changed by the hand-over
    And the adjustment of the Technical Team's membership is left to Membership change handling
    And the member's role, pay and employment record are left to the Management Team

  Scenario: No TMLU and no notice to the Management Team go with the hand-over
    Given a receiving team has selected a member
    When the Mentor hands the summary over to the receiving team with the member taking part
    Then the member's Technical Team TMLU record is not handed over and stays closed in the Technical Team
    And the receiving team negotiates its own TMLU with the member
    And the Management Team is told of the transfer only in Advancement and transfer reporting

  Scenario: A hand-over is made for every agreed move the member consents to
    Given a move of a member has been agreed that is not a selection by a running Product Team or the Business Support Team, such as a member exchange or a team rebuilt in Product portfolio management
    And the member consents to the move
    When the Mentor makes the hand-over with the member taking part
    Then the team the member joins is handed what it needs to know about the member's skills and remaining development needs
    And nothing is handed to any other team

  Scenario: Nothing is handed over for a move the member has not consented to
    Given a move of a member has been agreed
    When the member has not consented to the move
    Then nothing about the member's skills or development needs is handed over

  Scenario: A member who declines the move is not handed over and nothing is held against them
    Given a Product Team has selected a member of the Technical Team
    And the member has a readiness finding that has not lapsed
    When the member declines the move
    Then nothing about the member is handed over and no move takes place
    And the member stays in the Technical Team and the readiness finding stands until it lapses
    And the Talent pathway steward tells the selecting team only that the member has declined, with no reasons
    And the decline is not counted and nothing about it goes into the readiness record or to the Management Team

  Scenario: What the member still objects to is left out of the hand-over
    Given a receiving team has selected a member who consents to the move
    And the member, the Mentor and the Capability assessor have gone through the summary
    When the member still objects to part of the summary
    Then that part is left out of the hand-over
    And the member may add a short statement
    And the rest is handed over to the receiving team
    And whether the receiving team goes ahead without that part is its own decision about its selection, taken by its consensus

  Scenario: A member the Management Team selects through its own hiring is handed over the same way
    Given the Management Team has selected a member of the Technical Team through its own hiring, like any other candidate
    And the member consents to the move
    When the Mentor makes the hand-over with the member taking part
    Then the Management Team's Membership & hiring is handed what it needs to know about the member's skills and remaining development needs
    And if the member declines instead, the Management Team is told only that the member has declined, with no reasons
