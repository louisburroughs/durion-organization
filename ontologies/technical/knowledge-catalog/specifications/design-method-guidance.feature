# id: tech:catalog/specification/design-method-guidance
# status: draft
# steward: TBD
# capability: tech:capability/design-method-guidance
# sources: ontologies/technical/domain-models/domain-map.md (Design systems & UX practices; purpose; Decisions from
#          review, "Who covers design and user experience?" and "Who approves technical standards?"),
#          ontologies/product-team/domain-models/domain-map.md (Product design & UX),
#          ontologies/technical/domain-models/context-map.md and ontologies/product-team/domain-models/context-map.md
#          ("design methods & systems"), ontologies/technical/knowledge-graph/graph.yaml (description, mode, owner)
# rules: none in a catalog (see "Rules it depends on" in the entry)
# Not covered, because undecided: demonstration of a method on a team's own feature and how a team asks; which
# methods are offered; lessons back from teams; recording in the one register; methods involving the product's
# users; withdrawing a superseded method. See Open questions in capabilities/design-method-guidance.md.
Feature: Design method guidance

  Scenario: A design method is offered to Product Teams once the Design system steward has accepted it
    Given a design method has been drafted in Design systems & UX practices
    When the Design system steward accepts it
    Then the design method is offered to every Product Team's Product design & UX

  Scenario: A drafted design method that is not accepted is offered to no team
    Given a design method has been drafted with AI help
    When the Design system steward declines it, or has not accepted it
    Then no Product Team is offered it
    And the design methods already offered are unchanged

  Scenario: A Product Team designs its own feature, using an offered method where it helps
    Given design methods are offered to Product Teams
    And a Product Team is designing the user experience of a feature
    When the Product designer chooses whether to use an offered method
    Then the team designs the feature itself
    And no team is required to use the method

  Scenario: The Technical Team designs nothing in a product
    Given a Product Team is designing the user experience of a feature
    When the Technical Team is asked to design the feature or to approve the team's design
    Then the Technical Team neither designs it nor approves it
    And the design stays the Product Team's own
