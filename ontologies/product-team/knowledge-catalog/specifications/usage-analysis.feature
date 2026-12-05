# id: pt:catalog/specification/usage-analysis
# status: draft
# steward: TBD
# capability: pt:capability/usage-analysis
# sources: ontologies/product-team/domain-models/domain-map.md (Business analytics),
#          ontologies/product-team/domain-models/context-map.md (section 1: "usage insights"),
#          ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason)
# rules: pt:catalog/invariant/consensus-not-voting
# Not covered, because undecided: what usage data may be analysed and whether an insight may name a person;
# insights found wrong after use; insights passed to subdomains other than Product roadmap & improvement.
# See Open questions in capabilities/usage-analysis.md.
Feature: Usage analysis

  Scenario: Usage is analysed and usage insights are reported for the roadmap
    Given data about how customers use the product has been prepared for analysis
    When usage is analysed
    Then usage insights are recorded
    And they are reported to Product roadmap & improvement

  Scenario: No insights are produced from data that has not been prepared
    Given usage data has not been prepared for analysis
    When usage insights are asked for
    Then no insights are produced

  Scenario: The team judges the insights when it uses them
    Given usage insights have been reported for the roadmap
    When the team decides its roadmap
    Then the insights are evidence for the decision
    And the roadmap remains the team's decision by consensus
