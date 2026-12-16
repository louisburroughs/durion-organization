# id: pt:catalog/specification/billing-integration-operation
# status: accepted
# version: 1.0.0
# steward: pt:role/delivery-engineer
# capability: pt:capability/billing-integration-operation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; ontologies/management/domain-models/context-map.md; ontologies/management/domain-models/journey-map.md; ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 3); ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 20); ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 5); ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-058); ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-19, The Board, 11 December 2026)
# Roles are from the Product Team graph (accepted, approval round 4a). No amounts, periods or thresholds are stated because none is recorded.
# The approval by the Delivery engineer rests on the graph's candidate secondary mode (AI-led and human-approved) and its reason.
# Not specified because undecided: the split between the team's and central billing's configuration; which facts about
#          a customer's means of payment pass through the integration; whether taking in a new release unchanged is a
#          change that needs approval.
Feature: Billing integration operation
  Embedding the standard billing service in the product and keeping the
  integration running.

  # Journeys: pt:journey/lead-to-signed-contract, stage 7; mgmt:journey/subscription-billing-to-cash, stage 1
  # Product Team decisions-steward-survey.md, Go-to-Market 3: Subscription order handling activates the subscription and
  # puts it in place; Billing integration operation only keeps the integration running.
  Scenario: The integration is kept running so that Subscription order handling can put a subscription in place
    Given the standard billing service is embedded in the product and the integration is running
    When Subscription order handling activates a customer's subscription
    Then Subscription order handling puts the subscription in place in the standard billing service through the integration
    And Billing integration operation has not itself activated the subscription or put it in place

  # Management decisions-steward-survey.md, Finance & Investor Relations 5.
  Scenario: A stop or resumption set by central billing is applied automatically and reported back
    Given the integration is running
    And Revenue collection & billing operations has set a customer's service to stop
    When the stop reaches the product's billing integration
    Then the customer's service is stopped in the product automatically
    And the integration reports back to Revenue collection & billing operations that the stop was applied

  # Domain map, Pricing & subscriptions: billing runs through the standard billing service; the Management Team collects revenue centrally.
  # Product Team decisions-steward-survey.md, Product Evolution 20: the one standard billing service, revenue collected centrally.
  Scenario: The integration bills through the standard billing service and collects nothing itself
    Given a customer has an active subscription
    When a subscription fee falls due
    Then the fee is billed through the one standard billing service
    And no revenue is collected by the product or by a role of the Product Team

  # Decisions from review: "Who stops and resumes service on non-payment, and who tells the customer?"
  # Management decisions-steward-survey.md, Finance & Investor Relations 5.
  Scenario: No role of the Product Team decides a stop or resumption for non-payment
    Given a customer has not paid a subscription fee
    When service is stopped or resumed for non-payment
    Then the stop or resumption was set by Revenue collection & billing operations
    And the product's billing integration applied it automatically
    And no role of the Product Team has decided to stop or resume it

  # P-33 (draft, needs evidence); fourth open register pt4-058 option (b): central billing counts the 4 hours and raises the incident.
  Scenario: A resumption still pending 4 hours after payment is confirmed is raised as an incident by central billing
    Given Revenue collection & billing operations has set a customer's service to resume after payment was confirmed
    And the resumption could not be applied in the product
    Then the report back to Revenue collection & billing operations says so straight away
    When 4 hours have passed since the payment was confirmed and the resumption is still pending for a cause on the product side
    Then Revenue collection & billing operations raises the incident
    And the team handles it in Incident response like any other incident
    And the product side has kept no separate clock

  # P-19 option A (The Board, 11 December 2026): Durion holds no payment card data.
  Scenario: No payment card data is held in the product
    Given a customer pays through the third-party billing provider
    When the integration handles the customer's billing
    Then no card number, security code or other card authentication data enters the product's stores, logs or AI-agent context
    And at most the provider's reference token, the last four digits and the card type are held, only where a report needs them

  # Graph mode reason: changes touch customers' money, so a role approves each one.
  @proposed
  Scenario: A change to the integration takes effect only once the Delivery engineer has approved it
    Given a change to the embedded billing integration has been drafted
    And the Delivery engineer has not approved it
    Then the integration bills as it did before the draft
    When the Delivery engineer approves the change
    Then the integration carries the change
