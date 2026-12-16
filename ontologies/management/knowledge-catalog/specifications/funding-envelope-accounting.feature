# id: mgmt:catalog/specification/funding-envelope-accounting
# status: accepted
# version: 1.0.0
# steward: mgmt:role/financial-controller
# capability: mgmt:capability/funding-envelope-accounting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Accounting &
#          financial reporting; Capital planning),
#          ontologies/management/domain-models/context-map.md (section 1, Accounting & financial reporting
#          to Capital planning; Capital planning to Existing investor relations; section 2, Finance &
#          Investor Relations),
#          ontologies/management/domain-models/journey-map.md (portfolio-capital-allocation, stage 6;
#          period-close; team-spend-and-results-reporting),
#          ontologies/management/knowledge-catalog/glossary.md (Funding envelope),
#          ontologies/management/knowledge-graph/graph.yaml (candidate mode and roles),
#          ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 1, 2, 3),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (C-08),
#          ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-004 (b))
# rules: mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending
# Not covered, because undecided: what a funding envelope contains; what happens when spending goes
# beyond an envelope; how a changed, released or transferred envelope is recorded; figures for a period
# that is not closed; how the tracking reaches Product portfolio management, a team or Business Support.
# See Open questions in capabilities/funding-envelope-accounting.md.
Feature: Funding envelope accounting

  Scenario: A decided funding envelope is recorded in the books for its product and team
    Given the Management Team has agreed the capital allocation by consensus and the board has approved it
    And a product and team has a funding envelope and its accounts in the books
    When the funding envelope is recorded in the books
    Then the books hold the funding envelope against that product and team, as it was set

  Scenario: Spending and results are tracked against the funding envelope from the closed books
    Given a product and team has a funding envelope recorded in the books
    When a period is closed
    Then the period's spending and results of that product and team stand against its funding envelope
    And they are calculated from the closed books, with no judgement added

  Scenario: Capital planning and investor reporting have the use of capital and returns
    Given spending and results have been tracked against the funding envelopes for a closed period
    When Capital planning or Existing investor relations needs the use of capital and returns
    Then the use of capital and returns against each funding envelope are available to them
    And nothing leaves Finance & Investor Relations through this capability

  Scenario: Nothing is tracked as an envelope where none was set
    Given a product and team has no funding envelope from a decided capital allocation
    When spending and results are tracked against funding envelopes
    Then no funding envelope is shown for that product and team
    And none is made up from its spending

  Scenario: Tracking never changes a funding envelope or the books
    Given a product and team has a funding envelope recorded in the books
    When its spending and results are tracked against the funding envelope
    Then the funding envelope stays as it was set
    And the actuals in the books are not changed
