# id: pt:catalog/specification/product-p-l-review
# status: accepted
# version: 1.0.0
# steward: pt:role/team-finance-steward
# capability: pt:capability/product-p-l-review
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; pt:catalog/invariant/consensus-not-voting; bss:catalog/contract/product-results-explanation; bss:catalog/policy/financial-advice-is-advisory
# Roles are from the graph, accepted in approval round 4a. No figures, lines or periods are stated because none is recorded.
# Not specified because undecided: reading the books directly; what follows a reading found wrong at review.
# Not specified here because decided elsewhere: a disputed figure stays as reported (scenario "Reading the P&L
#          changes none of its figures") and goes to Product economics & profit participation (Financial
#          Advisory 9, wide reading; open register 2, Q-095, 10 December 2026; Business Support's
#          product-results-explanation specifies it); the reading reaches Product results reporting as
#          "The team's P&L" (Product Evolution 19).
Feature: Product P&L review
  Reading and interpreting the product's profit and loss from the books the
  Management Team keeps, so the team can act on it.

  # Journeys: pt:journey/product-p-l-review, stages 2 and 3; pt:journey/product-results-and-portfolio-exchange, stage 1
  # Mode (graph, candidate): AI-autonomous, reviewed afterwards
  @proposed
  Scenario: The team's product P&L for a closed period is read and interpreted
    Given the Management Team has closed the period
    And the Business Support Team has reported and explained the team's product P&L for the period
    When the product P&L is reviewed
    Then the team has a reading of its product's results for the period and what drove them
    And the Team finance steward can review the reading after it is made

  # Journey: pt:journey/product-p-l-review, trigger
  Scenario: No reading is made before the product P&L for the period is available
    Given the period is not closed, or the Business Support Team has not explained the product P&L for it
    When a reading of the product P&L for that period is asked for
    Then no reading is made for that period

  # Domain map: "The Management Team keeps the books"; bss contracts/product-results-explanation, guarantee 3
  Scenario: Reading the P&L changes none of its figures
    Given the team has a reading of its product P&L for the period
    Then the figures stay as the Business Support Team reported them
    And the team books stay as the Management Team keeps them

  # Rule: pt invariants/consensus-not-voting; journey pt:journey/product-p-l-review, stage 4
  Scenario: The reading decides nothing for the team
    Given the team has a reading of its product P&L for the period
    When the team considers what to do about its results
    Then any action is agreed only by the Product Team's consensus
    And neither the reading, a vote nor a tie-breaker makes an action the team's decision
