# id: tech:catalog/specification/innovation-packaging
# status: accepted
# version: 1.0.0
# steward: tech:role/innovation-disseminator
# capability: tech:capability/innovation-packaging
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Packaging & dissemination; purpose; Decisions from review,
#          "How many registers…"),
#          ontologies/technical/domain-models/context-map.md (rows "validated innovations" and "reusable components"),
#          ontologies/technical/domain-models/journey-map.md (Turning agent methods into reusable tooling, stage 5),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; role relations),
#          tech:catalog/contract/cross-context-validation (guarantees 1, 2 and 4),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 7;
#          AI & Agent Engineering 11; Delivery Practices & Tooling 4),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-046, tech-045),
#          ontologies/management/domain-models/reviews/open-register-3/BOARD-ANSWERS.md (R-47: who approves a withdrawal)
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

  @proposed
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

  @proposed
  Scenario: A packaged innovation outside the maintained reusable set is corrected only on approval
    Given a packaged innovation is not in the maintained reusable set
    And adopters have been told of a fault in it
    When a correction is proposed
    Then the packaged innovation is corrected only once the Innovation disseminator has approved the correction

  Scenario: A packaged innovation outside the maintained reusable set is withdrawn only on approval
    Given a packaged innovation is not in the maintained reusable set
    When the Innovation disseminator proposes its withdrawal
    Then it is withdrawn only once the Innovation generalizer has approved the withdrawal
    And the Innovation disseminator does not approve its own proposal

  Scenario: A packaged innovation in the maintained set is not corrected here
    Given a packaged innovation is in the maintained reusable set
    When a correction or withdrawal is asked for in Innovation packaging
    Then nothing is corrected or withdrawn there
    And the request goes through Component advisory and withdrawal

  Scenario: Agent tooling follows the full innovation path
    Given agent tooling built from a domain agent method or from another team's process has been validated beyond its origin
    When it is packaged
    Then it also goes through reuse readiness, the licence check, component intake and adoption documentation
    And teams are helped to adopt it in Component adoption support, not in Adoption support
