# id: mgmt:catalog/specification/capital-allocation
# status: draft
# steward: TBD
# capability: mgmt:capability/capital-allocation
# sources: ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Capital planning;
#          Decisions from review, "Who plans the corporation's own capital spending?"),
#          ontologies/management/domain-models/context-map.md (section 1, Strategy, Product portfolio
#          management and Accounting & financial reporting to Capital planning; Capital planning to Product
#          portfolio management; section 2, Strategy & Governance to Finance & Investor Relations),
#          ontologies/management/knowledge-graph/graph.yaml (candidate mode and roles)
# rules: mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending
# Not covered, because undecided: where approval of the allocation sits (consensus, CEO or board); what
# happens when the capital available does not cover the investment cases; how an envelope is changed
# between planning rounds; how a funding envelope reaches a team or Human Resources; funding of products
# not yet profitable. See Open questions in capabilities/capital-allocation.md.
Feature: Capital allocation

  Scenario: Each product and team in the portfolio has a funding envelope
    Given Strategy has set the strategic priorities
    And Product portfolio management has sent an investment case for each product and team
    When the Treasurer decides the capital allocation
    Then each of those products and teams has a funding envelope
    And the funding envelopes have passed to Product portfolio management

  Scenario: Funding is asked for through the investment case and translated in Finance
    Given Product portfolio management has sent the investment case for a product
    When the capital allocation is drawn up
    Then the investment case is taken as published, with its product, outcome, capacity, cost and timing
    And it is translated into capital-allocation terms inside Capital planning
    And the investment case itself is not changed by the allocation

  Scenario: The corporation's own capital spending is not allocated here
    Given the Management Team budget steward holds the corporation's own capital spending plan
    When the capital allocation is drawn up
    Then no funding envelope is set for the corporation's own capital spending
    And that spending stays planned in Team budget & profit-share allocation

  Scenario: Scenarios and figures do not decide the allocation
    Given allocation scenarios and figures have been prepared
    When no role holder has decided the capital allocation
    Then no funding envelope is set

  Scenario: The allocation is drawn up against actuals from the books
    Given Accounting & financial reporting has supplied the actuals
    When the capital allocation is drawn up
    Then the allocation is set against those actuals
