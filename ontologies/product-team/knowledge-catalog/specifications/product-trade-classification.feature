# id: pt:catalog/specification/product-trade-classification
# status: accepted
# version: 1.0.0
# steward: pt:role/product-engineer
# capability: pt:capability/product-trade-classification
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md (Decisions from review, who owns trade compliance); ontologies/product-team/domain-models/context-map.md; mgmt:catalog/policy/trade-compliance-programme-and-screening-sit-in-compliance; bss:catalog/contract/trade-compliance-advice
# Roles are from the graphs (accepted, approval round 4a). No law, time limit or threshold is stated because none is recorded.
# Not specified because undecided: which product changes call for reclassification; whether Compliance reviews a
#          classification or records it as given; what the programme publishes to classify against; how a request for
#          advice and the advice itself pass between Product engineering and Regulatory & compliance advisory.
Feature: Product trade classification
  Classifying the team's own product for trade compliance from its technical
  characteristics, and keeping the classification current as the product changes.

  # Decision: "each Product Team classifies its own product"; graph mode reason; pt:journey/product-trade-classification stages 2 and 4.
  Scenario: The team classifies its own product from its technical characteristics
    Given the product's technical characteristics are described by the Product engineer
    When a classification is proposed from those characteristics
    And the Product engineer approves it
    Then the team records the approved classification as its product's trade classification

  # Graph mode reason: "a role approves each result because a wrong classification has legal consequences".
  @proposed
  Scenario: A proposed classification that is not approved is not the product's classification
    Given a classification has been proposed for the product
    When the Product engineer has not approved it, or does not accept it
    Then it is not recorded as the product's trade classification
    And it is not passed to Compliance

  # Policy mgmt trade-compliance-programme-and-screening-sit-in-compliance, points 1 to 3; bss contract trade-compliance-advice, guarantees 4 and 5.
  Scenario: Advice informs the classification and the classification stays the team's
    Given the team has asked for trade-compliance advice on how to classify its product
    When the Regulatory advisor's approved advice reaches the team
    Then the Product engineer takes it into account in the classification
    And neither Business Support nor Compliance classifies the product for the team
    And the classification screens nobody and decides no screening result

  # Context-map row: "the product's classification back"; pt:journey/product-trade-classification stage 5.
  Scenario: The approved classification is passed back to Compliance
    Given the team has recorded an approved classification of its product
    When the classification is handed over under the trade-compliance programme
    Then Compliance has the product's current classification

  # Graph description: "keeping the classification current as the product changes"; journey trigger.
  @proposed
  Scenario: The classification is kept current when the characteristics it rests on change
    Given the team has recorded a classification of its product
    And the product's technical characteristics on which it rests have changed
    When the change is described
    Then a classification is proposed again from the changed characteristics
    And it is recorded only once the Product engineer has approved it
