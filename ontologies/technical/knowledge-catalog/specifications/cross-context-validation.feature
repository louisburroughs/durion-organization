# id: tech:catalog/specification/cross-context-validation
# status: accepted
# version: 1.0.0
# steward: tech:role/innovation-generalizer
# capability: tech:capability/cross-context-validation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Generalization & validation; purpose; scope decision
#          "Production operations"; Decisions from review, "Lab environments"),
#          ontologies/technical/domain-models/context-map.md (row "validated innovations"),
#          ontologies/technical/domain-models/journey-map.md (Turning agent methods into reusable tooling, stage 4),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; role relations),
#          tech:catalog/contract/non-production-isolation (guarantees 1, 2 and 4),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 15),
#          guidelines/product-ontology/README.md (rule 5),
#          ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 11 and 12;
#          Delivery Practices & Tooling 4; Experimentation & Innovation 14),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-126),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-70, P-77, P-78)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production
# Not covered, because undecided: what happens to an item other than agent tooling that does not hold up.
# See Open questions in capabilities/cross-context-validation.md.
Feature: Cross-context validation

  Scenario: An approved validation result passes a validated innovation on for packaging
    Given agent tooling built and tested in a tools-development sandbox is to be validated beyond its originating team
    And trials have been run in other contexts and a validation result has been prepared
    When the Innovation generalizer approves the validation result
    Then the result states where the tooling was shown to work beyond its origin and where it was not
    And tooling shown to work passes to Packaging & dissemination as a validated innovation

  @proposed
  Scenario: A prepared validation result is not a validation until the Innovation generalizer approves it
    Given a validation result has been prepared
    When the Innovation generalizer has not approved it, or declines it
    Then the item is not a validated innovation
    And nothing passes to Packaging & dissemination on that result

  Scenario: The Technical Team validates only in its isolated tools-development sandboxes, never in production
    Given an item is to be validated
    When a validation run is asked for in production or in a product's production environment
    Then no validation runs there
    And the Technical Team's validation runs only in a tools-development sandbox kept separate from production and from Product Teams' sandboxes

  Scenario: A validation run takes place in a Product Team's own sandbox only at that team's choice
    Given a generalized innovation is to be validated beyond its origin
    And a willing Product Team has chosen to host a validation run in its own product-development sandbox
    When the run takes place there
    Then the Product Team runs it and Generalization & validation supplies the item and the checks
    And customer data is used only as Business Support's privacy rules allow
    And the run adds no step before the team's innovation sharing

  Scenario: An item not shown to work beyond its origin is not handed on
    Given the Innovation generalizer has approved a validation result
    When the result does not show the item working beyond its origin
    Then the item is not handed to Packaging & dissemination as a validated innovation

  Scenario: Agent tooling is checked for leaving meaning to human stewards in other teams' contexts
    Given agent tooling is being validated beyond its originating team
    When trials are run in another team's context
    Then the validation result states whether the tooling still leaves meaning to that team's human stewards
    And tooling shown to decide meaning itself in that context is not shown to work there

  Scenario: Agent tooling counts as working beyond its origin only in use beyond its origin team
    Given agent tooling was built from a domain agent method or from another team's process
    And it is not in use by at least one Product Team other than its origin team
    When a validation result is to show it working beyond its origin
    Then the result does not show it working beyond its origin

  Scenario: Agent tooling not shown to work beyond its origin is returned
    Given the Innovation generalizer has approved a validation result for agent tooling
    When the result does not show the tooling working beyond its origin
    Then the tooling is returned to Automation & agent tooling
    And it does not go on to Reuse readiness assessment

  Scenario: Agent tooling shown to work goes on to reuse readiness
    Given the Innovation generalizer has approved a validation result for agent tooling
    When the result shows the tooling working beyond its origin
    Then the tooling goes on to Reuse readiness assessment

  Scenario: No customer or personal data is used in a validation run in a Technical Team sandbox
    Given a validation run in a Technical Team sandbox would use customer or personal data
    When the run is set up
    Then the data is not used in the run
    And the run uses only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts

  Scenario: An item counts as working beyond its origin only in two other products
    Given an item was found in one team's product
    And it has passed in only one product other than the origin team's
    When a validation result is to show it working beyond its origin
    Then the result does not show it working beyond its origin
    And it shows that only once the item has passed in at least two products other than the origin team's, each with its own ontology, at least one of them a real Product Team's product
