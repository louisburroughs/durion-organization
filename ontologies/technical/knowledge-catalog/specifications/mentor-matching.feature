# id: tech:catalog/specification/mentor-matching
# status: draft
# steward: TBD
# capability: tech:capability/mentor-matching
# sources: ontologies/technical/domain-models/context-map.md (Onboarding & capability assessment to
#          Mentoring & skill growth, "development plans"), ontologies/technical/domain-models/journey-map.md
#          (Onboarding and assessing a new hire placed in the Technical Team, stages 5 and 6),
#          tech:catalog/contract/development-planning (guarantee 3),
#          tech:catalog/contract/mentor-capacity-monitoring (precondition 2),
#          graph mode and mode reason of tech:capability/mentor-matching (candidate)
# rules: mgmt:catalog/invariant/only-management-ends-employment
# Not covered, because undecided: what the person does when no experienced mentor is available; what
# makes a mentor experienced or suited; whether the Talent pathway steward's approval is needed beside
# the two acceptances; a pairing that ends or changes; a member a Product Team hired directly; whether a
# pairing touches the Mentor's TMLU.
# See Open questions in capabilities/mentor-matching.md.
Feature: Mentor matching

  Scenario: A person in development is paired with an experienced mentor suited to the development plan
    Given a person in development has an agreed development plan
    And an experienced mentor suited to the plan has availability
    When a pairing is proposed and the Mentor and the person accept it
    And the Talent pathway steward approves the pairing
    Then the person in development has a mentor
    And mentoring works from the person's development plan

  Scenario: A proposed pairing does not stand until the Mentor and the person have accepted it
    Given a pairing has been proposed for a person in development
    And the Mentor or the person has not accepted the pairing
    When it is asked whether the person has a mentor
    Then the person is not shown as having a mentor

  Scenario: No pairing is proposed without an agreed development plan
    Given a person placed in the Technical Team has no agreed development plan
    When a mentor is to be matched to the person
    Then no pairing is proposed for the person

  Scenario: Whether each person in development has a mentor is known
    Given a pairing has been accepted and approved for a person in development
    When mentor capacity is compared with the people in development
    Then the person is counted as having a mentor

  Scenario: A pairing leaves employment as the Management Team set it
    Given a pairing has been accepted and approved
    When mentoring starts
    Then the employment and placement of the person and of the Mentor remain as the Management Team set them
