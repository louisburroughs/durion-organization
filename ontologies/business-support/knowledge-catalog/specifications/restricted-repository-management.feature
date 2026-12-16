# id: bss:catalog/specification/restricted-repository-management
# status: accepted
# version: 1.0.0
# steward: bss:role/records-manager
# capability: bss:capability/restricted-repository-management
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Records management & retention;
#          Decisions from review, how far legal holds and the retention schedule reach),
#          ontologies/business-support/domain-models/context-map.md (section 1, Identity & access
#          management to Records management & retention, access to restricted records),
#          ontologies/business-support/domain-models/journey-map.md (Keeping and disposing of applicant
#          records, stage 1; Keeping a sensitive record in a restricted repository),
#          graph node bss:capability/restricted-repository-management (description, mode reason and
#          relates_to edges, candidate),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 2)
# rules: bss:catalog/policy/access-follows-access-policy,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
# Scope: written for bss:journey/applicant-record-lifecycle, stage 1. The applicant record is held in
# Candidate screening support, not here (People Enablement 2); the other scenarios state what holds for
# any record a restricted repository holds.
# Not covered, because undecided: which records count as sensitive; what the repository rules say; what the
# Records manager may decide for a case the rules do not cover; how a record arrives from another
# domain. See Open questions in capabilities/restricted-repository-management.md.
Feature: Restricted repository management
  Restricted repositories are provided for sensitive company records and kept organised and controlled.

  Scenario: A restricted repository is provided for a kind of sensitive company record
    Given the Records manager has set the rules for a restricted repository for a kind of record
    When a record of that kind is placed in the restricted repository
    Then the record is held there, organised as the rules say
    And the record is not held in the organization ontology

  Scenario: Access to a restricted record is controlled through Identity & access management
    Given a record is held in a restricted repository
    When a person needs to see the record
    Then access is granted in Identity & access management under the access policy
    And no access is granted in Records management & retention

  Scenario: A restricted record stays under the retention schedule and legal holds
    Given a record is held in a restricted repository
    When the retention schedule or a legal hold applies to records of that kind
    Then the record is kept for its published period and while a hold applies
    And nothing is disposed of by the keeping of the restricted repository

  @proposed
  Scenario: A case the repository rules do not cover goes to the Records manager
    Given a record is put forward for a restricted repository
    And the repository rules do not cover it
    When the record is to be placed
    Then the record is not placed by rule
    And the case goes to the Records manager

  # Business Support steward survey, People Enablement 2.
  Scenario: An applicant record stays with Candidate screening support
    Given an applicant record is opened for a screened role
    When it is put forward for a restricted repository
    Then it is not placed in a restricted repository provided here
    And Candidate screening support holds it and carries out Records management & retention's rules on it, disposal of a non-hire record included
