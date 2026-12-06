# id: pt:catalog/specification/existing-knowledge-inventory
# status: draft
# steward: TBD
# capability: pt:capability/existing-knowledge-inventory
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode reason, contributing roles);
#          ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product,
#          stages 5 and 6); guidelines/product-ontology/08-how-to-build.md (step 3, a method, not a ratified rule)
# rules: pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
# Not covered, because undecided: an existing artifact holding personal data; how the artifacts reach this
# subdomain; where the inventory is kept. See Open questions in capabilities/existing-knowledge-inventory.md.
Feature: Existing knowledge inventory

  Scenario: Every existing artifact is listed with its target, authority, currency and whether it is generated
    Given the team has decided to build the ontology of the product it already runs
    When the existing artifacts are inventoried
    Then each artifact is listed with its kind and its target in the ontology
    And each is recorded with its authority, its currency and whether it is generated

  Scenario: An artifact's authority and currency stand only once a person confirms them
    Given AI has listed and classified an existing artifact
    When the Catalog steward has not yet confirmed its authority and currency
    Then its authority and currency are not recorded as confirmed
    And the inventory is not complete

  Scenario: A generated artifact is recorded with its source and generator
    Given an existing artifact is generated from another source
    When the Product engineer identifies its generator
    Then the artifact is recorded as generated, with its source and its generator
    And the source, not the generated output, is what the ontology curates

  Scenario: What is not current is passed on to be marked, not brought in as current
    Given the inventory has been approved by the Practitioner researcher
    And an artifact's confirmed currency is stale or historical
    When the inventory is handed to Catalog stewardship & change control
    Then the artifact is passed on to be marked as superseded or historical
    And it is not brought into the bundle as current knowledge

  Scenario: Listing an artifact as accepted meaning does not approve it into the catalog
    Given an existing artifact is recorded with the authority of accepted meaning in the old material
    When the inventory is approved
    Then nothing in the artifact becomes approved knowledge of the product's catalog
    And it reaches the catalog only through the catalog's own approval
