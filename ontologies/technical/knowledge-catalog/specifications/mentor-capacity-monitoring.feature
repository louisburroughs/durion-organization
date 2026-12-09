# id: tech:catalog/specification/mentor-capacity-monitoring
# status: draft
# steward: TBD
# capability: tech:capability/mentor-capacity-monitoring
# sources: ontologies/technical/domain-models/domain-map.md (Talent Development),
#          ontologies/technical/domain-models/journey-map.md (Keeping enough experienced mentors;
#          Hiring a Technical Team member, stage 1),
#          ontologies/management/domain-models/domain-map.md (Decisions from review, 5 December 2026),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 6),
#          ontologies/management/domain-models/decisions-steward-survey.md (Team Management 7)
# rules: none in a catalog (see the entry, Rules it depends on)
# Not covered, because undecided: what counts as enough experienced mentors and when a shortfall persists
# (the team sets both; every scenario assumes the measure has been set and says nothing about its value);
# mentor load and availability that are missing or out of date; when the comparison is made; what closes or withdraws a raised shortfall; what a
# shortfall means for a placement by the Management Team.
# See Open questions in capabilities/mentor-capacity-monitoring.md.
Feature: Mentor capacity monitoring

  Scenario: A mentor shortfall is raised to where the staffing need is worked out
    Given what counts as enough experienced mentors has been set for the Technical Team
    And the Mentors' load and availability are noted
    And the people the team is developing are known
    When mentor capacity is compared with the people in development
    And the comparison shows fewer experienced mentors than enough
    Then a mentor shortfall is raised to the Membership coordinator
    And the Talent pathway steward is told of the shortfall
    And the shortfall names no member

  Scenario: Nothing is raised when the team has enough experienced mentors
    Given what counts as enough experienced mentors has been set for the Technical Team
    And the Mentors' load and availability are noted
    And the people the team is developing are known
    When mentor capacity is compared with the people in development
    And the comparison shows enough experienced mentors
    Then no mentor shortfall is raised
    And the Talent pathway steward can see that the team has enough experienced mentors

  Scenario: A shortfall is raised without a separate confirmation
    Given what counts as enough experienced mentors has been set for the Technical Team
    And the comparison shows fewer experienced mentors than enough
    When the shortfall is raised
    Then it reaches Membership & hiring in that one act
    And no role approves or confirms the shortfall before it reaches Membership & hiring

  Scenario: A raised shortfall feeds the staffing need and decides nothing
    Given a mentor shortfall has been raised to the Membership coordinator
    When the Technical Team works out its staffing need
    Then the shortfall is one of the things the staffing need is worked out from
    And no staffing need is stated by the shortfall alone
    And no vacancy is opened on the shortfall alone
    And the team's own budget check and its consensus to open a vacancy still come before any vacancy

  Scenario: A persistent shortfall is stated and passed on for reporting
    Given the Technical Team has set when a mentor shortfall counts as persistent
    And a mentor shortfall has been raised
    When mentor capacity is compared again and the shortfall persists against the team's measure
    Then it is stated that the shortfall persists
    And the statement passes to Advancement and transfer reporting for the Management Team
    And the shortfall is not escalated to the Management Team on that statement alone
