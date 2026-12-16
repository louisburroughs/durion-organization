# id: pt:catalog/specification/product-health-assessment
# status: accepted
# version: 1.0.0
# steward: pt:role/continuity-steward
# capability: pt:capability/product-health-assessment
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# rules: mgmt:catalog/policy/team-failure-determination-reserved-to-the-management-team,
#        mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team
# sources: ontologies/product-team/domain-models/domain-map.md ("What the team decides, and what is reserved": declare a
#          team failing; Product succession & continuity);
#          ontologies/product-team/domain-models/context-map.md (row "product health", Product roadmap & improvement to
#          Product succession & continuity);
#          ontologies/management/domain-models/journey-map.md ("Reviewing the product portfolio", stage 1);
#          ontologies/product-team/knowledge-graph/graph.yaml (candidate capability, basis proposal, and its mode);
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 19);
#          ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-30, P-31)
# The steps "the Continuity steward has made it" rest on the graph's candidate mode, its reason and its owner.
# Not specified because undecided: what "sustainable" and "failing" mean (partly settled, fifth open register P-30, P-31); which indicators are computed; whether the team
#          agrees the judgement by consensus; how the judgement reaches the Management Team; what it may say about named
#          members; what follows when the Management Team's view differs.
Feature: Product health assessment
  Judging from roadmap and product results whether the product and its team remain sustainable.

  @proposed
  Scenario: A health judgement is made from the roadmap and product results
    Given the roadmap and the product results are available from Product roadmap & improvement
    And the result indicators have been computed from them
    When the Continuity steward judges whether the product and its team remain sustainable
    Then the health judgement stands with the indicators it rests on
    And a person, not an AI agent, has made the judgement about the team

  @proposed
  Scenario: Computed indicators alone are not a health judgement
    Given the result indicators have been computed
    And the Continuity steward has made no judgement
    When the product's health is relied on
    Then no health judgement stands
    And the indicators are given as indicators only

  Scenario: A judgement that the product or team is not sustainable declares nothing and decides nothing
    Given the Continuity steward has judged that the product or its team does not remain sustainable
    When the health judgement stands
    Then no team has been declared failing
    And whether the team is failing remains for the Management Team to determine
    And no split, recruiting of successors, transfer or retirement has been decided
