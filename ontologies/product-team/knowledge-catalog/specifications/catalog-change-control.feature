# id: pt:catalog/specification/catalog-change-control
# status: draft
# steward: TBD
# capability: pt:capability/catalog-change-control
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason);
#          ontologies/product-team/domain-models/journey-map.md (Delivering a product feature, stage 2;
#          Changing product behavior through the catalog first, stages 3 and 4); guidelines/product-ontology/03-knowledge-authority.md
# rules: pt:catalog/policy/catalog-updated-before-behavior-changes
# Not covered, because undecided: who approves a change of meaning (Catalog steward or the team by consensus);
# what follows when the validation tooling finds a fault; where the line falls between a change of meaning and
# an ordinary fix. See Open questions in capabilities/catalog-change-control.md.
Feature: Catalog change control

  Scenario: The catalog is updated before the product's behaviour changes
    Given a change of meaning has been approved
    When the catalog is updated
    Then the catalog records the change
    And contracts, tests, code and tool metadata are updated only after it

  Scenario: A catalog update stands only once the Catalog steward has approved it
    Given an update to the catalog has been prepared
    When the Catalog steward has not approved it
    Then the update does not stand
    And the catalog is unchanged

  Scenario: The updated ontology is checked with the validation tooling
    Given an update to the catalog has been prepared
    When the ontology is checked with the validation tooling
    Then the result of the checks is before the Catalog steward when the update is put for approval

  Scenario: Planned work is not built on behaviour the catalog does not describe
    Given planned work has reached the team
    And it needs behaviour the approved catalog and contracts do not describe
    When the team confirms whether the catalog and contracts are ready
    Then they are not confirmed ready
    And the behaviour is not built until the catalog has been updated

  Scenario: An ordinary implementation fix needs no catalog change
    Given a fix to the product changes no business meaning
    When the team considers whether the catalog must change first
    Then no change to the catalog is needed for it
