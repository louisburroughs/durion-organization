# id: pt:catalog/specification/usage-analysis
# status: accepted
# version: 1.0.0
# steward: pt:role/business-analyst
# capability: pt:capability/usage-analysis
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/domain-models/domain-map.md (Business analytics),
#          ontologies/product-team/domain-models/context-map.md (section 1: "usage insights"),
#          ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 8 and 9)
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

  Scenario: Usage insights record the method and version used
    Given usage data has been prepared for analysis
    When usage insights are recorded
    Then each insight states the analytics method and the version used

  Scenario: Routine usage insights are reviewed afterwards
    Given usage insights have been recorded in the continuous analysis
    When the Business analyst role reviews them
    Then the review takes place after they are reported

  Scenario: Insights that inform a decision are approved before use
    Given usage insights are to inform a decision on a price or a plan
    And the Business analyst role has not approved them
    When they are offered as the basis of that decision
    Then they are not used for it until the Business analyst role approves them
