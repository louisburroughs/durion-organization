# id: pt:catalog/specification/revenue-expectation-forecasting
# status: accepted
# version: 1.0.0
# steward: pt:role/pricing-steward
# capability: pt:capability/revenue-expectation-forecasting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; ontologies/business-support/domain-models/journey-map.md; pt:catalog/invariant/consensus-not-voting; bss:catalog/policy/financial-advice-is-advisory;
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 6 and 7)
# Roles are from the Product Team graph, accepted in approval round 4a. No amounts, periods or thresholds are stated because none is recorded.
# Settled (Finance 7): revenue expectations stand on the Pricing steward's approval; only the budget needs consensus.
# Not specified because undecided: which periods they cover; what they must contain; what happens to earlier revenue expectations when new
#          ones are approved.
# Settled (third open register pt3-027, 10 December 2026): a calculation on a pricing option is part of the advice request, needs no approval
#          and is never revenue expectations.
Feature: Revenue expectation forecasting
  Turning prices, plans and subscription numbers into revenue expectations for the
  team budget.

  # Journeys: pt:journey/operating-budget-setting, stage 1; pt:journey/revenue-expectation, stage 2
  Scenario: Revenue expectations are calculated from prices, plans and subscription numbers and approved
    Given the Product Team has set the product's prices and plans
    And the Business analyst has supplied the subscription numbers and trends
    And revenue expectations have been drafted from them with the assumptions they rest on
    When the Pricing steward approves the draft and its assumptions
    Then the revenue expectations are available to Team budget & P&L for the forecast
    And the revenue expectations state the assumptions they rest on

  # Steward survey, Finance 6
  Scenario: Revenue expectations reach the budget only through the forecast
    Given the Pricing steward has approved revenue expectations
    When the operating budget is drafted
    Then the revenue expectations reach it only through Revenue and cost forecasting
    And they are not taken into the draft budget directly

  Scenario: Drafted revenue expectations do not enter the budget until the Pricing steward has approved them
    Given revenue expectations have been drafted
    And the Pricing steward has not approved them
    When revenue expectations are asked for to prepare the forecast
    Then the draft is not given as the revenue expectations

  Scenario: A draft the Pricing steward declines does not stand
    Given revenue expectations have been drafted with the assumptions they rest on
    When the Pricing steward declines the draft
    Then the draft does not stand as the revenue expectations
    And earlier approved revenue expectations, if there are any, are unchanged

  # Rules: pt invariants/consensus-not-voting. Domain map: prices and plans are set in Pricing & subscriptions
  # by other capabilities; the Management Team collects revenue and keeps the books.
  Scenario: Approved revenue expectations change neither the prices nor the budget
    Given the Pricing steward has approved revenue expectations
    Then no price or plan is changed by them
    And the team's operating budget is unchanged until the Product Team agrees a budget by consensus
    And the revenue expectations are not a record of revenue in the books the Management Team keeps

  # Rules: bss policies/financial-advice-is-advisory. Journey: pt:journey/revenue-expectation, stage 2
  Scenario: Pricing advice leaves the revenue expectations with the team
    Given revenue expectations have been drafted
    When the Pricing and budget advisor of the Business Support Team gives pricing advice on them
    Then the Business Support Team neither approves nor refuses the revenue expectations
    And the draft becomes the revenue expectations only if the Pricing steward approves it

  # Third open register pt3-027 (contract guarantee 5). Journey: bss:journey/pricing-advice, stage 4
  Scenario: The effect of a pricing option stays with the advice request
    Given the team has asked for pricing advice on a pricing option it has not agreed
    When the effect of that option is calculated for the advice request
    Then it is labelled "effect of a pricing option" and states that it rests on an unagreed option
    And it needs no approval
    And it goes only to the advice request, never to Team budget & P&L or the forecast

  # Third open register pt3-027 (pt.declined.option-effect-not-revenue-expectations)
  Scenario: The effect of a pricing option is not taken as revenue expectations
    Given the effect of a pricing option the team has not agreed has been calculated
    When it is offered to the budget or the forecast as revenue expectations
    Then it is declined
    And nothing is given to Team budget & P&L
