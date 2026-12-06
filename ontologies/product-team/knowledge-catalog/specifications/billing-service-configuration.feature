# id: pt:catalog/specification/billing-service-configuration
# status: draft
# steward: TBD
# capability: pt:capability/billing-service-configuration
# sources: ontologies/product-team/domain-models/domain-map.md (Pricing & subscriptions),
#          ontologies/product-team/domain-models/journey-map.md (Introducing or changing prices and plans, stages 5 and 6),
#          ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason)
# rules: pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit, pt:catalog/invariant/consensus-not-voting
# Not covered, because undecided: the split with the Management Team's configuration of the billing service;
# a changed price or plan for existing subscribers; a setup found wrong after customers were billed.
# See Open questions in capabilities/billing-service-configuration.md.
Feature: Billing service configuration (Product Team)

  Scenario: Agreed plans and prices are set up in the billing service
    Given the team has agreed its plans and prices
    And a setup of them in the billing service has been proposed
    When the Pricing steward approves the proposed setup
    Then the plans and prices set up in the billing service are the ones the team agreed

  Scenario: A proposed setup changes nothing until it is approved
    Given a setup of plans and prices in the billing service has been proposed
    And the Pricing steward has not approved it
    When a customer is billed
    Then the customer is billed on the setup as it was before the proposal

  Scenario: A declined setup does not stand
    Given a setup of plans and prices in the billing service has been proposed
    When the Pricing steward declines it
    Then the billing service is unchanged
    And the proposal does not stand

  Scenario: Only what the team has agreed is set up
    Given a price or plan the team has not agreed
    When a setup of it in the billing service is asked for
    Then nothing is set up
