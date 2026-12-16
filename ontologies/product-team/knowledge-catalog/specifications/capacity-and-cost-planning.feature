# id: pt:catalog/specification/capacity-and-cost-planning
# status: accepted
# version: 1.0.0
# steward: pt:role/delivery-engineer
# capability: pt:capability/capacity-and-cost-planning
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; pt:catalog/invariant/consensus-not-voting; pt:catalog/contract/revenue-and-cost-forecasting; ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 6); ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 7)
# Roles are from the Product Team graph (accepted, approval round 4a). No amounts, periods, margins or thresholds are stated because none is recorded.
# The approval by the Delivery engineer rests on the graph's candidate mode (AI-led and human-approved) and its reason,
# and on Finance 7: plans that shape spending stand on the accountable role's approval.
# Not specified because undecided: what a capacity plan must contain and the periods it covers;
#          what happens to an earlier plan when a new one is approved; whether usage trends are a condition of a plan.
# Settled: the tracked cost comes from the providers' own figures, reconciled in Team budget & P&L (third open register pt3-047);
#          no scenario written yet (whether to add one is open).
Feature: Capacity and cost planning
  Forecasting production load, planning the infrastructure capacity to meet it
  and tracking what that capacity costs.

  # Journeys: pt:journey/operating-budget-setting, stage 1; pt:journey/capacity-and-cost-cycle, stage 2; pt:journey/revenue-and-cost-forecast, stage 2
  Scenario: A capacity plan and its cost forecast are prepared from load measurements and approved
    Given the Site reliability engineer has supplied the load and reliability measurements
    And a load forecast, a capacity plan to meet it and a forecast of what that capacity costs have been drafted
    When the Delivery engineer approves the draft
    Then the capacity plan is available in DevOps with the load forecast it rests on
    And the production and infrastructure cost forecast goes to Revenue and cost forecasting

  # Product Team decisions-steward-survey.md, Finance 6: cost inputs reach the draft budget through Revenue and cost forecasting.
  Scenario: The capacity cost reaches the draft budget only through the forecast
    Given the Delivery engineer has approved a capacity plan and its cost forecast
    When the team's draft budget is prepared
    Then the capacity cost is in it only as part of the forecast from Revenue and cost forecasting
    And it is not passed to Operating budget planning by a link of its own

  # Product Team decisions-steward-survey.md, Finance 7.
  Scenario: A capacity plan stands on the Delivery engineer's approval and commits no spend
    Given a capacity plan and its cost forecast have been drafted
    When the Delivery engineer approves them
    Then the plan stands without the team's consensus
    And no spend is committed for it until the team's agreed budget holds it

  Scenario: A drafted capacity plan is not the plan until the Delivery engineer has approved it
    Given a capacity plan and its cost forecast have been drafted
    And the Delivery engineer has not approved them
    When the production and infrastructure cost forecast is asked for to gather the planned spend
    Then the drafted cost forecast is not given as the production and infrastructure cost forecast

  @proposed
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
