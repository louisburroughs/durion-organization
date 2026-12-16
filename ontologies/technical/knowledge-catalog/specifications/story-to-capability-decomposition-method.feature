# id: tech:catalog/specification/story-to-capability-decomposition-method
# status: accepted
# version: 1.0.0
# steward: tech:role/specification-practice-coach
# capability: tech:capability/story-to-capability-decomposition-method
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 3 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Specification & contract methods; purpose
#          "Demonstrate, don't police"),
#          ontologies/technical/domain-models/context-map.md (Product Teams, "specification & contract templates";
#          section 1, "specification practice"; section 2, open host service),
#          ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stage 12),
#          ontologies/technical/domain-models/journey-map.md (Releasing specification and contract methods, stages 2
#          and 5),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason, roles; candidate),
#          guidelines/product-ontology/02-lifecycle.md (phase 3), 08-how-to-build.md (step 15), README.md (rules 5, 20)
# rules: tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
# Not covered, because undecided: how an existing product's stories that describe screens or endpoints, or that
# disagree with its code and decision records, are treated; whether the method becomes a guideline; its division
# with Reverse engineer existing product; notice of a revision. See Open questions in
# capabilities/story-to-capability-decomposition-method.md.
Feature: Story-to-capability decomposition method

  @proposed
  Scenario: A drafted revision becomes the method only once the Specification practice coach approves it
    Given a need to change the template for turning user stories into capabilities has been found
    And an AI agent has drafted a revised method and template from worked examples
    When the Specification practice coach approves the revision
    Then the revised method and template are offered to the Product Teams
    And the method approved before is replaced

  @proposed
  Scenario: A declined revision leaves the method as it was
    Given an AI agent has drafted a revised method and template
    When the Specification practice coach declines the revision
    Then nothing is offered to the Product Teams
    And the method approved before stands

  @proposed
  Scenario: The method follows the guidelines' meaning of a capability
    Given a revised method is drafted
    When the Ontology methodologist checks it against the domain decomposition
    Then the method groups user stories into capabilities that are things the business can do, not screens or endpoints
    And each capability it yields belongs to one subdomain of the team's domain model

  Scenario: The method is offered, not imposed, and the team decides its own capabilities
    Given a Product Team is organizing the capabilities of the product it already runs
    When it takes up the method and templates
    Then the team groups its own stories and its stewards decide the capabilities
    And the method has approved no capability of the team's and required nothing of it
