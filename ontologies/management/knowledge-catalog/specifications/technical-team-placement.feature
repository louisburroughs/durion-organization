# id: mgmt:catalog/specification/technical-team-placement
# status: accepted
# version: 1.0.0
# steward: mgmt:role/people-and-pay-framework-steward
# capability: mgmt:capability/technical-team-placement
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Human Resources; Talent acquisition, Talent retention),
#          ontologies/management/domain-models/context-map.md (Technical Team and Talent acquisition),
#          ontologies/management/domain-models/journey-map.md (Placing a person in the Technical Team),
#          ontologies/management/knowledge-graph/graph.yaml (candidate mode and roles),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 8, Human Resources 9),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 7),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 1),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L1),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L2)
# rules: mgmt:catalog/invariant/only-management-ends-employment, mgmt:catalog/policy/published-roles-and-base-pay
# Not covered, because undecided: who proposes a developing employee and with whose consent; what the placement changes in the
# employment record, the agreement and pay; a placement that is withdrawn; whether a placement may be
# decided before the person is employed. See Open questions in capabilities/technical-team-placement.md.
# The third scenario rests on the capability's candidate mode (AI-assisted), which is not agreed.
Feature: Technical Team placement

  Scenario: A new hire is placed in the Technical Team
    Given a person has been taken on as an employee of Durion
    And the person is to be developed through the Technical Team
    When the People and pay framework steward decides the placement
    Then the person is placed in the Technical Team as a new hire
    And the placed person is passed to the Technical Team for onboarding

  Scenario: A developing employee is placed in the Technical Team and stays an employee
    Given an existing employee of Durion is to be developed through the Technical Team
    When the People and pay framework steward decides the placement
    Then the person is placed in the Technical Team as a developing employee
    And the person remains an employee of Durion
    And the placed person is passed to the Technical Team for onboarding

  @proposed
  Scenario: Prepared options place nobody
    Given options for a placement have been prepared
    And no role holder has decided the placement
    When the placement is asked about
    Then nobody is placed in the Technical Team
    And nothing is passed to the Technical Team

  Scenario: A placement is passed on for the employment record to be updated
    Given a person has been placed in the Technical Team
    When the placement is recorded
    Then the placement is passed to Employment & separation
    And the employment record stays inside the Human Resources domain

  Scenario: A placement decides no pay
    Given a person has been placed in the Technical Team
    When the placement is recorded
    Then the person's base pay is the published rate for the published role the person holds
    And no pay and reward decision is made by the placement

  Scenario: A placed person needs no further selection by the Technical Team
    Given a person has been placed in the Technical Team
    When the placed person is passed to the Technical Team
    Then the person is not put through the Technical Team's own selection
    And the Technical Team admits the person by consensus, as admission to the team
    And admission carries no comparison

  Scenario: A declined placement returns for a new decision
    Given a person has been placed in the Technical Team by a role holder's decision
    When the Technical Team declines to admit the person
    Then the placement returns to Technical Team placement as an uncompleted placement
    And the People and pay framework steward decides again: another placement, or the person stays where they are
    And the person's employment is unchanged
    And the Technical Team's decline is recorded with a team-level reason and no comparison of people
    And the decline reaches Technical Team placement from the Technical Team's placed person admission
    And no applicant record is created
    And the person is not put on a Technical Team journey
    And the person is not marked unfit

  Scenario: A further placement into the same team is a new admission
    Given the Technical Team has declined a placement of a person
    When a further placement of the person into the same team is asked for
    Then the Technical Team admits or declines by a new consensus, not as an appeal

  Scenario: The same person is not put to the same team again without a stated change
    Given the Technical Team has declined a placement of a person
    And the Technical Team's record states whether it would consider another ask and what would have to change
    When a further placement of the person into the same team is asked for without stating what has changed against that record
    Then the person is not put to the Technical Team again
    And the People and pay framework steward may place the person in another team or leave the person where they are

  Scenario: A further ask that states what has changed goes to a new admission
    Given the Technical Team has declined a placement of a person
    When a further placement of the person into the same team is asked for and states what has changed against the Technical Team's record
    Then the person is put to the Technical Team for a new admission consensus
    And no count of earlier declines is kept or applied
    And any limit or waiting period is the Technical Team's policy content

  Scenario: A hire the Technical Team selected itself skips placement
    Given the Technical Team has selected a person through its own hiring
    When the selected person reaches new-hire intake
    Then the person is taken on by the same route as a Product Team's hire
    And no placement is made for the person

  Scenario: Only role-changing outcomes come back by name
    Given the Technical Team has assessed a placed person
    When the outcome of the assessment changes the person's role
    Then the outcome reaches Human Resources by name
    And the Technical Team's assessments, plans and findings stay with that team
