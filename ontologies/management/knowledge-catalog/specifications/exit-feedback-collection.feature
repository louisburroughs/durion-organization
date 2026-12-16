# id: mgmt:catalog/specification/exit-feedback-collection
# status: accepted
# version: 1.0.0
# steward: mgmt:role/reward-and-retention-specialist
# capability: mgmt:capability/exit-feedback-collection
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/knowledge-graph/graph.yaml (description, mode reason and edges of the capability),
#          ontologies/management/domain-models/domain-map.md (Human Resources: "Personal data stays inside this
#          domain"; Organizational well-being: aggregate signals, never individual data),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/voluntary-separation stage 6;
#          mgmt:journey/engagement-and-retention-review stage 2),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 4; mgmt4-047)
# rules: mgmt:catalog/policy/people-risk-reported-in-aggregate-only (P-15, applied by mgmt4-047); the other
#        recorded statements are listed in capabilities/exit-feedback-collection.md
# Not covered, because undecided: whether a person who declines is asked again; the limits AI works
# within; a termination, a collective separation or a death; levels of aggregation other than the P-15
# threshold; feedback that holds a complaint; how long the feedback is kept.
# See Open questions in capabilities/exit-feedback-collection.md.
Feature: Exit feedback collection

  Scenario: The reasons a person gives for leaving are gathered and feed retention work
    Given a member's resignation or retirement has been passed on to Employment & separation
    And the departure has been signalled from offboarding
    When the person is asked why they are leaving and gives their reasons
    Then the reasons the person gave are recorded in Talent retention
    And the reasons are available to retention work

  Scenario: Only the reasons a person gives are recorded
    Given a departure has been signalled from offboarding
    When the exit feedback of the person is recorded
    Then the record holds the reasons the person gave
    And no reason is recorded that the person did not give

  @proposed
  Scenario: A person who prefers to talk has a person to talk to
    Given a departure has been signalled from offboarding
    When the person leaving prefers to talk to a person
    Then a person in Human Resources is available to take the reasons in conversation
    And the reasons the person gave are recorded in Talent retention

  Scenario: Exit feedback reaches well-being as an aggregate signal
    Given exit feedback has been recorded in Talent retention
    When the feedback is passed to Organizational well-being as an engagement signal
    Then the Well-being and safety coordinator receives it in aggregate
    And what one person said does not leave Human Resources

  Scenario: Exit feedback is voluntary
    Given a departure has been signalled from offboarding
    When the person is asked for exit feedback and declines
    Then nothing is recorded as the person's reasons
    And the departure goes on as before

  Scenario: Exit feedback is asked before access is recovered
    Given a departure has been signalled from offboarding
    When the person's access is to be recovered
    Then the person has already been asked for exit feedback

  Scenario: Teams receive exit feedback in aggregate only
    Given exit feedback has been recorded in Talent retention
    When a team, the leaver's own team included, asks to learn from departures
    Then the team receives an aggregate only
    And nothing the team receives is what one person said

  Scenario: No exit feedback is asked for without a departure
    Given no departure of the person has been signalled from offboarding
    When exit feedback is asked for about the person
    Then the person is not asked for reasons for leaving

  Scenario: Exit feedback from fewer than 5 leavers is merged or withheld
    Given exit feedback has been recorded for fewer than 5 people in a period
    When the feedback is to be passed on as an aggregate signal
    Then it is merged across periods or teams until the group reaches 5
    And if the group cannot reach 5 it is withheld and the reason is sent to Enterprise risk
    And nothing passed on points to one person
