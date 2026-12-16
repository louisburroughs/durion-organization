# id: pt:catalog/specification/marketing-materials-production
# status: accepted
# version: 1.0.0
# steward: pt:role/product-marketer
# capability: pt:capability/marketing-materials-production
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (the capability, its mode and mode reason, its edges);
#          ontologies/product-team/domain-models/domain-map.md (Marketing; authority table);
#          ontologies/product-team/domain-models/journey-map.md ("Running a marketing campaign", stage 3;
#          "Bringing marketing in line with a change of meaning", stages 2 and 3);
#          pt:catalog/contract/catalog-stewardship-change-control-to-marketing-accurate-positioning;
#          bss:catalog/policy/marketing-and-analytics-methods-and-training-only
# Not specified because undecided: how material in circulation is found after a change of meaning; whether
#          material may name a person.
# Settled: material is checked in Marketing material compliance check (Marketing & Analytics Enablement 8); product
#          marketing passes no disclosure gate (Marketing & Analytics Enablement 9).
#          See Open questions in capabilities/marketing-materials-production.md.
Feature: Marketing materials production
  Producing the team's own marketing content and collateral for the product.

  Scenario: An approved piece of material can be released
    Given a need for a piece of marketing material has been stated
    And a draft piece has been prepared from the published language
    When the Product marketer checks and approves the piece
    Then the piece can be released for the team's marketing

  Scenario: A piece that is not approved is not released
    Given a draft piece of marketing material has been prepared
    And the Product marketer has not approved it
    When the piece is asked for to be released or used in a campaign
    Then the piece is not released
    And it is not used in a campaign

  Scenario: A declined piece does not stand
    Given a draft piece of marketing material has been prepared
    When the Product marketer declines the piece at the check
    Then the draft does not stand
    And any piece approved earlier for the same need stays as it was

  Scenario: Material describes the product only in the published language
    Given the approved catalog is available to Marketing as the published language
    When a piece describes what the product does
    Then it uses only meaning from the approved catalog
    And evidence, a proposal or a draft entry is not described as what the product does

  Scenario: The team produces its own material with Business Support's methods
    Given Business Support has published marketing methods and templates
    When the team needs marketing material for its product
    Then the team produces the material itself
    And Business Support provides methods, templates and training, not the material
