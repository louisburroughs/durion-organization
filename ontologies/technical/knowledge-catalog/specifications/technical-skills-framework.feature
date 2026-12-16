# id: tech:catalog/specification/technical-skills-framework
# status: accepted
# version: 1.0.0
# steward: tech:role/capability-assessor
# capability: tech:capability/technical-skills-framework
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/knowledge-graph/graph.yaml (the capability's description, mode and relations),
#          ontologies/technical/domain-models/journey-map.md (Keeping the technical skills framework current),
#          ontologies/management/domain-models/journey-map.md (Defining and publishing roles and base pay, stage 2),
#          ontologies/management/domain-models/domain-map.md (Decisions from review, "How are roles and base pay set?"),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 12),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 2)
# rules: mgmt:catalog/policy/published-roles-and-base-pay
# The approval in these scenarios rests on the capability's candidate mode (AI-led and human-approved).
# Not covered, because undecided: whether the Management Team must agree the framework; whether the team's consensus is needed before a
# revision stands; whether the definition of role competencies starts a revision of the framework; what the
# framework holds; what happens to assessments, plans and criteria resting on an earlier version.
# See Open questions in capabilities/technical-skills-framework.md.
Feature: Technical skills framework

  @proposed
  Scenario: Revised skills and levels stand once they are approved
    Given skill and level descriptions have been drafted or revised
    When the Capability assessor approves them
    Then they are the technical skills framework
    And capability assessments, development plans and advancement criteria are measured against them

  @proposed
  Scenario: A drafted revision does not stand until it is approved
    Given a technical skills framework has been approved
    And a revision of it has been drafted
    And the Capability assessor has not approved the revision
    When the framework is read
    Then the framework is given as it was last approved
    And the draft is not given as the framework

  Scenario: A revision that does not fit the published role competencies is not approved
    Given the Management Team has published the competencies of each role in Talent acquisition
    And a drafted revision of the technical skills framework does not fit them
    When the revision is to be approved
    Then the revision is not approved
    And the framework stays as it was last approved
    And the published role competencies are unchanged

  Scenario: The approved framework can be read when role competencies are defined
    Given a technical skills framework has been approved
    When the competencies of a technical role are defined
    Then the People and pay framework steward can read the approved skills and levels
    And reading them changes nothing in the framework

  Scenario: The framework describes skills and levels and never a person
    Given a technical skills framework has been approved
    When it is read
    Then it states technical skills and levels
    And it names no person
    And it assesses, advances and selects nobody

  Scenario: The framework sets no role and no base pay
    Given a technical skills framework has been approved
    When the roles and their base pay are determined
    Then the Management Team determines them
    And the framework determines no role a person is hired into and no base pay rate
