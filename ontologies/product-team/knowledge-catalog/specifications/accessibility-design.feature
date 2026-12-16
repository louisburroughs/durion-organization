# id: pt:catalog/specification/accessibility-design
# status: accepted
# version: 1.0.0
# steward: pt:role/product-designer
# capability: pt:capability/accessibility-design
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (candidate mode and its reason; roles),
#          ontologies/product-team/domain-models/domain-map.md (Product design & UX; Decisions from review),
#          ontologies/technical/domain-models/domain-map.md (Design systems & UX practices),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 14)
# rules: pt:catalog/policy/team-designs-its-own-product
# Not covered, because undecided: which accessibility requirements bind the product (depends on where
# its customers are), and so where an exception is possible; help content.
# See Open questions in capabilities/accessibility-design.md.
Feature: Accessibility design

  Scenario: The Product designer records an accessibility review of a design
    Given the Product designer has drafted a design of the product's interface
    When the design is reviewed for people with disabilities
    Then an accessibility review of the design is recorded
    And it states what automated checks found and the barriers the Product designer judged

  Scenario: A passing automated check alone does not make a design accessible
    Given automated accessibility checks find no problem in a design
    And the Product designer has not judged the design
    When the design's accessibility is looked for
    Then the design is not recorded as reviewed for accessibility

  Scenario: A barrier found in a design is recorded against it
    Given a design would keep people with a disability from using part of the product
    When the Product designer reviews the design
    Then the barrier is recorded against the design
    And the design is not recorded as free of barriers while it stands

  Scenario: The team designs accessibility into its own product
    Given the Technical Team supplies accessibility practice
    When the team reviews its design for accessibility
    Then the review is the team's own
    And the Technical Team's practice is used where it helps, without the Technical Team's approval

  # Product Team decisions-steward-survey.md, Product Development 14.
  Scenario: A known accessibility barrier holds the design
    Given a barrier is recorded against a design
    And no exception is recorded for it
    When the design is to be built
    Then the design is held until the barrier is removed

  # Product Team decisions-steward-survey.md, Product Development 14.
  Scenario: The team may record an exception by consensus where no legal obligation applies
    Given a barrier is recorded against a design
    And no legal accessibility obligation applies to it
    When the team agrees by consensus to build the design with the barrier
    Then the exception is recorded against the design
    And the design may be built

  # Product Team decisions-steward-survey.md, Product Development 14.
  Scenario: No exception is recorded where a legal accessibility obligation applies
    Given a barrier is recorded against a design
    And a legal accessibility obligation applies to it
    When an exception is asked for
    Then no exception is recorded
    And the design stays held until the barrier is removed
