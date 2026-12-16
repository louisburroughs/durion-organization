# id: tech:catalog/specification/capacity-planning-practice
# status: accepted
# version: 1.0.0
# steward: tech:role/reliability-practice-engineer
# capability: tech:capability/capacity-planning-practice
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Reliability & observability practices; purpose,
#          "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decisions "DevOps, CI/CD &
#          reliability" and "Production operations"),
#          ontologies/product-team/domain-models/context-map.md (section 4, "The Technical Team runs nothing for the team"),
#          ontologies/technical/domain-models/journey-map.md (Adopting capacity planning practice, stages 1 to 3),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate mode and reason; candidate roles),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 1)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        pt:catalog/invariant/consensus-not-voting
# Not covered, because undecided: what prompts a practice and what is checked before approval; what a practice may
# say about the periods a plan covers. See Open questions in capabilities/capacity-planning-practice.md.
Feature: Capacity planning practice

  @proposed
  Scenario: A capacity planning practice is offered only once the Reliability practice engineer has approved it
    Given a practice and tooling for forecasting load, planning capacity and its cost and comparing actual use with the forecast have been drafted with AI
    When the Reliability practice engineer approves the practice
    Then the practice and its tooling are offered to every Product Team
    And they reach the team's SRE on the row "reliability and observability practices & tooling"
    And DevOps reads them through SRE and the row "pipeline tooling, CI checks"

  @proposed
  Scenario: A drafted practice that is not approved, or is declined, is offered to no team
    Given a capacity planning practice has been drafted
    When the Reliability practice engineer has not approved it, or declines it
    Then the practice is offered to no Product Team
    And the practices already offered are unchanged

  Scenario: A Product Team forecasts its load and plans its capacity itself
    Given a capacity planning practice and its tooling are offered
    When a Product Team takes them up
    Then the team's Delivery engineer plans the product's capacity and its cost and the team's Site reliability engineer supplies the load measurements
    And the comparison of actual use with the forecast is computed in the team's own environment
    And the Technical Team forecasts no product's load, plans no product's capacity and runs nothing in production

  Scenario: An offered practice binds no team and sets no budget
    Given a capacity planning practice is offered
    When a Product Team plans its capacity without it, or uses its capacity plan in its budget
    Then the team is not required to use the practice
    And the team's operating budget changes only by the team's consensus
