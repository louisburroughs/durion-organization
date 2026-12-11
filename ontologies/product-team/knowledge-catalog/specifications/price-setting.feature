# id: pt:catalog/specification/price-setting
# status: draft
# steward: TBD
# capability: pt:capability/price-setting
# sources: ontologies/product-team/domain-models/domain-map.md (Pricing & subscriptions; delegated and reserved),
#          ontologies/product-team/domain-models/journey-map.md (Introducing or changing prices and plans, stages 3 to 5),
#          ontologies/product-team/knowledge-graph/graph.yaml (mode reason),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 6, 7, 14),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 10)
# rules: pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit, pt:catalog/invariant/consensus-not-voting,
#        bss:catalog/policy/financial-advice-is-advisory
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-022)
# Not covered, because undecided: what the limit measures.
# See Open questions in capabilities/price-setting.md.
Feature: Price setting

  Scenario: Prices and the discount range are agreed together by consensus
    Given a price proposal for a plan names the discount range a role may grant on it
    When the team agrees the proposal by consensus
    Then the plan's prices and its discount range stand together
    And a discount outside the range is not granted without the team's consensus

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

  Scenario: Every price change is agreed by the team's consensus
    Given the Pricing steward proposes a new price or a change to a price
    When the change is to take effect
    Then the team has agreed it by consensus
    And the Pricing steward has not set it alone

  Scenario: A price outside the team pricing limit goes to Governance as a request
    Given the team pricing limit is published
    And a price proposal falls outside the limit
    When the proposal is checked against the limit
    Then the proposed price is not the product's price
    And the team may send it to Governance as a request

  Scenario: Governance's answer approves one price and leaves the limit unchanged
    Given a price outside the team pricing limit has gone to Governance as a request
    When Governance approves it
    Then that one price is approved as a recorded exception
    And the team pricing limit is unchanged
    And a change of the limit is a separate act under Governance's reserved authority, after which prices are re-checked

  Scenario: Prices stand while the limit has no value and are re-checked once it has one
    Given the team pricing limit has no value
    And the team has agreed a price proposal by consensus
    When the proposal is checked against the limit
    Then the agreed prices stand as the product's prices
    And they are marked to be re-checked once Governance publishes a value

  Scenario: A revised price leaves existing customers on their terms until renewal
    Given the team has agreed a revised price
    And customers hold subscriptions on the old price
    When the revised price stands
    Then the existing customers keep their terms until renewal
    And Customer success & accounts moves them at renewal

  Scenario: Pricing advice remains advice
    Given the team has asked Business Support for pricing advice
    And the advice has been given
    When the team decides its prices
    Then the decision is the team's
    And the advice is not an approval

  Scenario: Pricing advice is never a gate
    Given the Pricing steward is preparing a price proposal
    And the team has not asked Business Support for pricing advice, or has asked and has no answer yet
    When the team takes up the proposal
    Then the proposal does not wait for a request or an answer
    And an effect of a pricing option that comes back is labelled "effect of a pricing option" and is not passed on as revenue expectations

  Scenario: A discount's value is capped by the one-purchase dollar figure
    Given a discount within the team pricing limit and the agreed discount range is proposed
    When its value is measured against the dollar figure that caps one purchase a team makes alone
    Then a discount whose value is above that figure is not granted as the product's price
    And while no first operating budget has set the figure, no dollar figure is applied and none is invented
