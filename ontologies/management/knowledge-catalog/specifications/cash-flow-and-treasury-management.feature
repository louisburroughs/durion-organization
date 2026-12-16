# id: mgmt:catalog/specification/cash-flow-and-treasury-management
# status: accepted
# version: 1.0.0
# steward: mgmt:role/treasurer
# capability: mgmt:capability/cash-flow-and-treasury-management
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Capital planning),
#          ontologies/management/domain-models/context-map.md (section 1, Revenue collection & billing
#          operations and Accounting & financial reporting to Capital planning; Capital planning to
#          Enterprise risk; section 2, All domains to Risk & Compliance),
#          ontologies/management/domain-models/journey-map.md (Allocating capital and funding envelopes
#          across the product portfolio, stage 2),
#          ontologies/management/knowledge-graph/graph.yaml (candidate mode and roles),
#          ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 4)
# Covers the cash forecast, its tracking and the report of financial exposure.
# Not covered, because undecided: what the forecast contains beyond receipts, headroom and shortfalls
# (horizon, periods, frequency); in what form facility headroom enters it; whether figures of an open
# period may be used; what follows a declined forecast.
# See Open questions in capabilities/cash-flow-and-treasury-management.md.
Feature: Cash flow and treasury management

  Scenario: The forecast tracks receipts, facility headroom and shortfalls
    Given the cash receipts, the actuals and the headroom on the credit facilities in place have been supplied
    When the cash forecast is built
    Then it shows the receipts, the facility headroom and any shortfall

  Scenario: A shortfall above the risk appetite is reported at once
    Given an approved cash forecast shows a shortfall above the risk appetite
    When the shortfall is found
    Then it is reported to Enterprise risk as financial exposure at once
    And it is not left for the next periodic report

  Scenario: An approved cash forecast is available to capital allocation
    Given the cash receipts have been supplied from Revenue collection & billing operations
    And the actuals have been supplied from Accounting & financial reporting
    And a cash forecast has been built from them
    When the Treasurer approves the cash forecast
    Then the approved cash forecast is the forecast of available cash and funding sources
    And it is available to capital allocation

  @proposed
  Scenario: A prepared forecast does not stand until a role holder approves it
    Given a cash forecast has been built from the cash receipts and the actuals
    And no role holder has approved it
    When the forecast of available cash and funding sources is asked for
    Then nothing is given as the cash forecast

  Scenario: No forecast is built without the cash receipts and the actuals
    Given the cash receipts or the actuals have not been supplied
    When a cash forecast is to be built
    Then no cash forecast is built

  Scenario: The cash plan is tracked against cash receipts and actuals
    Given an approved cash forecast exists
    When later cash receipts and actuals are supplied
    Then the cash plan stands against those cash receipts and actuals
    And the cash receipts and the actuals themselves are not changed

  Scenario: A funding gap or commitment is reported to Enterprise risk as financial exposure
    Given an approved cash forecast shows a funding gap or a commitment
    When the Treasurer approves the report of it
    Then Enterprise risk has it as financial exposure, in Finance's own terms
