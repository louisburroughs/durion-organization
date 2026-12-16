# id: pt:catalog/specification/existing-knowledge-inventory
# status: accepted
# version: 1.0.0
# steward: pt:role/practitioner-researcher
# capability: pt:capability/existing-knowledge-inventory
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode reason, contributing roles);
#          ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product,
#          stages 5 and 6); guidelines/product-ontology/08-how-to-build.md (step 3, a method, not a ratified rule);
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 4, 15 and 17)
# rules: pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
# Decided 7 December 2026: personal-data material is listed by kind and passed to Research privacy safeguards
# (Product Ontology 4); the bundle is recorded as Durion IP by notice after the inventory (Product Ontology 15); at the
# team's request the Technical Team may draft from the code and stories as labelled proposals, screen and endpoint
# stories become evidence, and conflicts with code are listed as gaps for the steward (Product Ontology 17).
# Not covered, because undecided: how the artifacts reach this subdomain; where the inventory is kept. See Open questions in capabilities/existing-knowledge-inventory.md.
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

  Scenario: An artifact holding personal data is listed by kind and passed to the safeguards
    Given an existing artifact holds personal data
    When the existing artifacts are inventoried
    Then the artifact is listed by its kind only
    And its content is not copied into the inventory
    And it is passed to Research privacy safeguards

  Scenario: Drafts from the Technical Team are labelled proposals the team reviews
    Given the team has asked the Technical Team to draft from the product's code and stories
    When the drafts are received
    Then each is labelled as a proposal
    And none is taken into the inventory until the team has reviewed it

  Scenario: Screen and endpoint stories become evidence and conflicts with code are gaps
    Given the product's screen and endpoint stories are inventoried
    And a story conflicts with what the code does
    When the inventory is prepared
    Then the stories are recorded as evidence
    And each conflict is listed as a gap for the Catalog steward

  # Basis: The Board's answer C-05 (fourth open register) and pt5-060 (fifth open register, 11 December 2026; Proposal)
  @proposed
  Scenario: A Technical Team draft that does not state masking is not taken in
    Given the team has asked the Technical Team for labelled draft proposals from the product's code and stories
    And a draft arrives without a statement that personal data was masked, with its masking record id
    When the draft is to be taken into the inventory
    Then it is not taken in
    And the team asks the Technical Team for the masking statement

  Scenario: The bundle's IP notice follows the inventory
    Given the inventory has been approved
    When it is handed on
    Then the product's ontology bundle can be recorded as Durion IP by notice
    And the notice is updated whenever the bundle's origin changes
