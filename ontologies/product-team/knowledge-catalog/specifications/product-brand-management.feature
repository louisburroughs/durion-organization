# id: pt:catalog/specification/product-brand-management
# status: accepted
# version: 1.0.0
# steward: pt:role/product-marketer
# capability: pt:capability/product-brand-management
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (the capability, its description, mode and mode reason, its relation and role edge);
#          ontologies/product-team/domain-models/journey-map.md ("Positioning the product", outcome, stages 4 and 5);
#          ontologies/management/domain-models/domain-map.md (Brand & corporate communications; product brands stay with Product Teams);
#          ontologies/management/domain-models/journey-map.md ("Changing the corporate brand", trigger);
#          pt:catalog/invariant/consensus-not-voting;
#          mgmt:catalog/policy/outside-communications-in-the-corporations-name;
#          mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team;
#          bss:catalog/policy/marketing-and-analytics-methods-and-training-only;
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 12)
# Not specified because undecided: which brand's rules govern material naming both brands; whether a new product
#          brand is notified for IP recording; what a product brand consists of; where a referred press enquiry is
#          answered. See Open questions in capabilities/product-brand-management.md.
# Settled: product marketing passes no disclosure gate (Marketing & Analytics Enablement 9).
Feature: Product brand management
  Creating and looking after the product's own brand,
  beside the Durion Software Solutions corporate brand.

  Scenario: The product brand becomes the team's only by consensus
    Given the Product marketer has shaped a draft product brand beside the corporate brand
    When the team reaches consensus on the draft
    And the consensus is recorded in the Team decision record
    Then the product brand stands as the team's product brand
    And Marketing can use it in its materials and campaigns

  Scenario: Without consensus there is no new product brand
    Given a draft product brand has been put to the team
    When the team does not reach consensus on it
    Then the draft stays a draft
    And no vote or tie-breaker makes it the team's product brand
    And any product brand the team agreed earlier stays as it was

  Scenario: Options produced by AI are not the product brand
    Given AI has produced brand options and checked them for consistency
    When the Product marketer has not chosen an option for the draft
    Then no option is the team's product brand

  Scenario: The corporate brand is changed only in Brand & corporate communications
    Given the product brand would need a change or a new element in the corporate brand
    When the team wants that change
    Then the team asks Brand & corporate communications for it
    And the corporate brand is not changed in the team

  Scenario: The corporate brand's rules do not bind the product brand
    Given the corporate brand has usage rules
    When the Product marketer shapes the product brand
    Then no corporate brand rule is applied to the product brand as a condition

  Scenario: Looking after the product brand assigns no intellectual property
    Given the team has a product brand
    When an assignment of the brand to another party is asked for
    Then nothing is assigned in the team
    And an assignment is left to the Management Team, prepared in Business Support's Intellectual property support
