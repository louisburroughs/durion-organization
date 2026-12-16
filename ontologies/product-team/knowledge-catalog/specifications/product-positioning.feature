# id: pt:catalog/specification/product-positioning
# status: accepted
# version: 1.0.0
# steward: pt:role/product-marketer
# capability: pt:capability/product-positioning
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (the capability, its mode and mode reason, its role edges);
#          ontologies/product-team/domain-models/domain-map.md (Marketing; authority table);
#          ontologies/product-team/domain-models/journey-map.md ("Positioning the product", stages 2, 3 and 5);
#          pt:catalog/invariant/consensus-not-voting;
#          pt:catalog/contract/catalog-stewardship-change-control-to-marketing-accurate-positioning;
#          bss:catalog/policy/marketing-and-analytics-methods-and-training-only
# Settled (open-register pt-110): corporate brand rules do not bind a product brand (Go-to-Market 12).
# Not specified because undecided: what a positioning must state; whether a market study is a condition; what
#          happens to material in circulation when the positioning changes.
# Settled: product marketing passes no disclosure gate (Marketing & Analytics Enablement 9).
#          See Open questions in capabilities/product-positioning.md.
Feature: Product positioning
  Defining who the product is for and how it is described,
  using the approved language of the product ontology.

  Scenario: The positioning becomes the team's only by consensus
    Given the Product marketer has drafted a positioning stating who the product is for and how it is described
    When the team reaches consensus on the draft
    Then the positioning stands as the team's positioning
    And Marketing can use it in its materials and campaigns

  Scenario: Without consensus there is no new positioning
    Given a draft positioning has been put to the team
    When the team does not reach consensus on it
    Then the draft stays a draft
    And no vote or tie-breaker makes it the team's positioning
    And any positioning the team agreed earlier stays as it was

  Scenario: Options drafted by AI are not the positioning
    Given AI has drafted positioning options from the published language
    When the Product marketer has not chosen an option for the draft
    Then no option is the team's positioning

  Scenario: The positioning describes the product only in the published language
    Given the approved catalog is available to Marketing as the published language
    When the positioning describes what the product does
    Then it uses only meaning from the approved catalog
    And evidence, a proposal or a draft entry is not described as what the product does

  Scenario: The team positions its own product with Business Support's methods
    Given Business Support has published marketing methods
    When the team needs a positioning for its product
    Then the team drafts and agrees the positioning itself
    And Business Support provides methods and training, not the positioning
