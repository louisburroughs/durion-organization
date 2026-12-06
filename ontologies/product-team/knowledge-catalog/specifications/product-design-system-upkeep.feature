# id: pt:catalog/specification/product-design-system-upkeep
# status: draft
# steward: TBD
# capability: pt:capability/product-design-system-upkeep
# sources: ontologies/product-team/knowledge-graph/graph.yaml (candidate mode and its reason; roles; pt:journey/design-system-upkeep),
#          ontologies/product-team/domain-models/domain-map.md (Product design & UX; Decisions from review),
#          ontologies/product-team/domain-models/context-map.md (rows "designs" and "design methods & systems"),
#          ontologies/technical/domain-models/domain-map.md (Design systems & UX practices)
# rules: pt:catalog/policy/team-designs-its-own-product
# Not covered, because undecided: whether anyone besides the Product designer must approve a change;
# which accessibility requirements bind the product; handing proven patterns back to the Technical Team;
# undoing a change already current. See Open questions in capabilities/product-design-system-upkeep.md.
Feature: Product design system upkeep

  Scenario: A drafted design system change the Product designer approves becomes current
    Given a change to the product's design system has been drafted with AI help
    When the Product designer approves the change
    Then the change is current in the product's design system
    And it is available to Product engineering to implement in the product

  Scenario: A drafted design system change that is not approved does not become current
    Given a change to the product's design system has been drafted
    When the Product designer declines the change, or has not approved it
    Then the product's design system stays as it was
    And the change is not passed to Product engineering as a design to implement

  Scenario: An inconsistency found in the interface is a finding until a change is approved
    Given checks find a design system inconsistency in the product's interface
    When the inconsistency is reported
    Then a change may be drafted to correct it
    And nothing in the product's design system changes until the Product designer approves that change

  Scenario: The team chooses whether to take in a shared design system release
    Given the Technical Team has released a version of a shared design system
    When the team updates its own product's design system
    Then the team decides whether and how far to adopt the release
    And no Technical Team approval is asked for, and the Technical Team changes nothing in the product's design system
