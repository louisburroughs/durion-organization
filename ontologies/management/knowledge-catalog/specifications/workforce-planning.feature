# id: mgmt:catalog/specification/workforce-planning
# status: accepted
# version: 1.0.0
# steward: mgmt:role/people-and-pay-framework-steward
# capability: mgmt:capability/workforce-planning
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Human Resources; Talent acquisition;
#          Decisions from review, people strategy and workforce planning),
#          ontologies/management/domain-models/context-map.md (Product portfolio management to
#          Talent acquisition, team capacity needs),
#          ontologies/management/domain-models/journey-map.md (Setting the people strategy and
#          workforce plan, stages 4 to 6), ontologies/management/knowledge-graph/graph.yaml,
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 3, 15)
# rules: mgmt:catalog/policy/hiring-within-corporate-procedures, mgmt:catalog/policy/published-roles-and-base-pay
# Not covered, because undecided: how the teams' staffing intentions are gathered; a Management Team
# that does not reach consensus on the plan.
# See Open questions in capabilities/workforce-planning.md.
Feature: Workforce planning

  Scenario: A workforce plan is drafted for the company as a whole
    Given the team capacity needs from the product portfolio plans are known
    When the workforce plan is drafted
    Then the plan states the numbers and kinds of roles the company as a whole will need
    And the plan names no person
    And the funding envelopes are not an input to the plan

  Scenario: The Management Team's consensus is the only approval of the plan
    Given a workforce plan has been drafted
    When the draft is put to the Management Team
    Then the plan stands only once the Management Team agrees it by consensus
    And no role holder's approval comes before or replaces that agreement

  Scenario: A plan that does not fit is cut and the gap goes to Capital planning
    Given a drafted workforce plan does not fit
    When the plan is settled
    Then the plan is cut until it fits
    And the gap is passed to Capital planning
    And no funding envelope is reopened by the plan

  Scenario: The plan does not decide a team's hiring
    Given a workforce plan has been agreed by the Management Team
    When a team decides whether to hire a member
    Then the hiring decision remains the team's
    And the plan informs the team and binds none
    And the plan opens no vacancy and selects no person

  Scenario: The signal of a collective measure is sized in aggregate
    Given a product retirement, sale, team change or company restructuring has been signalled
    When the signal reaches workforce planning
    Then the measure is sized in numbers and kinds of roles
    And no person is named
    And the sized measure is passed to Collective separation measures, which names the people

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
