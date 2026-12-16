# id: bss:catalog/specification/business-data-ownership-assignment
# status: accepted
# version: 1.0.0
# steward: bss:role/data-steward
# capability: bss:capability/business-data-ownership-assignment
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Data governance & stewardship;
#          Decisions from review on customer data lost without a security breach),
#          ontologies/business-support/domain-models/journey-map.md (Recovering from customer data loss
#          without a security breach, stage 3), graph node bss:capability/business-data-ownership-assignment
#          (description, mode and mode reason, candidate), bss:catalog/capability/data-loss-recovery-support,
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 16)
# rules: bss:catalog/policy/data-catalog-leaves-product-ontologies-with-their-teams
# Scope: naming an owner and a steward for a catalogued business data asset, and giving the recorded
# ownership when Data loss recovery support establishes whose lost data is
# (bss:journey/non-breach-customer-data-loss, stage 3).
# Not covered, because undecided: what an owner and a steward are; what happens when nobody accepts accountability. See Open
# questions in capabilities/business-data-ownership-assignment.md.
Feature: Business data ownership assignment

  Scenario: An owner and a steward are named for a business data asset once the people concerned agree
    Given a business data asset is described in the data catalog
    And an owner and a steward have been suggested for it from the catalog
    When the people concerned agree the owner's accountability for the asset
    Then the Data steward records the owner and the steward for the asset

  @proposed
  Scenario: A suggestion that is not agreed names nobody
    Given an owner has been suggested for a business data asset
    When the people concerned do not agree the owner's accountability
    Then no owner is recorded for the asset
    And the suggestion is not relied on as ownership

  Scenario: The recorded ownership of lost data is given and the loss stays with the Product Team
    Given a Product Team has reported customer data lost or corrupted inside its product without a security breach
    And Data loss recovery support is establishing whose the lost data is
    When the recorded ownership of the assets involved is asked for
    Then the recorded owner and steward of each asset are given to Data loss recovery support
    And the loss, the restoration and the report of actions taken stay with the Product Team

  Scenario: No ownership is guessed when none is recorded
    Given Data loss recovery support asks for the recorded ownership of an asset involved in a loss
    When no owner is recorded for the asset, or the asset is not in the data catalog
    Then it is said that no ownership is recorded
    And no owner is named on an assumption

  Scenario: Naming an owner takes over no product ontology
    Given a business data asset belongs to a product whose Product Team keeps the product ontology
    When an owner and a steward are named for the asset
    Then the product ontology stays with its Product Team

  Scenario: Customer data inside a product is recorded as the Product Team's
    Given customer data is held inside a product
    When its ownership is recorded
    Then the owner recorded is the Product Team whose product holds it
