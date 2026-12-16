# id: mgmt:catalog/specification/revenue-concentration-monitoring
# status: accepted
# version: 1.0.0
# steward: mgmt:role/enterprise-risk-officer
# capability: mgmt:capability/revenue-concentration-monitoring
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/knowledge-graph/graph.yaml (description and mode; a proposal),
#          ontologies/management/domain-models/context-map.md (External parties, Large clients & key
#          accounts to Enterprise risk, Revenue concentration risk)
# rules: none in the catalog
# Not covered, because undecided: the thresholds and what counts as a large client or key account; where
# the revenue data comes from; whether a measure names a customer; how often the measure is made.
# See Open questions in capabilities/revenue-concentration-monitoring.md.
Feature: Revenue concentration monitoring

  Scenario: Dependence on large clients and key accounts is measured and fed into the enterprise risk picture
    Given the Enterprise risk officer has set the thresholds and rules for revenue concentration
    And the revenue data for the period is available
    When revenue concentration is measured
    Then the exposure from dependence on large clients and key accounts is known
    And the exposure is in the enterprise risk register

  @proposed
  Scenario: The same revenue data and thresholds give the same exposure
    Given the Enterprise risk officer has set the thresholds and rules for revenue concentration
    When revenue concentration is measured twice from the same revenue data
    Then both measures show the same exposure

  Scenario: Measuring concentration changes nothing for the customer or the team
    Given revenue concentration has been measured
    When the exposure is fed into the enterprise risk picture
    Then no customer contract, price or account relationship is changed
    And the customer relationship stays with the Product Team that holds it
