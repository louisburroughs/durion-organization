# id: mgmt:catalog/specification/role-competency-definition
# status: accepted
# version: 1.0.0
# steward: mgmt:role/people-and-pay-framework-steward
# capability: mgmt:capability/role-competency-definition
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/knowledge-graph/graph.yaml (the capability's description, mode and relations),
#          ontologies/management/domain-models/journey-map.md (Defining and publishing roles and base pay;
#          Adding a role a team needs),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 12)
# rules: mgmt:catalog/policy/published-roles-and-base-pay, pt:catalog/policy/team-selects-its-own-members
# The approval in these scenarios rests on the capability's candidate mode (AI-led and human-approved).
# Not covered, because undecided: how fast a team's request is answered and how its need is matched against
# existing roles; whether a role description or screening criteria must stay within the competencies; a
# change of competencies while a vacancy is open.
# See Open questions in capabilities/role-competency-definition.md.
Feature: Role competency definition

  Scenario: The competencies a role requires stand once they are approved
    Given workforce planning has identified a role the company needs
    And the competencies the role requires have been drafted
    When the People and pay framework steward approves them
    Then the role has a competency definition
    And the competencies are part of the role frameworks teams hire within

  @proposed
  Scenario: Drafted competencies do not stand until they are approved
    Given the competencies for a role have been drafted
    And the People and pay framework steward has not approved them
    When a team reads the role frameworks
    Then the draft is not shown as the competencies of the role

  Scenario: Competencies describe the role and never a person
    Given a published role
    When its competencies are defined
    Then they state what the role requires
    And they name no person
    And they select, reject and assess nobody

  Scenario: A team can read what a published role requires
    Given a role is published on the company intranet
    And its competencies have been approved
    When a team reads the role frameworks to hire for that role
    Then the team can see the competencies the role requires

  Scenario: Competencies are published with the role
    Given a role's competencies have not been approved
    When the role is to be published
    Then the role is not published without its competencies

  Scenario: The skills framework must fit the competencies
    Given the Technical Team maintains a technical skills framework
    When competencies are defined for a role
    Then the skills framework is read
    And the skills framework must fit the competencies

  Scenario: A team's request for a role is decided by the Management Team
    Given a team needs a role that is not in the published frameworks
    When the team requests the role
    Then the request is put to the Management Team
    And no role is defined on the request alone
