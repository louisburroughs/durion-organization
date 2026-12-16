# id: tech:catalog/specification/development-planning
# status: accepted
# version: 1.0.0
# steward: tech:role/capability-assessor
# capability: tech:capability/development-planning
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/domain-models/context-map.md (Onboarding & capability assessment to
#          Mentoring & skill growth, "development plans"), ontologies/technical/domain-models/journey-map.md
#          (Onboarding and assessing a new hire placed in the Technical Team, stages 4 to 7),
#          tech:catalog/contract/capability-assessment (guarantee 4),
#          tech:catalog/contract/mentor-matching (guarantee 3),
#          tech:catalog/contract/technical-skills-framework (guarantees 1 and 2),
#          graph mode and mode reason of tech:capability/development-planning (candidate),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 5, 8 and 9),
#          open-register/FINAL-SET.md (tech-061: joining an experiment is a revision of the plan; bss-061)
# rules: mgmt:catalog/invariant/only-management-ends-employment, mgmt:catalog/policy/published-roles-and-base-pay
# Not covered, because undecided: what happens when the person and the Mentor do not agree; what a plan
# holds; closing a plan; who else may read it and for how long.
# See Open questions in capabilities/development-planning.md.
Feature: Development planning

  Scenario: A development plan is drafted from the person's assessment
    Given the Capability assessor has recorded an assessment of a person placed in the Technical Team
    And a technical skills framework has been approved
    And the person has a matched mentor
    When a development plan is drafted for the person
    Then the draft is drawn from the assessment and the approved technical skills framework
    And the draft is not yet the person's development plan

  Scenario: A drafted plan does not stand until it is agreed
    Given a development plan has been drafted for a person
    And the person or the matched Mentor has not agreed the draft
    When the person's development plan is asked for
    Then the draft is not given as the person's development plan
    And mentoring does not work from the draft

  Scenario: An agreed plan passes to mentoring and to the first TMLU
    Given a development plan has been drafted for a new member
    When the member and the matched Mentor agree the draft
    Then the plan is the member's development plan
    And no other role is asked to approve it
    And the plan passes to Mentoring & skill growth for mentoring to work from
    And the plan passes to Responsibilities & TMLUs, where the member and affected colleagues weigh its goals in negotiating the first TMLU

  Scenario: A revision is agreed the same way
    Given a person has an agreed development plan
    When a revision of the plan is drafted
    Then the revision stands only once the person and the matched Mentor have agreed it

  Scenario: Joining an experiment is a revision of the plan, agreed by the member and the Mentor
    Given a member has an agreed development plan
    And a Mentor has chosen an experiment for the member's learning
    When the member's joining of the experiment is drafted as a revision of the plan
    Then the joining stands only once the member and the matched Mentor have agreed it
    And the Technology researcher who owns the experiment agrees to host the member separately

  Scenario: No plan is drafted without an assessment
    Given a person placed in the Technical Team has no recorded assessment
    When a development plan is asked for the person
    Then no plan is drafted for the person

  Scenario: No plan is drafted before a mentor is matched
    Given a person placed in the Technical Team has a recorded assessment
    And no pairing with a Mentor stands for the person
    When a development plan is asked for the person
    Then no plan is drafted for the person

  Scenario: A development plan leaves employment, role and base pay as the Management Team set them
    Given a person placed in the Technical Team has an agreed development plan
    When the plan is agreed
    Then the person's employment and placement remain as the Management Team set them
    And the person's published role and base pay are unchanged
    And the plan stays in the Technical Team's own record and is not reported to the Management Team
