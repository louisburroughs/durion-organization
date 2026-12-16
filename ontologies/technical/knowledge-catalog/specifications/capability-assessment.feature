# id: tech:catalog/specification/capability-assessment
# status: accepted
# version: 1.0.0
# steward: tech:role/capability-assessor
# capability: tech:capability/capability-assessment
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Talent Development),
#          ontologies/technical/domain-models/journey-map.md (Onboarding and assessing a new hire placed in
#          the Technical Team, stages 4 and 5), tech:catalog/contract/new-hire-onboarding (guarantee 5),
#          tech:catalog/contract/technical-skills-framework (guarantees 1 and 2),
#          graph mode and mode reason of tech:capability/capability-assessment (candidate),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 5 and 8),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 18),
#          open-register/FINAL-SET.md (bss-061: assessments are held in Onboarding & capability assessment)
# rules: mgmt:catalog/invariant/only-management-ends-employment, mgmt:catalog/policy/published-roles-and-base-pay
# Not covered, because undecided: what an assessment consists of; a person who disagrees with the
# assessment; an assessment that finds the person does not fit the team; a framework revised while an
# assessment rests on it; a person who leaves before the assessment; when a periodic assessment is due;
# who other than the Technical Team may read the assessment, and for how long it is kept.
# See Open questions in capabilities/capability-assessment.md.
Feature: Capability assessment

  Scenario: An onboarded person is assessed against the approved technical skills framework
    Given a person placed in the Technical Team has been onboarded and passed on to capability assessment
    And a technical skills framework has been approved
    When the Capability assessor assesses the person
    Then the assessment states what the person can already do and where the person needs to grow
    And the assessment is measured against the approved technical skills framework

  Scenario: No assessment is measured against a framework that is not approved
    Given a person placed in the Technical Team has been onboarded
    And no technical skills framework has been approved
    When an assessment of the person is asked for
    Then no assessment is recorded for the person
    And no draft of the framework is used in the framework's place

  @proposed
  Scenario: Prepared evidence is not an assessment until the Capability assessor has judged it
    Given an AI agent has prepared exercises and summarised evidence about the person's work
    And the Capability assessor has not yet made a judgement
    When the person's assessment is asked for
    Then the prepared evidence is not given as the person's assessment

  Scenario: An assessment passes on to mentor matching and development planning
    Given the Capability assessor has assessed an onboarded person
    When the assessment is recorded
    Then the assessment passes on to mentor matching, where a mentor is matched from it
    And the assessment passes on to development planning, where the person and the matched mentor agree the plan

  Scenario: An assessment stays in the Technical Team's own record
    Given the Capability assessor has assessed a person placed in the Technical Team
    When the assessment is recorded
    Then the assessment is kept in the Technical Team's own record
    And nothing from the assessment is reported to the Management Team

  Scenario: Consent is recorded and the assessment is kept in the team's restricted store
    Given a person placed in the Technical Team is to be assessed
    When the Technical Team records the person's consent and the Capability assessor assesses the person
    Then the assessment's personal data is kept in the Technical Team's own restricted store under the retention schedule
    And its sensitivity follows Business Support's data classification

  Scenario: No assessment is recorded without the person's consent
    Given a person placed in the Technical Team is to be assessed
    And the person's consent has not been recorded
    When the assessment is to be recorded
    Then no assessment is recorded for the person

  Scenario: A privacy referral does not stop the assessment
    Given an assessment of a person placed in the Technical Team is under way
    When a privacy question about it is referred to Privacy & data protection
    Then the assessment goes on while the referral runs alongside it

  Scenario: An assessment leaves employment, role and base pay as the Management Team set them
    Given the Capability assessor has assessed a person placed in the Technical Team
    When the assessment is recorded
    Then the person's employment and placement remain as the Management Team set them
    And the person's published role and base pay are unchanged
