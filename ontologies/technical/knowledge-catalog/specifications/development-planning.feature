# id: tech:catalog/specification/development-planning
# status: draft
# steward: TBD
# capability: tech:capability/development-planning
# sources: ontologies/technical/domain-models/context-map.md (Onboarding & capability assessment to
#          Mentoring & skill growth, "development plans"), ontologies/technical/domain-models/journey-map.md
#          (Onboarding and assessing a new hire placed in the Technical Team, stages 4 to 6),
#          tech:catalog/contract/capability-assessment (guarantee 4),
#          tech:catalog/contract/technical-skills-framework (guarantees 1 and 2),
#          graph mode and mode reason of tech:capability/development-planning (candidate)
# rules: mgmt:catalog/invariant/only-management-ends-employment, mgmt:catalog/policy/published-roles-and-base-pay
# Not covered, because undecided: which person holding the Mentor role agrees the first plan when no
# mentor is matched yet; whether the Capability assessor also approves; what happens when the person
# and the Mentor do not agree; how the plan and the first TMLU relate; what a plan holds; revising and
# closing a plan; what may be held about the person.
# See Open questions in capabilities/development-planning.md.
Feature: Development planning

  Scenario: A development plan is drafted from the person's assessment
    Given the Capability assessor has recorded an assessment of a person placed in the Technical Team
    And a technical skills framework has been approved
    When a development plan is drafted for the person
    Then the draft is drawn from the assessment and the approved technical skills framework
    And the draft is not yet the person's development plan

  Scenario: A drafted plan does not stand until it is agreed
    Given a development plan has been drafted for a person
    And the person or the Mentor has not agreed the draft
    When the person's development plan is asked for
    Then the draft is not given as the person's development plan
    And mentoring does not work from the draft

  Scenario: An agreed plan passes to mentoring
    Given a development plan has been drafted for a person
    And the person and the Mentor have agreed the draft
    When the plan is approved
    Then the plan is the person's development plan
    And the plan passes to Mentoring & skill growth for mentoring to work from

  Scenario: No plan is drafted without an assessment
    Given a person placed in the Technical Team has no recorded assessment
    When a development plan is asked for the person
    Then no plan is drafted for the person

  Scenario: A development plan leaves employment, role and base pay as the Management Team set them
    Given a person placed in the Technical Team has an agreed development plan
    When the plan is approved
    Then the person's employment and placement remain as the Management Team set them
    And the person's published role and base pay are unchanged
