# id: pt:catalog/specification/product-results-reporting
# status: accepted
# version: 1.0.0
# steward: pt:role/roadmap-steward
# capability: pt:capability/product-results-reporting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/management/domain-models/context-map.md; ontologies/management/domain-models/domain-map.md; ontologies/product-team/domain-models/journey-map.md; pt:catalog/invariant/consensus-not-voting; pt:catalog/contract/operating-budget-planning; ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 9; Product Evolution 19); ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-01; P-56); ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-36; C-08)
# Roles are from the Product Team graph, accepted in approval round 4a. No amounts are stated because none is recorded; the only periods are
#          P-36's standing default review (two consecutive quarters; a milestone missed by more than one quarter).
# The approval by the Roadmap steward rests on the graph's candidate mode (AI-led and human-approved) and its reason.
# "Product results report" is a proposed name (shape only).
# Not specified because undecided: which results are reported, how often and for which period;
#          whether the team must agree a report by consensus before it is sent; how funding and capacity received reach
#          Team budget & P&L and the roadmap; what is reported for a product with no results (a product not yet
#          profitable is reported against its own envelope: P-01, P-56, P-36);
#          what the team does when it disagrees with a portfolio decision.
Feature: Product results reporting
  Reporting product results to the Management Team and taking in its portfolio
  decisions, funding and capacity.

  # Journey: pt:journey/product-results-and-portfolio-exchange, stages 2 and 3. Graph: mode reason.
  Scenario: Approved product results go to Product portfolio management
    Given a product results report has been drafted from the product's figures and the Business analyst's usage and results analysis
    When the Roadmap steward approves the draft
    And the approved report is handed to the Management Team
    Then Product portfolio management holds the product results report the Roadmap steward approved

  # Graph: "a role holder answers for what goes to the Management Team".
  @proposed
  Scenario: A draft the Roadmap steward has not approved does not go to the Management Team
    Given a product results report has been drafted
    And the Roadmap steward has not approved it
    When the product results are to be handed to the Management Team
    Then nothing is handed over
    And a report handed over earlier stands as it was sent

  @proposed
  Scenario: A draft the Roadmap steward declines does not stand
    Given a product results report has been drafted
    When the Roadmap steward declines the draft
    Then the draft does not stand as the product results report
    And nothing is handed to the Management Team

  # Journey: pt:journey/product-results-and-portfolio-exchange, stage 6. Management domain map: Product portfolio management.
  Scenario: Portfolio decisions, funding and capacity are held as they were received
    Given portfolio decisions, funding and capacity have come to the Product Team from Product portfolio management
    When they are recorded in Product roadmap & improvement
    Then the Product Team holds them as they were received
    And nothing in them is made, changed or interpreted by the recording

  # Rules: pt invariants/consensus-not-voting. Catalog: pt:catalog/contract/operating-budget-planning (a revised agreed budget is the team's consensus decision).
  Scenario: Funding received does not by itself revise the operating budget
    Given funding from the Management Team has been recorded as received
    Then the team's operating budget is unchanged until the Product Team agrees a revised budget by consensus

  # Decision: Finance 9 (extra funding is a separate funding request to Product portfolio management).
  Scenario: A request for extra funding does not travel as product results
    Given the team needs funding beyond its budget for an unplanned need
    When the team asks the Management Team for extra funding
    Then the request goes as a separate funding request to Product portfolio management, where it is decided with Capital planning
    And no product results report is sent or treated as the request

  # Third open register P-01 and P-56; fourth open register P-36 and C-08 (The Board, 11 December 2026). pt4-032.
  Scenario: A product not yet profitable is reported against its own envelope
    Given the product is not yet profitable and has its own funding envelope, time box and milestones from its authorization
    And its losses have exceeded the envelope for two consecutive quarters
    When the Roadmap steward approves the product results report
    Then the report shows the results against the venture's own envelope and milestones
    And a review may be opened on it in Product portfolio management, unless the authorization says otherwise
    And the report itself opens no review and closes nothing
