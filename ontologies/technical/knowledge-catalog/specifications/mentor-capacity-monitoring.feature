# id: tech:catalog/specification/mentor-capacity-monitoring
# status: accepted
# version: 1.0.0
# steward: tech:role/talent-pathway-steward
# capability: tech:capability/mentor-capacity-monitoring
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Talent Development),
#          ontologies/technical/domain-models/journey-map.md (Keeping enough experienced mentors;
#          Hiring a Technical Team member, stage 1),
#          ontologies/management/domain-models/domain-map.md (Decisions from review, 5 December 2026),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 6),
#          ontologies/management/domain-models/decisions-steward-survey.md (Team Management 7),
#          open-register-3/FINAL-SET.md (P-81: a mentor within 4 weeks; no mentor guides more than 3;
#          persists if missed at two quarterly checks in a row; draft policy content),
#          open-register-4/BOARD-ANSWERS.md (P-30: when the 4 weeks start; P-31: experienced mentor;
#          P-32: person in development; draft policy content)
# rules: none in a catalog (see the entry, Rules it depends on)
# Not covered, because undecided: when noted mentor load and availability are out of date; when the
# comparison is made between quarterly checks; what closes or withdraws a raised shortfall; what a
# shortfall means for a placement by the Management Team.
# See Open questions in capabilities/mentor-capacity-monitoring.md.
Feature: Mentor capacity monitoring

  @proposed
  Scenario: A mentor shortfall is raised to where the staffing need is worked out
    Given what counts as enough experienced mentors has been set for the Technical Team
    And the Mentors' load and availability are noted
    And the people the team is developing are known
    When mentor capacity is compared with the people in development
    And the comparison shows fewer experienced mentors than enough
    Then a mentor shortfall is raised to the Membership coordinator
    And the Talent pathway steward is told of the shortfall
    And the shortfall names no member

  @proposed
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

  Scenario Outline: The measure of enough experienced mentors is applied
    Given the Mentors' load and availability are noted
    And the people the team is developing are known
    When <situation>
    Then the comparison shows a mentor shortfall

    Examples:
      | situation                                                            |
      | a developing member has had no mentor for more than 4 weeks          |
      | a mentor is guiding more than 3 developing members                   |

  Scenario Outline: The 4 weeks run from the day a person starts needing a mentor
    Given <person> has an agreed development plan that is not closed
    And the person has needed a mentor since <day>
    When 4 weeks have passed since that day and the person has no mentor
    Then the comparison shows a mentor shortfall

    Examples:
      | person                                                       | day                                                           |
      | a placed person or graduate after admission                  | the start of onboarding after admission                        |
      | a member working toward advancement or transfer              | the day a mentoring pairing ended with no replacement          |
      | a directly hired member of another team                      | the day a request for a mentor for that member was received    |

  Scenario: Only experienced mentors are counted
    Given a Technical Team member mentors a person in development
    When the member does not hold the Mentor role by the team's consensus, or has an open development plan of their own
    Then the member is not counted as an experienced mentor in the comparison

  Scenario: People whose development plan is closed are not counted as in development
    Given a member's development plan has been closed
    When mentor capacity is compared with the people in development
    Then the member is not counted as a person in development

  Scenario: A persistent shortfall is stated and passed on for reporting
    Given a mentor shortfall has been raised at a quarterly check
    When the measure is missed again at the next quarterly check
    Then it is stated that the shortfall persists
    And the statement passes to Advancement and transfer reporting for the Management Team
    And the shortfall is not escalated to the Management Team on that statement alone
