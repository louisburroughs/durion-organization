# id: bss:catalog/specification/data-quality-management
# status: accepted
# version: 1.0.0
# steward: bss:role/data-steward
# capability: bss:capability/data-quality-management
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Data governance & stewardship;
#          Decisions from review on customer data lost without a security breach),
#          ontologies/business-support/domain-models/journey-map.md (Resolving a business data quality
#          problem, stages 1, 3 and 5), graph node bss:capability/data-quality-management (description,
#          mode and mode reason, candidate), bss:catalog/contract/business-data-ownership-assignment,
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 16),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 13)
# rules: bss:catalog/policy/data-catalog-leaves-product-ontologies-with-their-teams
# Scope: approving quality expectations for business data, assessing a reported quality problem and
# putting it to the data's owner, and following up once the owner has fixed it at source
# (bss:journey/data-quality-issue, stages 1, 3 and 5).
# Not covered, because undecided: how a problem is reported and how users of the data are told; to whom
# an unfixed problem is reported; a suspected security breach. See Open questions in
# capabilities/data-quality-management.md.
Feature: Data quality management

  @proposed
  Scenario: A quality expectation stands only once the Data steward approves it
    Given a quality expectation for a business data asset in the data catalog has been drafted
    When the Data steward approves the expectation
    Then the expectation stands for the asset
    And checks of the asset's data may be run against it

  Scenario: A reported quality problem is assessed and put to the data's recorded owner
    Given a quality problem in a catalogued business data asset has been reported
    And the asset's owner is recorded in Business data ownership assignment
    When the Data steward approves the assessment of the problem's impact and cause
    Then the problem is put to the data's owner to fix at source
    And the data itself is not changed in Data governance & stewardship

  Scenario: An approved assessment of a wrong catalog entry is the input of the product's catalog correction
    Given a quality problem is a wrong entry in a product's catalog
    When the Data steward approves the assessment of the problem's impact and cause
    Then the approved assessment reaches the Product Team's Catalog stewardship and change control as the input of the correction
    And the correction stays with the Product Team

  Scenario: No owner is guessed when none is recorded
    Given a quality problem in a business data asset has been assessed
    When no owner is recorded for the asset
    Then it is said that no owner is recorded
    And the problem is put to nobody on an assumption

  Scenario: Customer data lost or corrupted inside a product goes on as a non-breach data loss
    Given the assessment of a quality problem shows customer data inside a product lost or corrupted without a security breach
    When the Data steward approves the assessment
    Then the problem continues as a non-breach customer data loss with Data loss recovery support
    And the loss stays with the Product Team

  Scenario: Follow-up after the owner has fixed the problem at source
    Given a quality problem has been put to the data's owner
    And the owner has fixed it at source
    When the Data steward approves the drafted follow-up
    Then the problem is recorded as fixed
    And the product ontology concerned, if any, has stayed with its Product Team

  Scenario: A quality expectation is agreed with the owner and published as advice
    Given a quality expectation for a business data asset has been drafted
    When the Data steward has agreed it with the data's owner and approved it
    Then it is published as advice
    And nothing in it is enforced on the owning team

  Scenario: An unfixed problem stays open and reported
    Given a quality problem has been put to the data's owner
    And the owner has not fixed it at source
    When the problem is followed up
    Then it stays open and is reported
    And it is taken to facilitation only if the owner asks

  Scenario: Corporate data is fixed in its owning subdomain
    Given a quality problem is in business data a Management Team subdomain owns
    When the Data steward approves the assessment
    Then the problem is put to that subdomain to fix at source
    And customer data inside a product is recorded as the Product Team's and put to that team
