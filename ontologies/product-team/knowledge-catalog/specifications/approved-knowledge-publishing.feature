# id: pt:catalog/specification/approved-knowledge-publishing
# status: accepted
# version: 1.0.0
# steward: pt:role/catalog-steward
# capability: pt:capability/approved-knowledge-publishing
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# rules: none in a catalog. Rests on the product ontology guidelines, rules 2, 3 and 15 (Established), which are not
#        catalog entries.
# sources: ontologies/product-team/knowledge-graph/graph.yaml (candidate capability, its description and mode reason);
#          ontologies/product-team/domain-models/context-map.md (rows "grounded answers", "accurate positioning",
#          "approved knowledge"; Published language);
#          ontologies/product-team/domain-models/journey-map.md (pt:journey/meaning-approval, stages 5 and 6;
#          pt:journey/catalog-first-behavior-change, stage 8);
#          guidelines/product-ontology/README.md and 03-knowledge-authority.md;
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 16)
# Decided 7 December 2026 (Product Evolution 16): a change of meaning's version is recorded at approval, before
#          publishing, in every journey, and it is in force from release.
# Decided 10 December 2026 (third open register): the capability does nothing of its own in a product transfer
#          (pt3-043.3); the Catalog steward brings meaning to approval and the team approves (R-44).
# Not specified because undecided: what content may be published outside the team and how; what becomes of material
#          already written from an entry that is later corrected or retired.
Feature: Approved knowledge publishing
  Making the approved catalog available as the product's published language for support, marketing and customer
  education.

  Scenario: An approved entry becomes part of the published language
    Given an entry of the catalog has been approved
    And its version has been recorded in the catalog version history
    When the approved catalog is published
    Then the entry is part of the product's published language
    And the published language is available to Customer support, Marketing and Customer onboarding & education

  Scenario: An entry that is not approved is not published
    Given a term has been proposed and its meaning has not been approved
    When the approved catalog is published
    Then the proposed term is not part of the published language
    And it remains evidence or a proposal until its meaning is approved

  Scenario: Publishing adds no meaning
    Given an entry of the catalog has been approved
    When the approved catalog is published
    Then the published language states the approved meaning unchanged
    And a change to the meaning is made only through Catalog stewardship & change control

  @proposed
  Scenario: The published language follows a change of approved meaning
    Given the approved meaning of a rule has changed in the catalog
    And the new version has been recorded in the catalog version history
    When the approved catalog is published
    Then the published language states the changed meaning
    And Customer support, Marketing and Customer onboarding & education can tell that the published language has changed

  # Basis: steward survey, Product Evolution 16
  Scenario: Published meaning is in force from release
    Given a change of meaning has been approved and its version recorded at approval
    When the approved catalog is published before the release that carries the change
    Then the published language shows the version recorded at approval
    And the changed meaning is in force only from the release
