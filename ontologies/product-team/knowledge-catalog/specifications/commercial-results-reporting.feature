# id: pt:catalog/specification/commercial-results-reporting
# status: accepted
# version: 1.0.0
# steward: pt:role/business-analyst
# capability: pt:capability/commercial-results-reporting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/domain-models/domain-map.md (Business analytics),
#          ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason),
#          ontologies/product-team/domain-models/journey-map.md (Reporting commercial results; Setting sales and
#          marketing goals, stage 1; Tracking spend against the budget and acting on variances, stage 1),
#          pt:catalog/invariant/consensus-not-voting,
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 8)
# Not covered, because undecided: which results the report holds and by which metric definitions; the reporting
# period; whether the report is the source of revenue actuals for the
# budget comparison; customer data in the report; figures found wrong after use.
# See Open questions in capabilities/commercial-results-reporting.md.
# Settled: billing and revenue data come from Revenue collection & billing operations (third open register pt3-048).
Feature: Commercial results reporting

  # Third open register pt3-048 (contract guarantee 7)
  Scenario: Billing figures are not reported as booked revenue
    Given billing and revenue data for the team's own product have come from Revenue collection & billing operations
    When the commercial results report is recorded
    Then the billed and collected amounts are shown as billing figures
    And they are not given as the booked revenue

  Scenario: Commercial results are reported to the team against its goals
    Given data about the product's commercial results has been prepared for analysis
    And the team has agreed sales targets and marketing goals
    When the commercial results are reported
    Then a commercial results report is recorded that sets the results against those goals
    And the team's roles can read it

  Scenario: Results are reported as baselines before goals are agreed
    Given data about the product's commercial results has been prepared for analysis
    And the team has not yet agreed sales targets or marketing goals
    When the commercial results are reported
    Then the commercial results report gives the results as baselines
    And it says that no goals are agreed

  @proposed
  Scenario: The same data gives the same figures
    Given a commercial results report has been recorded from prepared data
    When the figures are computed again from the same prepared data
    Then the figures are the same
    And any commentary added by AI is marked as commentary, apart from the figures

  Scenario: No report is produced from data that has not been prepared
    Given data about the product's commercial results has not been prepared for analysis
    When the commercial results report is asked for
    Then no report is produced

  Scenario: The report decides nothing
    Given a commercial results report has been recorded
    When the team considers its budget, its targets, its prices or its roadmap
    Then the report is evidence for the decision
    And nothing changes until the role or the team that decides has decided

  Scenario: The report records the method and version used
    Given data about the product's commercial results has been prepared for analysis
    When the commercial results report is recorded
    Then it states the method and the version used
