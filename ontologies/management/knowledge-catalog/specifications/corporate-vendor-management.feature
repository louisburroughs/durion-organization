# id: mgmt:catalog/specification/corporate-vendor-management
# status: accepted
# version: 1.0.0
# steward: mgmt:role/corporate-buyer
# capability: mgmt:capability/corporate-vendor-management
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Shared Operations, Procurement; Decisions from
#          review, "Who runs workplace technology and buys for the corporation?"; "Who owns disputes and
#          litigation ...?"),
#          ontologies/management/domain-models/context-map.md (Suppliers and Procurement; Human Resources,
#          "Personal data stays inside this domain"),
#          ontologies/management/domain-models/journey-map.md (Choosing and renewing the benefits programme,
#          stage 4; Managing a corporate vendor from selection to exit, stage 4),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 4 and 18)
# rules: mgmt:catalog/policy/corporate-buying-sits-in-procurement
# That a person holds the relationship and the performance conversations rests on the capability's candidate
# mode (AI-assisted; the graph: "vendor relationships and performance conversations rest on trust between
# people; AI can monitor performance and prepare the reviews"). It is not a recorded decision.
# Decided by The Board, C-18 and C-19 (10 December 2026): who decides an exit, and the hand-over of contract
# facts to Disputes & claims when a vendor issue becomes a claim. Third open register (10 December 2026),
# mgmt3-037: escalation with a vendor every product depends on is decided by Management Team consensus.
# Not covered, because undecided: how the day-to-day contact with a benefits provider divides between here
# and Organizational well-being; when a relationship starts; what performance is measured against; the point
# at which a failure to perform becomes a claim; a matter about one person; how the work on a vendor every
# product depends on divides with shared vendor contract ownership; the return of Durion's data at exit.
# See Open questions in capabilities/corporate-vendor-management.md.
Feature: Corporate vendor management

  Scenario: The relationship with a vendor of the corporation is held in Procurement
    Given a supplier has been chosen for a need of the corporation
    When the vendor is taken into vendor management
    Then the relationship with the vendor is held in Procurement
    And the Corporate buyer answers for it

  @proposed
  Scenario: A vendor's performance is reviewed from the experience reported and discussed by a person
    Given a vendor of the corporation is managed in Procurement
    And the Workplace technology administrator has reported day-to-day experience of the vendor's service
    When the vendor's performance is reviewed
    Then the review is prepared from the experience reported
    And the Corporate buyer holds the conversation with the vendor

  Scenario: A vendor engaged for Human Resources is managed without facts about any employee
    Given a vendor of the corporation is engaged for a need that comes from Human Resources
    When the vendor is managed in Procurement
    Then the vendor record holds no fact about any employee
    And nothing about an employee passes through Procurement to the vendor

  Scenario: Managing a vendor places no order and decides no renewal
    Given a vendor of the corporation is managed in Procurement
    When something is to be ordered from the vendor or its contract is to be renewed or ended
    Then no order is placed and no contract is renewed or ended by vendor management
    And the order is placed in corporate purchasing

  Scenario: A Product Team's own vendor is not managed in Procurement
    Given a Product Team has a vendor of its own, within its limits
    When the vendor is put to Procurement to manage
    Then the vendor is not managed in Procurement
    And the Product Team manages its own vendor

  Scenario: A provider Human Resources chooses is contracted and held in Procurement
    Given Organizational well-being has chosen a benefits, well-being or outplacement provider
    When the provider is contracted
    Then Procurement holds the contract
    And the provider is engaged in advance
    And the choice of provider is not made in Procurement

  Scenario: A vendor only one subdomain uses is exited by that subdomain with the Corporate buyer
    Given a vendor of the corporation is used by only one Management subdomain
    When an exit from the vendor is proposed
    Then the subdomain that has the need decides the exit with the Corporate buyer
    And the exit is recorded in Procurement

  Scenario: A vendor used more widely is exited by Management Team consensus
    Given a vendor of the corporation is used by the corporation or by more than one subdomain or team
    When an exit from the vendor is proposed
    Then the Management Team decides the exit by consensus
    And no exit is recorded before that decision
    And no new gate is put on a Product Team

  Scenario: Contract facts for a vendor claim go to Disputes & claims
    Given an issue with a vendor of the corporation has become a claim
    When the Corporate buyer hands it on
    Then Disputes & claims receives the contract, its terms and the record of the issue
    And Procurement decides nothing about the claim

  Scenario: An escalation with a vendor every product depends on is decided by Management Team consensus
    Given an issue is to be escalated with a vendor every product depends on
    When the Corporate buyer has prepared the escalation
    Then the Management Team decides it by consensus, with the CTO taking part
    And nothing is recorded as escalated before that decision
