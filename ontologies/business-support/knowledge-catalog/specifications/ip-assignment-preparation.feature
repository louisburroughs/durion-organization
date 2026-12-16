# id: bss:catalog/specification/ip-assignment-preparation
# status: accepted
# version: 1.0.0
# steward: bss:role/ip-recorder
# capability: bss:capability/ip-assignment-preparation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/domain-models/domain-map.md (Intellectual property support; Decisions from
#          review, legal advice by a third-party expert service), ontologies/business-support/domain-models/context-map.md
#          ("IP assignments for approval"), ontologies/management/domain-models/domain-map.md (Decisions from review,
#          IP assignments; licensing out of scope), mgmt:catalog/contract/ip-ownership-and-assignment-approval
# rules: bss:catalog/policy/legal-advice-from-third-party-expert-service,
#        mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
# Not covered, because undecided: the outside service cannot deliver; the IP recorder does not accept the draft;
# who signs; whether preparation waits for a recorded decision to
# sell; an assignment whose other party is a person. See Open questions in capabilities/ip-assignment-preparation.md.
Feature: IP assignment preparation
  IP assignments are prepared for Management Team approval, including those the sale or spin-off of a product needs.

  Scenario: A prepared assignment is handed over for approval
    Given intellectual property needs to move into or out of Durion
    And the third-party expert service has drafted the assignment
    When the IP recorder has checked and approved the draft
    Then the prepared IP assignment is handed to Product portfolio management for approval

  Scenario: An assignment is handed over only after the IP recorder has approved it
    Given the third-party expert service has returned a drafted assignment
    And the IP recorder has not approved it
    When Product portfolio management looks for the prepared IP assignment
    Then no prepared IP assignment has been handed over

  Scenario: Preparing an assignment assigns nothing
    Given a prepared IP assignment has been handed over for approval
    And the Management Team has not approved it
    When anyone relies on the assignment
    Then no intellectual property has moved into or out of Durion
    And the IP recorder has neither approved nor signed the assignment for the corporation

  Scenario: The assignments a product's sale or spin-off needs are prepared
    Given the sale or spin-off of a product needs the product's intellectual property to pass
    When the IP recorder has approved the drafted assignment
    Then the prepared IP assignment is handed to Product portfolio management for approval
    And the product's intellectual property has not passed

  Scenario: A declined assignment is prepared again
    Given the Management Team has declined a prepared IP assignment
    When the need for the assignment still stands
    Then the assignment is prepared again in Intellectual property support
    And the declined assignment does not stand
