# id: pt:catalog/specification/billing-integration-operation
# status: draft
# steward: TBD
# capability: pt:capability/billing-integration-operation
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; ontologies/management/domain-models/context-map.md; ontologies/management/domain-models/journey-map.md
# Roles are candidates from the Product Team graph. No amounts, periods or thresholds are stated because none is recorded.
# The approval by the Delivery engineer rests on the graph's candidate secondary mode (AI-led and human-approved) and its reason.
# Not specified because undecided: what happens when the standard billing service cannot be reached; the split between
#          the team's and central billing's configuration; which facts about a customer's means of payment pass through
#          the integration; whether taking in a new release unchanged is a change that needs approval.
Feature: Billing integration operation
  Embedding the standard billing service in the product and keeping the
  integration running.

  # Journeys: pt:journey/lead-to-signed-contract, stage 7; mgmt:journey/subscription-billing-to-cash, stage 1
  Scenario: A new customer's subscription is put in place in the standard billing service
    Given the standard billing service is embedded in the product and the integration is running
    And a subscription order for the customer has come from Subscription order handling
    When the subscription is activated
    Then the customer's subscription is in place in the standard billing service
    And billing data from the product's embedded billing is available to Revenue collection & billing operations

  # Domain map, Pricing & subscriptions: billing runs through the standard billing service; the Management Team collects revenue centrally.
  Scenario: The integration bills through the standard billing service and collects nothing itself
    Given a customer has an active subscription
    When a subscription fee falls due
    Then the fee is billed through the standard billing service
    And no revenue is collected by the product or by a role of the Product Team

  # Decisions from review: "Who stops and resumes service on non-payment, and who tells the customer?"
  Scenario: No role of the Product Team stops or resumes service for non-payment
    Given a customer has not paid a subscription fee
    When service is stopped or resumed for non-payment
    Then it is stopped or resumed by Revenue collection & billing operations
    And no role of the Product Team has acted to stop or resume it

  # Graph mode reason: changes touch customers' money, so a role approves each one.
  Scenario: A change to the integration takes effect only once the Delivery engineer has approved it
    Given a change to the embedded billing integration has been drafted
    And the Delivery engineer has not approved it
    Then the integration bills as it did before the draft
    When the Delivery engineer approves the change
    Then the integration carries the change
