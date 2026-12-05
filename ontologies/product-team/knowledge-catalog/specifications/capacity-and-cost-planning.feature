# id: pt:catalog/specification/capacity-and-cost-planning
# status: draft
# steward: TBD
# capability: pt:capability/capacity-and-cost-planning
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; pt:catalog/invariant/consensus-not-voting; pt:catalog/contract/revenue-and-cost-forecasting
# Roles are candidates from the Product Team graph. No amounts, periods, margins or thresholds are stated because none is recorded.
# The approval by the Delivery engineer rests on the graph's candidate mode (AI-led and human-approved) and its reason.
# Not specified because undecided: what the role's approval commits when the agreed budget does not cover the plan;
#          what a capacity plan must contain and the periods it covers; where the tracked cost of capacity comes from;
#          what happens to an earlier plan when a new one is approved; whether usage trends are a condition of a plan.
Feature: Capacity and cost planning
  Forecasting production load, planning the infrastructure capacity to meet it
  and tracking what that capacity costs.

  # Journeys: pt:journey/operating-budget-setting, stage 1; pt:journey/capacity-and-cost-cycle, stage 2; pt:journey/revenue-and-cost-forecast, stage 2
  Scenario: A capacity plan and its cost forecast are prepared from load measurements and approved
    Given the Site reliability engineer has supplied the load and reliability measurements
    And a load forecast, a capacity plan to meet it and a forecast of what that capacity costs have been drafted
    When the Delivery engineer approves the draft
    Then the capacity plan is available in DevOps with the load forecast it rests on
    And the production and infrastructure cost forecast is at hand for the team's planned spend

  Scenario: A drafted capacity plan is not the plan until the Delivery engineer has approved it
    Given a capacity plan and its cost forecast have been drafted
    And the Delivery engineer has not approved them
    When the production and infrastructure cost forecast is asked for to gather the planned spend
    Then the drafted cost forecast is not given as the production and infrastructure cost forecast

  Scenario: A draft the Delivery engineer declines does not stand
    Given a capacity plan and its cost forecast have been drafted
    When the Delivery engineer declines the draft
    Then the draft does not stand as the capacity plan
    And an earlier approved capacity plan, if there is one, is unchanged

  # Rules: pt invariants/consensus-not-voting. Context map: purchases stay within the team budget.
  # Journey pt:journey/capacity-and-cost-cycle: purchase of capacity is stage 4, adjustment of production capacity stage 5.
  Scenario: An approved capacity plan neither agrees the budget nor buys or changes capacity
    Given the Delivery engineer has approved a capacity plan and its cost forecast
    Then the team's operating budget is unchanged until the Product Team agrees a budget by consensus
    And no capacity is bought from a provider by the plan
    And the product's production capacity is not changed by the plan
