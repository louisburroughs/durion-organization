# id: bss:catalog/specification/ip-recording
# status: accepted
# version: 1.0.0
# steward: bss:role/ip-recorder
# capability: bss:capability/ip-recording
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/knowledge-graph/graph.yaml (description, mode and mode reason),
#          ontologies/business-support/domain-models/domain-map.md (Intellectual property support),
#          ontologies/business-support/domain-models/journey-map.md (Recording of a new IP asset),
#          ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stage 4),
#          guidelines/product-ontology/03-knowledge-authority.md (Intellectual capital, Established),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 16),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 15),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 11),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-080),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-65)
# rules: mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team,
#        pt:catalog/policy/reference-material-rights-not-assumed
# Not covered, because undecided: by which route notice of a new asset reaches Intellectual property support; an origin that is unknown or names a person;
# what follows an entry the review finds wrong; reporting the record to Product portfolio management.
# See Open questions in capabilities/ip-recording.md.
Feature: IP recording
  Durion's intellectual property assets are recorded with where they came from.

  @proposed
  Scenario: A new asset is recorded with its origin
    Given Intellectual property support has learned of an asset that may be Durion IP
    And the asset's origin is stated
    When the asset is recorded
    Then the asset and its origin are in Durion's IP record
    And the entry stands without waiting for a person's approval
    And the IP recorder reviews the entry afterwards

  Scenario: A product's ontology bundle is recorded with the material it was built from
    Given a Product Team has set up the ontology bundle of a product it already runs
    And Intellectual property support has learned of the bundle and its origin
    When the bundle is recorded
    Then the bundle is in Durion's IP record as proprietary by default
    And its origin names the product's existing material it was built from

  Scenario: Third-party material in an origin is not recorded as Durion's
    Given an asset's origin includes third-party reference material
    When the asset is recorded
    Then the record shows that material as of third-party origin
    And the record does not show that material as Durion's intellectual property

  Scenario: Recording an asset assigns nothing and decides no ownership
    Given an asset is in Durion's IP record
    When anyone relies on the entry
    Then no intellectual property has moved into or out of Durion
    And ownership of the asset is held in Product portfolio management, not in Intellectual property support

  Scenario: Recording an asset files no registration
    Given an asset is in Durion's IP record
    When nobody has prepared a registration for it
    Then no registration has been prepared or filed for the asset

  Scenario: Durion's IP record is one record, kept in Intellectual property support
    Given Product portfolio management owns Durion's intellectual property and approves assignments
    When anyone looks for Durion's IP record
    Then there is one record, kept in Intellectual property support for Product portfolio management
    And no second register of Durion's intellectual property is kept elsewhere

  Scenario: A product's ontology bundle is recorded by notice after the inventory and updated when its origin changes
    Given a Product Team has made the inventory of its product's existing knowledge
    When the team gives notice of its ontology bundle
    Then the bundle is recorded as Durion IP with its origin
    And when the team later gives notice that the bundle's origin has changed, the entry is updated

  Scenario: Reuse inside Durion is authorized by the governing team, with Intellectual property support advising
    Given a registered model recorded as Durion IP is to be reused in another product
    When the reuse is considered
    Then the team that governs the model authorizes the reuse
    And Intellectual property support advises and authorizes nothing
