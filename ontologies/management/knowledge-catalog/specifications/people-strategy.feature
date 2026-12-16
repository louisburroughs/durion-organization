# id: mgmt:catalog/specification/people-strategy
# status: accepted
# version: 1.0.0
# steward: mgmt:role/people-and-pay-framework-steward
# capability: mgmt:capability/people-strategy
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Human Resources; Talent acquisition;
#          Team Management, Consensus decisions & escalation),
#          ontologies/management/domain-models/journey-map.md (Setting the people strategy and workforce plan),
#          ontologies/management/knowledge-graph/graph.yaml (the capability's description and relates_to edges),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 15)
# rules: mgmt:catalog/policy/published-roles-and-base-pay
# Not covered, because undecided: what a people strategy holds; what happens when the Management Team
# does not reach consensus on it; how it relates to the workforce plan.
# See Open questions in capabilities/people-strategy.md.
Feature: People strategy

  Scenario: The people strategy follows the corporate themes and goals
    Given corporate themes and goals have been set in Strategy
    When the People and pay framework steward drafts the people strategy
    Then the drafted people strategy is for the company as a whole
    And it is in line with those corporate themes and goals

  Scenario: The people strategy stands only once the Management Team has agreed it
    Given the People and pay framework steward has drafted the people strategy
    When the Management Team agrees the drafted strategy by consensus
    Then the people strategy stands as agreed
    And no other approval comes before or after that agreement
    And until then nothing is carried from it into pay, benefits or well-being programmes

  Scenario: The agreed people strategy is carried into pay, benefits and well-being programmes
    Given the Management Team has agreed the people strategy
    When the strategy is carried forward
    Then it is available to pay and reward decisions in Talent retention
    And it is available to benefits and well-being programmes in Organizational well-being

  Scenario: The people strategy names no person and decides no team's hiring
    Given the People and pay framework steward drafts the people strategy
    When the drafted strategy is put to the Management Team
    Then it holds no personal data
    And the hiring decisions of each team remain that team's own
    And the strategy informs the teams and binds none
