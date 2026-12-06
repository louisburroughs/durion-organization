# id: pt:catalog/specification/feature-implementation
# status: draft
# steward: TBD
# capability: pt:capability/feature-implementation
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; guidelines/product-ontology/README.md (rule 3, Established); pt:catalog/contract/project-management-to-product-engineering-planned-work; mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management; ontologies/technical/domain-models/journey-map.md
# Roles are candidates from the Product Team graph. No times, dates or thresholds are stated because none is recorded.
# The Product engineer's approval rests on the graph's candidate mode (AI-led and human-approved) and its reason.
# Not specified because undecided: whether a team must follow the Technical Team's method or use its tooling for a
#          mandatory change; how the method and the tooling reach Product engineering; how progress goes back to
#          Project management; what follows a missed fixed date; whether a second review applies to a higher-risk change.
Feature: Feature implementation
  Building and coding the product to the approved catalog and contracts.

  # Graph mode reason: "a role reviews and approves each change before it merges".
  Scenario: A built change stands only once the Product engineer has approved it
    Given a change to the product has been built from planned work
    And the Product engineer has not approved it
    Then the product is unchanged by it
    When the Product engineer approves the change
    Then the change is passed to DevOps as a release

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
    Then the Product engineer's team builds it in its own product
    And the Technical Team makes no change in the product

  # Context map, "Product engineering | DevOps | releases".
  Scenario: Built changes are deployed in DevOps, not here
    Given the Product engineer has approved a built change
    When the change is to reach production
    Then it is deployed through Release deployment in DevOps
    And Feature implementation deploys nothing itself
