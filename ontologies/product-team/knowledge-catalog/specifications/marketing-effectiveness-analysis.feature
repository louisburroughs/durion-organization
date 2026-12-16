# id: pt:catalog/specification/marketing-effectiveness-analysis
# status: accepted
# version: 1.0.0
# steward: pt:role/business-analyst
# capability: pt:capability/marketing-effectiveness-analysis
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason),
#          ontologies/product-team/domain-models/context-map.md (Business analytics to Marketing, insights),
#          ontologies/product-team/domain-models/domain-map.md (What the team decides),
#          ontologies/product-team/domain-models/journey-map.md (marketing campaign, stage 6),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 8)
# Not covered, because undecided: what the agreed measures are; whether an insight may name a person;
# insights to roles outside Go-to-Market. See Open questions in capabilities/marketing-effectiveness-analysis.md.
Feature: Marketing effectiveness analysis

  Scenario: What works is measured and the insights are fed back to marketing
    Given data about positioning, materials or a campaign has been prepared for analysis
    And the measures the team agreed for its marketing goals are known
    When marketing effectiveness is measured against those measures
    Then the insights are recorded
    And Marketing can read them

  Scenario: No insights are produced from data that has not been prepared
    Given the data about a campaign has not been prepared for analysis
    When marketing effectiveness insights are asked for
    Then no insights are produced

  Scenario: Nothing is measured against measures nobody agreed
    Given no measures have been agreed for the team's marketing goals
    When marketing effectiveness is to be measured
    Then no insights are recorded as measured against agreed measures

  Scenario: The insights are reviewed when they are acted on in Marketing
    Given marketing effectiveness insights have been recorded with no person present
    When they are acted on in Marketing
    Then the Product marketer reviews them
    And the insights did not wait for the review

  Scenario: Insights decide nothing
    Given marketing effectiveness insights have been recorded
    When the team's marketing approach is to be decided
    Then the insights are evidence for the decision
    And the decision remains with the team

  Scenario: Insights record the method and version used
    Given campaign data has been prepared for analysis
    When marketing effectiveness insights are recorded
    Then each insight states the analytics method and the version used

  Scenario: Before measures are agreed, results are recorded as baselines
    Given no measures are agreed for the team's marketing goals
    When campaign results are recorded
    Then they are recorded as baselines, starting values without judgement
