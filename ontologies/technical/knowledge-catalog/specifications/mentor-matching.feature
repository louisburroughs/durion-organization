# id: tech:catalog/specification/mentor-matching
# status: accepted
# version: 1.0.0
# steward: tech:role/talent-pathway-steward
# capability: tech:capability/mentor-matching
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/domain-models/context-map.md (Onboarding & capability assessment to
#          Mentoring & skill growth, "development plans"), ontologies/technical/domain-models/journey-map.md
#          (Onboarding and assessing a new hire placed in the Technical Team, stages 4 to 6),
#          tech:catalog/contract/capability-assessment (guarantee 4),
#          tech:catalog/contract/mentor-capacity-monitoring (precondition 2),
#          graph mode and mode reason of tech:capability/mentor-matching (candidate),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 8 and 10)
# rules: mgmt:catalog/invariant/only-management-ends-employment
# The order "assessment, then match, then plan" and the two acceptances as the only approval rest on
# Talent Development 8; the service to Product Teams rests on Talent Development 10.
# Not covered, because undecided: what the person does when no experienced mentor is available; what
# makes a mentor suited (who is experienced is set by P-31, open-register-4/BOARD-ANSWERS.md, draft); a pairing that ends or changes; whether a pairing touches the
# Mentor's TMLU. What a match for a member a Product Team hired directly is made from is decided
# (open-register/FINAL-SET.md, tech-060).
# See Open questions in capabilities/mentor-matching.md.
Feature: Mentor matching

  Scenario: A person in development is paired with an experienced mentor before the plan is drafted
    Given the Capability assessor has recorded an assessment of a person placed in the Technical Team
    And an experienced mentor suited to the person has availability
    When a pairing is proposed and the Mentor and the person accept it
    Then the person in development has a mentor
    And the person and the Mentor go on to agree the development plan
    And no other role is asked to approve the pairing

  Scenario: A proposed pairing does not stand until the Mentor and the person have accepted it
    Given a pairing has been proposed for a person in development
    And the Mentor or the person has not accepted the pairing
    When it is asked whether the person has a mentor
    Then the person is not shown as having a mentor

  Scenario: No pairing is proposed without an assessment
    Given a person placed in the Technical Team has no recorded assessment
    When a mentor is to be matched to the person
    Then no pairing is proposed for the person

  Scenario: Whether each person in development has a mentor is known
    Given a pairing has been accepted by the Mentor and the person in development
    When mentor capacity is compared with the people in development
    Then the person is counted as having a mentor

  Scenario: A pairing leaves employment as the Management Team set it
    Given a pairing has been accepted by the Mentor and the person in development
    When mentoring starts
    Then the employment and placement of the person and of the Mentor remain as the Management Team set them

  Scenario: A member a Product Team hired directly is matched only on that team's request
    Given a Product Team has hired a member directly
    When the Product Team has not asked for a Technical Team mentor for the member
    Then no pairing is proposed for the member
    And mentor matching is not a stage of the Product Team's own journey

  Scenario: A Product Team's request for a mentor is served
    Given a Product Team has asked for a Technical Team mentor for a member it hired directly
    And an experienced mentor has availability
    When a pairing is proposed and the Mentor and the member accept it
    Then the member has a Technical Team mentor
    And the member remains a member of the Product Team

  Scenario: A match for a member a Product Team hired directly is made from the request only
    Given a Product Team has asked for a Technical Team mentor for a member it hired directly
    And the request carries the member's role and responsibilities, what the team asks mentoring for, the team's availability and the member's own agreement
    When a pairing is proposed
    Then the pairing is made from the request only
    And no TMLU content and no Technical Team assessment is used
    And the member's own stated goals are used only if the member agrees
    And a capability assessment is run only with the member's agreement
