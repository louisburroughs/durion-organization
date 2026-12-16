# id: pt:catalog/specification/product-design-system-upkeep
# status: accepted
# version: 1.0.0
# steward: pt:role/product-designer
# capability: pt:capability/product-design-system-upkeep
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (candidate mode and its reason; roles; pt:journey/design-system-upkeep),
#          ontologies/product-team/domain-models/domain-map.md (Product design & UX; Decisions from review),
#          ontologies/product-team/domain-models/context-map.md (rows "designs" and "design methods & systems"),
#          ontologies/technical/domain-models/domain-map.md (Design systems & UX practices),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 13)
# rules: pt:catalog/policy/team-designs-its-own-product
# Not covered, because undecided: which accessibility requirements bind the product; handing proven patterns
# back to the Technical Team; undoing a change already current.
# See Open questions in capabilities/product-design-system-upkeep.md.
Feature: Product design system upkeep

  # Product Team decisions-steward-survey.md, Product Development 13.
  Scenario: A drafted design system change the Product designer and the Product engineer approve becomes current
    Given a change to the product's design system has been drafted with AI help
    When the Product designer approves the change with the Product engineer
    Then the change is current in the product's design system

  Scenario: A drafted design system change that is not approved does not become current
    Given a change to the product's design system has been drafted
    When the Product designer or the Product engineer declines the change, or either has not approved it
    Then the product's design system stays as it was
    And the change is not passed to Product engineering as a design to implement

  # Product Team decisions-steward-survey.md, Product Development 13.
  Scenario: An approved change reaches engineering only after accessibility review, usability testing and alignment
    Given a design system change has been approved
    And its accessibility review, its usability testing and its alignment with the customer experience are done
    When the change is passed on
    Then it becomes planned work through Work planning in Project management
    And it reaches Product engineering as planned work to implement

  # Product Team decisions-steward-survey.md, Product Development 13.
  Scenario: An approved change whose checks are not done does not reach engineering
    Given a design system change has been approved
    And its accessibility review, usability testing or alignment is not done
    Then it is not passed to Product engineering

  # Product Team decisions-steward-survey.md, Product Development 13.
  Scenario: A clash with the agreed customer experience is settled by team consensus
    Given a design system change clashes with the agreed customer experience
    When the clash is to be settled
    Then the team settles it by consensus

  # Product Team decisions-steward-survey.md, Product Development 13.
  Scenario: With no agreed customer experience, alignment is recorded as not applicable
    Given no customer experience has been agreed for the product
    When a design system change is aligned with the customer experience
    Then the alignment is recorded as not applicable

  Scenario: An inconsistency found in the interface is a finding until a change is approved
    Given checks find a design system inconsistency in the product's interface
    When the inconsistency is reported
    Then a change may be drafted to correct it
    And nothing in the product's design system changes until the Product designer approves that change with the Product engineer

  Scenario: The team chooses whether to take in a shared design system release
    Given the Technical Team has released a version of a shared design system
    When the team updates its own product's design system
    Then the team decides whether and how far to adopt the release
    And no Technical Team approval is asked for, and the Technical Team changes nothing in the product's design system
