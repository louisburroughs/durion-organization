# id: bss:catalog/specification/data-quality-management
# status: draft
# steward: TBD
# capability: bss:capability/data-quality-management
# sources: ontologies/business-support/domain-models/domain-map.md (Data governance & stewardship;
#          Decisions from review on customer data lost without a security breach),
#          ontologies/business-support/domain-models/journey-map.md (Resolving a business data quality
#          problem, stages 1, 3 and 5), graph node bss:capability/data-quality-management (description,
#          mode and mode reason, candidate), bss:catalog/contract/business-data-ownership-assignment,
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 16)
# rules: bss:catalog/policy/data-catalog-leaves-product-ontologies-with-their-teams
# Scope: approving quality expectations for business data, assessing a reported quality problem and
# putting it to the data's owner, and following up once the owner has fixed it at source
# (bss:journey/data-quality-issue, stages 1, 3 and 5).
# Not covered, because undecided: how a problem is reported and how users of the data are told; to whom
# an unfixed problem is reported; a suspected security breach. See Open questions in
# capabilities/data-quality-management.md.
Feature: Data quality management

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
