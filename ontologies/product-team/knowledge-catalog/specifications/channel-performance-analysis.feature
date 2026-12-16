# id: pt:catalog/specification/channel-performance-analysis
# status: accepted
# version: 1.0.0
# steward: pt:role/business-analyst
# capability: pt:capability/channel-performance-analysis
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, destinations and mode reason),
#          ontologies/product-team/domain-models/domain-map.md (Decisions from review, sales partners),
#          ontologies/product-team/domain-models/journey-map.md (sales channel review; commercial goal setting),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 8)
# Not covered, because undecided: which channels and measures; whether a finding may name a person.
# See Open questions in capabilities/channel-performance-analysis.md.
Feature: Channel performance analysis

  Scenario: Each channel's performance is measured and the findings are reported
    Given data about the team's sales and marketing channels has been prepared for analysis
    And the measures the team agreed are known
    When the channels are measured against those measures
    Then findings on each channel are recorded
    And Sales & customer contracts and Marketing can read them

  Scenario: No findings are produced from data that has not been prepared
    Given the data about the channels has not been prepared for analysis
    When channel findings are asked for
    Then no findings are produced

  Scenario: Every finding records the method and version used
    Given channel data has been prepared for analysis
    When channel findings are recorded
    Then each finding states the analytics method and the version used

  Scenario: Baselines are recorded as starting values before measures are agreed
    Given channel data has been prepared for analysis
    And the team has agreed no measures yet
    When baselines are prepared
    Then they are recorded as starting values
    And no judgement against a measure is recorded

  Scenario: A new product's channel review starts from market evidence and baselines
    Given the product is new and has no channel history
    When its sales channels are first reviewed
    Then the analysis produces market evidence and baselines
    And no channel findings are invented

  Scenario: Work in progress on a retired method may finish, marked
    Given channel analysis is in progress on a published method
    When the team receives notice that the method is retired
    Then the analysis in progress may finish
    And its findings are marked as done with a retired method

  Scenario: The team reviews the findings when it receives them
    Given channel findings have been recorded with no person present
    When the team receives them
    Then the team reviews them
    And the findings did not wait for the review

  Scenario: Findings decide nothing
    Given channel findings have been recorded
    When the team's sales channels are to be chosen
    Then the findings are evidence for the choice
    And the choice remains with the team
