# id: pt:catalog/specification/channel-performance-analysis
# status: draft
# steward: TBD
# capability: pt:capability/channel-performance-analysis
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, destinations and mode reason),
#          ontologies/product-team/domain-models/domain-map.md (Decisions from review, sales partners),
#          ontologies/product-team/domain-models/journey-map.md (sales channel review; commercial goal setting)
# Not covered, because undecided: what baselines are measured against before measures are agreed; which
# channels and measures; whether a finding may name a person. See Open questions in
# capabilities/channel-performance-analysis.md.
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
