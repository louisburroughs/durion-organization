# id: mgmt:catalog/specification/exit-feedback-collection
# status: draft
# steward: TBD
# capability: mgmt:capability/exit-feedback-collection
# sources: ontologies/management/knowledge-graph/graph.yaml (description, mode reason and edges of the capability),
#          ontologies/management/domain-models/domain-map.md (Human Resources: "Personal data stays inside this
#          domain"; Organizational well-being: aggregate signals, never individual data),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/voluntary-separation stage 6;
#          mgmt:journey/engagement-and-retention-review stage 2)
# rules: none in a catalog; the recorded statements are listed in capabilities/exit-feedback-collection.md
# Not covered, because undecided: a person who gives no reasons; when the person is asked (before or after
# access is removed); the limits AI works within; a termination, a collective separation or a death; how
# feedback is made aggregate when few people leave; what the leaver's own team learns; feedback that holds a
# complaint; how long the feedback is kept.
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

  Scenario: No exit feedback is asked for without a departure
    Given no departure of the person has been signalled from offboarding
    When exit feedback is asked for about the person
    Then the person is not asked for reasons for leaving
