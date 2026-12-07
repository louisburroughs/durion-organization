# id: tech:catalog/specification/innovation-packaging
# status: draft
# steward: TBD
# capability: tech:capability/innovation-packaging
# sources: ontologies/technical/domain-models/domain-map.md (Packaging & dissemination; purpose; Decisions from review,
#          "How many registers…"),
#          ontologies/technical/domain-models/context-map.md (rows "validated innovations" and "reusable components"),
#          ontologies/technical/domain-models/journey-map.md (Turning agent methods into reusable tooling, stage 5),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; role relations),
#          tech:catalog/contract/cross-context-validation (guarantees 1, 2 and 4),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 7;
#          AI & Agent Engineering 11; Delivery Practices & Tooling 4)
# rules: tech:catalog/policy/one-register-of-recommendations-and-adoptions,
#        tech:catalog/policy/tools-development-sandboxes-are-non-production
# Not covered, because undecided: what a package holds; where packaging falls relative to reuse readiness and the
# licence check; whether packaged innovations other than agent tooling go to Component intake; whether the
# Technical Team's own tooling is a recommendation.
# See Open questions in capabilities/innovation-packaging.md.
Feature: Innovation packaging

  Scenario: An approved package becomes a packaged innovation other teams can pick up
    Given the Innovation generalizer has approved a validation result showing the agent tooling works beyond its originating team
    And a package has been assembled from the validated innovation
    When the Innovation disseminator approves the package
    Then the tooling is a packaged innovation, a reusable asset other teams can pick up
    And it passes to Adoption documentation and to Reusable frameworks & components

  Scenario: An assembled package is not released until the Innovation disseminator approves it
    Given a package has been assembled
    When the Innovation disseminator has not approved it, or declines it
    Then it is not a packaged innovation
    And it reaches no team and no component set

  Scenario: Only a validated innovation is packaged
    Given an item has no approved validation result showing it works beyond its origin
    When it is put forward for packaging
    Then no package is assembled for it

  Scenario: Packaging records nothing in the register and binds no team
    Given a packaged innovation
    When it passes on from Packaging & dissemination
    Then nothing is recorded in the recommendation and adoption register by packaging itself
    And adopting it is each team's own choice, and the Technical Team runs it in no product

  Scenario: A packaged innovation goes towards a standard only through the pattern catalog
    Given a packaged innovation has been released
    When it is put forward as a possible standard
    Then packaging drafts no standard proposal and sends nothing straight to Technical standards
    And the item can go towards a standard proposal only through the pattern catalog, once it is proven in use

  Scenario: Agent tooling follows the full innovation path
    Given agent tooling built from a domain agent method or from another team's process has been validated beyond its origin
    When it is packaged
    Then it also goes through reuse readiness, the licence check, component intake and adoption documentation
    And teams are helped to adopt it in Component adoption support, not in Adoption support
