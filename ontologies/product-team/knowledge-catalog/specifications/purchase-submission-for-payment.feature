# id: pt:catalog/specification/purchase-submission-for-payment
# status: accepted
# version: 1.0.0
# steward: pt:role/team-purchasing-coordinator
# capability: pt:capability/purchase-submission-for-payment
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/management/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; mgmt:catalog/contract/team-purchase-payment
# Roles are from the graph, accepted in approval round 4a. No amount or limit value is stated because none is recorded.
# Not specified because undecided: payment due before anything is received; where the supplier's invoice is
#          matched; a partial or disputed delivery; who may confirm receipt; anything coming back from Payables.
Feature: Purchase submission for payment
  Confirming what was received and passing the team's purchases to the
  Management Team's Payables to be paid.

  # Journey: bss:journey/recruiting-partner-engagement, stage 6; Product Team journey "Buying for the product", stage 5
  @proposed
  Scenario: A purchase whose receipt is confirmed is passed to Payables
    Given the Product Team has placed an order within its limits
    And the Team purchasing coordinator has confirmed that what was ordered was received
    When the purchase is submitted for payment
    Then the purchase is passed to Payables for payment
    And it names the supplier, the amount and the team

  # Graph description: confirming what was received comes with passing the purchase on
  Scenario: A purchase whose receipt is not confirmed is not passed on
    Given the Product Team has placed an order within its limits
    And receipt of what was ordered has not been confirmed
    When the purchase is submitted for payment
    Then nothing is passed to Payables

  # Domain map: "The Management Team's Payables pays"
  Scenario: The team passes its purchase on and pays nothing itself
    Given a purchase of the Product Team has been passed to Payables
    Then the supplier is paid by Payables and not by the team

  # Context-map design rule; mgmt contract team-purchase-payment, guarantee 2
  Scenario: Passing a purchase on asks for no approval of the team's choice
    Given a purchase of the Product Team has been passed to Payables
    Then the choice of supplier and of what was bought remains the team's

  # Decision: P-37 (third open register); pt4-049 (fourth open register); pt5-039 (fifth open register)
  Scenario: A supplier invoice for an ended product is still passed to Payables
    Given the product has ended
    And a supplier invoice for it reaches central accounting
    When the invoice arrives within the window Period close sets
    Then it is passed to Payables and booked to the product's closing accounts
    And an invoice that arrives after the window is passed to Payables and booked as Period close decides
