# id: pt:catalog/specification/revenue-and-cost-forecasting
# status: accepted
# version: 1.0.0
# steward: pt:role/team-finance-steward
# capability: pt:capability/revenue-and-cost-forecasting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; ontologies/business-support/domain-models/journey-map.md; pt:catalog/invariant/consensus-not-voting; bss:catalog/policy/financial-advice-is-advisory; ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 6); ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 7); ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 5); ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 7); ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement other 18)
# Roles are from the Product Team graph, accepted in approval round 4a. No amounts, periods or thresholds are stated because none is recorded.
# The approval by the Team finance steward rests on the graph's candidate mode (AI-led and human-approved) and its reason,
#          and on the steward survey decision Finance 7: the forecast stands on the role's approval, with no consensus.
# Decided (Finance 6): cost, roadmap and people inputs reach the draft budget through the forecast.
# Not specified because undecided: which periods a forecast covers; what else a forecast must contain; what happens to an earlier forecast
#          when a new one is approved; how the forecast is passed to the Management Team or back to Pricing & subscriptions.
Feature: Revenue and cost forecasting
  Projecting the product's revenue and costs, including the cost of running it in
  production, for the coming periods from prices, subscriptions and planned spend.

  # Journeys: pt:journey/revenue-and-cost-forecast, stage 3; bss:journey/budget-planning-advice, stage 2
  # Decisions: Finance 6 and 7.
  Scenario: A forecast is prepared from revenue expectations and planned spend and approved
    Given the Pricing steward has supplied the revenue expectations from prices, plans and subscriptions
    And the planned spend has been supplied, with the forecast of production and infrastructure costs
    And the agreed roadmap as it stands and the people the work needs have been supplied
    And a forecast of the product's revenue and costs for the coming periods has been drafted with the assumptions it rests on
    When the Team finance steward approves the draft and its assumptions
    Then the forecast is available in Team budget & P&L
    And the forecast states the assumptions it rests on
    And the forecast includes the cost of running the product in production
    And the forecast stands without a consensus decision of the Product Team

  # Decision: Finance 6.
  Scenario: The approved forecast is the one input to the draft operating budget
    Given the Team finance steward has approved a forecast
    When the operating budget is drafted
    Then the draft is made from the forecast
    And no cost, roadmap or people input reaches the draft except through the forecast

  Scenario: A drafted forecast is not the forecast until the Team finance steward has approved it
    Given a forecast has been drafted
    And the Team finance steward has not approved it
    When the forecast is asked for to draft the operating budget or to ask for budget advice
    Then the draft is not given as the forecast

  Scenario: A draft the Team finance steward declines does not stand
    Given a forecast has been drafted with the assumptions it rests on
    When the Team finance steward declines the draft
    Then the draft does not stand as the forecast
    And an earlier approved forecast, if there is one, is unchanged

  # Rules: pt invariants/consensus-not-voting. Domain map: prices are set in Pricing & subscriptions; the Management Team keeps the books.
  Scenario: An approved forecast changes neither the budget nor the prices
    Given the Team finance steward has approved a forecast
    Then the team's operating budget is unchanged until the Product Team agrees a budget by consensus
    And no price or plan is changed by the forecast
    And the forecast is not a record in the books the Management Team keeps

  # Rules: bss policies/financial-advice-is-advisory
  Scenario: Advice on the forecast leaves the forecast with the team
    Given the Team finance steward has approved a forecast
    When the Pricing and budget advisor of the Business Support Team gives advice on it
    Then the Business Support Team neither approves nor refuses the forecast
    And the forecast changes only if a new draft is approved by the Team finance steward

  # Decision: Marketing & Analytics Enablement other 18 (Business Support).
  Scenario: Sales targets reach the forecast only as the revenue expectation
    Given the Product Team has agreed sales targets in Go-to-Market
    When the forecast is drafted
    Then the forecast takes the single revenue expectation from Pricing & subscriptions
    And the sales targets themselves are not an input to the forecast

  # Decisions: Financial Advisory 5 and 7 (Business Support).
  Scenario: The team shares its forecast with a request for advice when it has one
    Given the Product Team asks the Business Support Team for budget or expense advice
    When the team assembles its product results, forecast and recorded spend for the request
    Then the approved forecast is shared with the request where one exists
    And a missing forecast does not stop the request, and the advice names it as missing
