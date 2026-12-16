# id: pt:catalog/specification/customer-analysis
# status: accepted
# version: 1.0.0
# steward: pt:role/business-analyst
# capability: pt:capability/customer-analysis
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/domain-models/domain-map.md (Business analytics),
#          ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason),
#          ontologies/product-team/domain-models/journey-map.md (Introducing or changing prices and plans, stage 1),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 8 and 9)
# Not covered, because undecided: what customer data may be used and whether a finding may name a person;
# delivery of findings and a shared record of analyses; findings found wrong after use; findings passed to
# other domains. See Open questions in capabilities/customer-analysis.md.
Feature: Customer analysis

  Scenario: The customer base is analysed and the findings are recorded
    Given data about the customer base has been prepared for analysis
    When the customer base is analysed
    Then findings on segments, acquisition and retention are recorded
    And the roles that use them can read them

  Scenario: No findings are produced from data that has not been prepared
    Given data about the customer base has not been prepared for analysis
    When customer findings are asked for
    Then no findings are produced

  Scenario: The Business analyst reviews the findings afterwards
    Given customer findings have been recorded with no person present
    When the Business analyst reviews them
    Then the review comes after the findings were recorded
    And the findings did not wait for it

  Scenario: Findings decide nothing
    Given customer findings have been recorded
    When a price, a plan or a marketing choice is to be decided
    Then the findings are evidence for the decision
    And the decision remains with the role or the team that makes it

  Scenario: Findings record the method and version used
    Given data about the customer base has been prepared for analysis
    When customer findings are recorded
    Then each finding states the analytics method and the version used

  Scenario: Findings that inform a decision are approved before use
    Given customer findings are to inform a decision on a price or a plan
    And the Business analyst role has not approved them
    When they are offered as the basis of that decision
    Then they are not used for it until the Business analyst role approves them
