# id: pt:catalog/specification/price-setting
# status: draft
# steward: TBD
# capability: pt:capability/price-setting
# sources: ontologies/product-team/domain-models/domain-map.md (Pricing & subscriptions; delegated and reserved),
#          ontologies/product-team/domain-models/journey-map.md (Introducing or changing prices and plans, stages 3 to 5),
#          ontologies/product-team/knowledge-graph/graph.yaml (mode reason)
# rules: pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit, pt:catalog/invariant/consensus-not-voting,
#        bss:catalog/policy/financial-advice-is-advisory
# Not covered, because undecided: what follows when the preferred price falls outside the limit; a limit with
# no value; a revised price for existing subscribers. See Open questions in capabilities/price-setting.md.
Feature: Price setting

  Scenario: The team sets the product's prices within the team pricing limit
    Given the plans to be priced are defined
    And the team pricing limit is published
    And a price proposal is within the limit
    When the team agrees the proposal by consensus
    Then the proposed prices are the product's prices

  Scenario: A proposed price is not the product's price until the team has agreed it
    Given the Pricing steward has prepared a price proposal
    And the team has not agreed it
    When the product's prices are asked for
    Then the proposal is not given as the product's prices

  Scenario: A price outside the team pricing limit is not set by the team
    Given the team pricing limit is published
    And a price proposal falls outside the limit
    When the proposal is checked against the limit
    Then the proposed price is not the product's price

  Scenario: Pricing advice remains advice
    Given the team has asked Business Support for pricing advice
    And the advice has been given
    When the team decides its prices
    Then the decision is the team's
    And the advice is not an approval
