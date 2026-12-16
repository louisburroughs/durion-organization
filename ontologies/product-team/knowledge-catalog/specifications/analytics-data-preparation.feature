# id: pt:catalog/specification/analytics-data-preparation
# status: accepted
# version: 1.0.0
# steward: pt:role/business-analyst
# capability: pt:capability/analytics-data-preparation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason),
#          bss:catalog/policy/marketing-and-analytics-methods-and-training-only,
#          bss:catalog/contract/analytics-method-library (guarantees 1 and 3),
#          ontologies/product-team/domain-models/journey-map.md (analysis request; commercial results reporting),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 8),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 11),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 19)
# Not covered, because undecided: which states and provinces apply to identifiable customer data; how a data quality
# problem is reported (that the report carries no personal data is settled, Go-to-Market 19); data from the team's other domains. (Billing and revenue data from central billing: row settled by the third open
# register, pt3-048; its contract and event are not written, so no scenario yet.)
# See Open questions in capabilities/analytics-data-preparation.md.
Feature: Analytics data preparation

  Scenario: Customer data is prepared de-identified by default
    Given a framed question needs customer data
    When the data is prepared
    Then it is prepared de-identified

  Scenario: Identifiable customer data is prepared only where the contract and the law allow
    Given a framed question needs data that identifies a customer
    When the customer contract and the applicable US state or Canadian province law allow it, under Business Support's privacy policy
    Then the identifiable data may be prepared
    And where either does not allow it, or it is not known, only de-identified data is prepared

  Scenario: A question is framed and the data it needs is prepared
    Given a role in the team needs an analysis
    And the Business analyst has framed the question the analysis must answer
    When the data the question needs is collected and prepared
    Then the prepared data is recorded for that question
    And the analysis capabilities can rely on it

  Scenario: Nothing is prepared for a question no person has framed
    Given no person has framed the question an analysis must answer
    When prepared data is asked for
    Then nothing is prepared

  Scenario: The team prepares its own data with a published method
    Given Business Support has published an analytics method
    When the team uses the method to prepare its data
    Then the team needs no approval to use it
    And Business Support prepares none of the team's data

  Scenario: Prepared data records the method and version used
    Given the Business analyst has framed an analysis question
    When the data it needs is prepared
    Then the prepared data states the analytics method and the version used

  Scenario: Preparation in progress on a retired method may finish, marked
    Given data is being prepared with a published analytics method
    When the team receives notice that the method is retired
    Then the preparation in progress may finish
    And the prepared data is marked as done with a retired method

  Scenario: Prepared data is not a finding
    Given data has been prepared for an analysis question
    When findings are asked of the preparation
    Then none are given
    And findings come from the analysis of the prepared data
