# id: pt:catalog/specification/feature-implementation
# status: accepted
# version: 1.0.0
# steward: pt:role/product-engineer
# capability: pt:capability/feature-implementation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; guidelines/product-ontology/README.md (rule 3, Established); pt:catalog/contract/project-management-to-product-engineering-planned-work; mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management; ontologies/technical/domain-models/journey-map.md; ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 3, 7, 9, 14); ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 7)
# Roles are from the Product Team graph (accepted, approval round 4a). No times, dates or thresholds are stated because none is recorded.
# The Product engineer's approval before DevOps rests on Product Development 7.
# Not specified because undecided: how progress goes back to
#          Project management; what follows a missed fixed date; whether a second review applies to a higher-risk change.
Feature: Feature implementation
  Building and coding the product to the approved catalog and contracts.

  # Graph mode reason: "a role reviews and approves each change before it merges";
  # Product Team decisions-steward-survey.md, Product Development 7.
  Scenario: A built change stands only once the Product engineer has approved it
    Given a change to the product has been built from planned work
    And the Product engineer has not approved it
    Then the product is unchanged by it
    When the Product engineer approves the change
    And its automated tests pass
    Then the change is passed to DevOps as a release

  # Product Team decisions-steward-survey.md, Product Development 14.
  Scenario: The build follows a design revised during building
    Given a change is being built to a design
    When the design is revised
    Then the build follows the new version of the design

  # Product Team decisions-steward-survey.md, Product Development 14.
  Scenario: A design held for a known accessibility barrier is not built
    Given a design has a known accessibility barrier
    And the team has recorded no exception for it by consensus
    When the design is to be built
    Then it is not built until the barrier is removed or an exception is recorded

  # Product Team decisions-steward-survey.md, Product Development 3.
  Scenario: A Technical Team method or tooling for a mandatory change is an optional input
    Given the Technical Team offers a method or tooling for a declared mandatory change
    When the team builds the change in its own product
    Then the team decides whether to use the method or the tooling
    And only Management-approved standards bind the team

  # Product Team decisions-steward-survey.md, Product Ontology 7.
  Scenario: The MCP tool catalog is generated only after implementation
    Given an operation of the product is planned but not yet implemented
    When the MCP tool catalog is generated in the pipeline
    Then the operation is not in the catalog until it is implemented

  # Domain map, Product engineering; guidelines rule 3 (Established); journey pt:journey/catalog-first-behavior-change.
  Scenario: Behaviour is built only once the approved catalog and contracts describe it
    Given planned work would make the product behave in a way the approved catalog and contracts do not describe
    When the work is taken up in Product engineering
    Then the behaviour is not built
    And the change is taken to catalog change first

  # Cross-domain contract project-management-to-product-engineering-planned-work.
  Scenario: Only planned work from an approved plan is built
    Given a work plan has been drafted and the members have not approved it
    When Product engineering looks for the work to build
    Then nothing in the draft is taken up as planned work

  # Management policy mandatory-cross-team-change-declared-in-shared-services-management, points 2 and 3;
  # Technical domain map, Decisions from review; tech:journey/mandatory-change-method-supply, stage 6.
  Scenario: A declared mandatory change is built by the team in its own product
    Given the Management Team has declared a mandatory change with its fixed date
    And the team has planned the change into its approved planned work
    When the change is carried out
    Then the team builds it in its own product
    And the Technical Team makes no change in the product

  # Context map, "Product engineering | DevOps | releases"; Product Team decisions-steward-survey.md, Product Development 9.
  Scenario: Built changes are deployed in DevOps, not here
    Given the Product engineer has approved a built change
    When the change is to reach production
    Then it is deployed through Release deployment in DevOps
    And Feature implementation deploys nothing itself
    And a mandatory change counts as carried out only once it is deployed
