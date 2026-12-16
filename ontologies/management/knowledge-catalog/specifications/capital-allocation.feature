# id: mgmt:catalog/specification/capital-allocation
# status: accepted
# version: 1.0.0
# steward: mgmt:role/treasurer
# capability: mgmt:capability/capital-allocation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Capital planning;
#          Decisions from review, "Who plans the corporation's own capital spending?"),
#          ontologies/management/domain-models/context-map.md (section 1, Strategy, Product portfolio
#          management and Accounting & financial reporting to Capital planning; Capital planning to Product
#          portfolio management; section 2, Strategy & Governance to Finance & Investor Relations),
#          ontologies/management/knowledge-graph/graph.yaml (candidate mode and roles),
#          ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 1, 2),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 9),
#          ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (Confirmation 9),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (C39; The Board, C-08),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-01)
# rules: mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending
# Not covered, because undecided: what happens when the capital available does not cover the investment
# cases; how an envelope is changed between planning rounds; how a funding envelope reaches Human
# Resources; how the phased release of a product's envelope is set (the principle is answered: P-01, third
# open register). See Open questions in capabilities/capital-allocation.md.
Feature: Capital allocation

  Scenario: The portfolio has a funding envelope
    Given the strategic priorities have been set in Strategy
    And an investment case for each product and team has been sent from Product portfolio management
    When the Management Team has agreed the capital allocation by consensus
    And the board has approved it through Board reporting
    Then the portfolio has a funding envelope: the capital available for ventures and any conditions on its use
    And the portfolio envelope has passed to Product portfolio management
    And each venture's envelope is set within it in Product portfolio management, not here

  Scenario: A venture envelope beyond the portfolio envelope comes back to Capital planning first
    Given the portfolio envelope has passed to Product portfolio management
    When a venture's envelope would go beyond the portfolio envelope or its conditions
    Then it comes back to Capital planning first
    And no venture envelope beyond the portfolio envelope is set until Capital planning has dealt with it
    And in Capital planning the portfolio envelope is either widened or the case is returned with the room left, and which is recorded
    And the venture's envelope is never resized in Capital planning
    # Fifth open register, mgmt5-002 (by consent, draft). A widening outside the board-approved
    # budget, or above P-39's line, goes to the board first (P-39).

  Scenario: An allocation the board has not approved sets no envelope
    Given the Management Team has agreed a capital allocation by consensus
    When the board has not approved it through Board reporting
    Then no funding envelope is set
    And nothing passes to Product portfolio management

  Scenario: An allocation without the Management Team's consensus does not go to the board
    Given allocation scenarios and figures have been prepared
    When the Management Team has not agreed the allocation by consensus
    Then the allocation is not put to the board
    And no funding envelope is set

  Scenario: A funding envelope reaches a team only through Product portfolio management
    Given the capital allocation has been approved by the board
    When the funding envelopes are handed over
    Then they go to Product portfolio management
    And no funding envelope is sent from Capital planning straight to a team or to Financial Advisory

  Scenario: Funding is asked for through the investment case and translated in Finance
    Given Product portfolio management has sent the investment case for a product
    When the capital allocation is drawn up
    Then the investment case is taken as published, with its product, outcome, capacity, cost and timing
    And it is translated into capital-allocation terms inside Capital planning
    And the investment case itself is not changed by the allocation

  Scenario: A team's request for further funding is decided with Capital planning
    Given a team's agreed budget does not cover a need
    And the team has made a separate funding request to Product portfolio management
    When the request is decided in Product portfolio management
    Then it is decided together with Capital planning
    And Capital planning's part, whether and how much the funding envelopes allow, goes to Product portfolio management only
    And the decision back goes from Product portfolio management to the requesting team's Team budget & P&L
    And no funding envelope and no team budget is changed by Capital planning's part

  Scenario: The corporation's own capital spending is not allocated here
    Given the Management Team budget steward holds the corporation's own capital spending plan
    When the capital allocation is drawn up
    Then no funding envelope is set for the corporation's own capital spending
    And that spending stays planned in Team budget & profit-share allocation

  Scenario: Scenarios and figures do not decide the allocation
    Given allocation scenarios and figures have been prepared
    When the allocation has not been agreed and approved
    Then no funding envelope is set

  Scenario: The allocation is drawn up against actuals from the books
    Given the actuals have been supplied from Accounting & financial reporting
    When the capital allocation is drawn up
    Then the allocation is set against those actuals
