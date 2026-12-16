# id: mgmt:catalog/specification/engagement-measurement
# status: accepted
# version: 1.0.0
# steward: mgmt:role/well-being-and-safety-coordinator
# capability: mgmt:capability/engagement-measurement
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/knowledge-graph/graph.yaml (description, mode reason and edges of the capability),
#          ontologies/management/domain-models/domain-map.md (Human Resources: "Personal data stays inside this
#          domain"; Organizational well-being: aggregate signals, never individual data),
#          ontologies/management/domain-models/context-map.md (Organizational well-being and Talent retention,
#          engagement signals, both ways),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/benefits-programme-renewal stage 1;
#          mgmt:journey/engagement-and-retention-review stage 1),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 17; mgmt4-047)
# rules: mgmt:catalog/policy/people-risk-reported-in-aggregate-only (P-15, applied by mgmt4-047); the other
#        recorded statements are listed in capabilities/engagement-measurement.md
# Not covered, because undecided: what the anonymous survey asks, of whom and how often;
# the privacy limits AI works within; levels of aggregation other than the P-15 threshold; a person who does
# not take part; a signal that holds a complaint; what a team learns about itself; how long answers are kept.
# See Open questions in capabilities/engagement-measurement.md.
Feature: Engagement measurement

  Scenario: Engagement signals are gathered and shared with retention
    Given engagement signals have been gathered across the workforce
    When the gathering ends
    Then the engagement signals are held in Organizational well-being
    And the engagement signals are shared with Talent retention

  @proposed
  Scenario: The results are reviewed by a person afterwards
    Given engagement signals have been gathered without a person present
    When the gathering ends
    Then the Well-being and safety coordinator reviews the results afterwards

  Scenario: The review of the benefits programme uses engagement signals in aggregate
    Given a benefits plan comes up for renewal
    And engagement signals have been gathered across the workforce
    When the current plans, their take-up and employee signals are reviewed
    Then benefits programme design receives the engagement signals in aggregate
    And nothing about one person is part of what it receives

  Scenario: What one person answered does not leave Human Resources
    Given engagement signals have been gathered across the workforce
    When what one person answered is asked for from outside Human Resources
    Then nothing about an individual is returned

  Scenario: Engagement signals come from anonymous surveys and are shared in aggregate only
    Given an engagement survey is run across the workforce
    When the answers are gathered
    Then no answer is tied to a person
    And Talent retention and benefits advisers receive the signals in aggregate only

  Scenario: Coaching patterns arrive only after a privacy check
    Given patterns from coaching are offered as engagement signals
    When they have not passed a privacy check
    Then they are not taken in

  Scenario: No engagement aggregate is reported for a group of fewer than 5 people
    Given engagement signals have been gathered
    And one group in the aggregate has fewer than 5 people
    When the signals are shared or read in aggregate
    Then no figure is given for that group alone
    And the group is merged with another group or withheld
    And the reason is sent to Enterprise risk
