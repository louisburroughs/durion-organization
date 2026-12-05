# id: mgmt:catalog/specification/workforce-planning
# status: draft
# steward: TBD
# capability: mgmt:capability/workforce-planning
# sources: ontologies/management/domain-models/domain-map.md (Human Resources; Talent acquisition;
#          Decisions from review, people strategy and workforce planning),
#          ontologies/management/domain-models/context-map.md (Product portfolio management to
#          Talent acquisition, team capacity needs),
#          ontologies/management/domain-models/journey-map.md (Setting the people strategy and
#          workforce plan, stages 4 to 6), ontologies/management/knowledge-graph/graph.yaml
# rules: mgmt:catalog/policy/hiring-within-corporate-procedures, mgmt:catalog/policy/published-roles-and-base-pay
# Not covered, because undecided: how the teams' staffing intentions are gathered; needs that do not
# fit the funding envelopes; a team's need that differs from the plan; a Management Team that does
# not reach consensus on the plan; identifying who is affected by collective measures.
# See Open questions in capabilities/workforce-planning.md.
Feature: Workforce planning

  Scenario: A workforce plan is drafted for the company as a whole
    Given the team capacity needs from the product portfolio plans are known
    And the funding envelopes are set
    When the workforce plan is drafted
    Then the plan states the numbers and kinds of roles the company as a whole will need
    And the plan names no person

  Scenario: A draft stands as the workforce plan to be agreed only when the accountable role approves it
    Given a workforce plan has been drafted
    When the People and pay framework steward approves the draft
    Then the draft is put to the Management Team for its agreement
    And a draft that is not approved is not put to the Management Team

  Scenario: The plan does not decide a team's hiring
    Given a workforce plan has been agreed by the Management Team
    When a team decides whether to hire a member
    Then the hiring decision remains the team's
    And the plan opens no vacancy and selects no person

  Scenario: An agreed plan is carried into the role frameworks and hiring procedures
    Given the Management Team has agreed the workforce plan
    And the plan calls for roles or hiring procedures to be set or revised
    When the plan is carried forward
    Then the changes it calls for are passed on as a reason to set or revise the role and pay frameworks and the hiring procedures
    And nothing is passed on from a plan the Management Team has not agreed

  Scenario: A plan that leads to collective measures is passed to Employment & separation
    Given the Management Team has agreed the workforce plan
    And the plan leads to collective measures
    When the plan is carried forward
    Then the part of the plan that leads to collective measures has passed to Employment & separation
    And what is passed on is of roles and numbers
