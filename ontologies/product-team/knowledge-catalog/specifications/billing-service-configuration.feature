# id: pt:catalog/specification/billing-service-configuration
# status: draft
# steward: TBD
# capability: pt:capability/billing-service-configuration
# sources: ontologies/product-team/domain-models/domain-map.md (Pricing & subscriptions),
#          ontologies/product-team/domain-models/journey-map.md (Introducing or changing prices and plans, stages 5 and 6),
#          ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 5, 6, 14)
# rules: pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit, pt:catalog/invariant/consensus-not-voting
# Not covered, because undecided: a configuration found wrong after customers were billed.
# See Open questions in capabilities/billing-service-configuration.md.
Feature: Billing service configuration (Product Team)

  Scenario: Agreed plans and prices are handed over for configuration
    Given the team has agreed its plans and prices by consensus
    And a hand-over of them has been proposed
    When the Pricing steward approves the proposed hand-over
    Then the agreed plans and prices are handed over to Revenue collection & billing operations
    And the hand-over states the plans and prices the team agreed

  Scenario: Revenue collection & billing operations configures without re-checking the price
    Given the team has handed over its agreed plans and prices
    When Revenue collection & billing operations configures them in the billing service
    Then it configures them as a service
    And it does not re-check or approve the price

  Scenario: A proposed hand-over goes nowhere until it is approved
    Given a hand-over of plans and prices has been proposed
    And the Pricing steward has not approved it
    When a customer is billed
    Then the customer is billed on the configuration as it was before the proposal

  Scenario: A declined hand-over does not stand
    Given a hand-over of plans and prices has been proposed
    When the Pricing steward declines it
    Then nothing is handed over
    And the proposal does not stand

  Scenario: Only what the team has agreed is handed over
    Given a price or plan the team has not agreed by consensus
    When a hand-over of it is asked for
    Then nothing is handed over

  Scenario: The team does not configure the billing service itself
    Given the team has agreed a price or plan
    When the price or plan is to be set up in the billing service
    Then the team hands it over
    And Revenue collection & billing operations sets it up
