# id: bss:catalog/specification/data-catalog-maintenance
# status: accepted
# version: 1.0.0
# steward: bss:role/data-steward
# capability: bss:capability/data-catalog-maintenance
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Data governance & stewardship),
#          ontologies/business-support/domain-models/context-map.md (data inventory to Privacy & data
#          protection), ontologies/business-support/domain-models/journey-map.md (Producing records for an
#          inquiry, audit or dispute, stage 4), graph node bss:capability/data-catalog-maintenance
#          (description, mode and mode reason, candidate) and the Privacy officer's contribution,
#          bss:catalog/capability/records-production,
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 17),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 5),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-078)
# rules: bss:catalog/policy/data-catalog-leaves-product-ontologies-with-their-teams,
#        bss:catalog/policy/access-follows-access-policy
# Scope: the catalog as used to know where the records called for live
# (bss:journey/records-production, stage 4), and the upkeep the graph describes.
# Not covered, because undecided: whether the catalog reaches data held by other teams; the catalog
# format; what starts an entry; how sampling works and what follows an entry found wrong. See Open
# questions in capabilities/data-catalog-maintenance.md.
Feature: Data catalog maintenance

  Scenario: A data asset is described in the catalog and the Data steward samples entries afterwards
    Given a business data asset is to be described in the company-wide data catalog
    When its meaning and where it lives are recorded in the catalog
    Then the entry is in the catalog without waiting for a person's approval
    And the Data steward samples entries afterwards

  Scenario: The catalog does not take over a product ontology
    Given a business data asset belongs to a product whose Product Team keeps the product ontology
    When the asset is described in the data catalog
    Then the catalog records what the asset means and where it lives
    And the product ontology stays with its Product Team

  Scenario: An entry that holds personal data is marked for the personal data inventory
    Given a catalog entry describes a data asset that holds personal data
    When the entry is marked as holding personal data, the Privacy officer's part in the catalog
    Then the entry is part of the data inventory Privacy & data protection starts from

  @proposed
  Scenario: The catalog says where records live and hands nothing over
    Given Records production is finding the records a production request calls for
    When the Records manager asks the catalog where those records live
    Then the catalog gives the places its entries record
    And the catalog collects no record, hands no record over and grants no access

  Scenario: Each fact has one owning record
    Given a business data asset is described in the data catalog
    And the Technical Team's registry lists the asset for a model
    When the registry's listing is read
    Then the listing refers to the catalog entry
    And the asset's description is owned only by the catalog

  Scenario: Where two records disagree, the owner's side changes
    Given the data catalog and the registry disagree about a business data asset
    When the disagreement is settled
    Then the catalog's entry is the one that is corrected where it is wrong, and the registry refers to it
    And the change to the catalog stands once the Data steward has approved it

  Scenario: A change that settles a disagreement or changes an asset's owner, classification or meaning waits for the Data steward
    Given a catalog change settles a disagreement between two records, or changes an asset's owner, classification or meaning
    When the change is ready to be recorded
    Then it does not stand until the Data steward has approved it

  Scenario: A routine addition or refresh stands without approval
    Given a catalog change is a routine addition or refresh of an entry
    When the change is recorded
    Then it stands without waiting for a person
    And the Data steward samples entries afterwards

  Scenario: A data asset's retirement triggers a comparison with the registry and changes nothing automatically
    Given a business data asset is retired in the data catalog
    When the retirement is recorded
    Then a comparison with the Technical Team's registry lists the differences
    And neither the catalog nor the registry is changed automatically
    And the governing team of any model that lists the asset is told
