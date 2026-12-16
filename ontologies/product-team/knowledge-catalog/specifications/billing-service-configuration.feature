# id: pt:catalog/specification/billing-service-configuration
# status: accepted
# version: 1.0.0
# steward: pt:role/pricing-steward
# capability: pt:capability/billing-service-configuration
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/domain-models/domain-map.md (Pricing & subscriptions),
#          ontologies/product-team/domain-models/journey-map.md (Introducing or changing prices and plans, stages 5 and 6),
#          ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 5, 6, 14),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 15),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 3),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-030),
#          ontologies/management/domain-models/reviews/open-register-2/register-product-team.md (pt2-035)
# rules: pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit, pt:catalog/invariant/consensus-not-voting
# Not covered, because undecided: a configuration found wrong after customers were billed.
# See Open questions in capabilities/billing-service-configuration.md.
# Label "Agreed price and plan handover" (open register pt-071); the id is unchanged.
Feature: Agreed price and plan handover

  Scenario: Agreed plans and prices are handed over for configuration
    Given the team has agreed its plans and prices by consensus
    And a hand-over of them has been proposed
    When the Pricing steward approves the proposed hand-over
    Then the agreed plans and prices are handed over to Revenue collection & billing operations
    And the hand-over states the plans and prices the team agreed

  Scenario: The agreed plans and prices are configured without a re-check of the price
    Given the team has handed over its agreed plans and prices
    When they are configured in the billing service in Revenue collection & billing operations
    Then they are configured as a service
    And the price is not re-checked or approved there

  @proposed
  Scenario: A proposed hand-over goes nowhere until it is approved
    Given a hand-over of plans and prices has been proposed
    And the Pricing steward has not approved it
    When a customer is billed
    Then the customer is billed on the configuration as it was before the proposal

  @proposed
  Scenario: A declined hand-over does not stand
    Given a hand-over of plans and prices has been proposed
    When the Pricing steward declines it
    Then nothing is handed over
    And the proposal does not stand

  Scenario: Only what the team has agreed is handed over
    Given a price or plan the team has not agreed by consensus
    When a hand-over of it is asked for
    Then nothing is handed over

  Scenario: A first fee within the approved offering runs unattended
    Given the handed-over price and plan are the approved offering
    And the paying customer starts a first fee within that offering
    When the first fee is collected
    Then no person needs to confirm it

  Scenario: A start outside the approved offering goes to a person
    Given the approved offering is configured in the billing service
    When a customer starts a first fee outside that offering
    Then it is not charged unattended
    And a person confirms it

  Scenario: A charge above an optional cap is confirmed by a person
    Given the owner of billing has set an optional cap in the Management Team's billing service configuration
    When a charge above the cap is to be made
    Then a person confirms it before it takes effect
    And the cap is an exception threshold and not a second pricing limit

  Scenario: An effect beyond the approved offering is confirmed by a person
    Given the approved offering is configured in the billing service
    When a refund, a write-off or a charge outside the plan is to be made
    Then a person confirms it before it takes effect

  Scenario: The team does not configure the billing service itself
    Given the team has agreed a price or plan
    When the price or plan is to be set up in the billing service
    Then the team hands it over
    And it is set up in Revenue collection & billing operations

  Scenario: The acceptance of the hand-over is received and held
    Given the team has handed over its agreed plans and prices
    When the acceptance comes back from Revenue collection & billing operations that they are configured, or the hand-over is returned from there with reasons
    Then the acceptance or the return is held with the hand-over
    And a hand-over returned with reasons is not held as accepted
    And Sales readiness confirmation can read it
