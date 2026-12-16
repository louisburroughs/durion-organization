# id: mgmt:catalog/specification/equipment-disposal
# status: accepted
# version: 1.0.0
# steward: mgmt:role/workplace-technology-administrator
# capability: mgmt:capability/equipment-disposal
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Workplace technology & support; Decisions from review,
#          disposal of old equipment; reach of legal holds and the retention schedule),
#          ontologies/management/knowledge-graph/graph.yaml (capability description, mode reason, relates_to edges),
#          ontologies/business-support/domain-models/journey-map.md (retention and disposal cycle, stage 5),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 14)
# rules: mgmt:catalog/policy/workplace-technology-within-security-and-access-policies,
#        mgmt:catalog/policy/corporate-buying-sits-in-procurement,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
# Not covered, because undecided: how the preservation of records is confirmed; data that
# cannot be removed; a vendor that fails; evidence back to Records management & retention; the report for the books.
# See Open questions in capabilities/equipment-disposal.md.
Feature: Equipment disposal

  Scenario: Old equipment is disposed of with company data removed and the disposal recorded
    Given a piece of workplace equipment is to be taken out of use
    And no legal hold covers company data on it
    When the Workplace technology administrator confirms that company data has been removed
    And confirms the disposal
    Then the equipment is out of use and disposed of
    And the disposal is recorded

  @proposed
  Scenario: Nothing is disposed of before a role holder confirms that company data is removed
    Given a piece of workplace equipment is to be taken out of use
    And no role holder has confirmed that company data has been removed from it
    When the disposal is put forward
    Then the equipment is not disposed of

  Scenario: Company data under a legal hold is not removed
    Given a piece of workplace equipment is to be taken out of use
    And a legal hold covers company data on it
    When the disposal is put forward
    Then the company data the hold covers is not removed while the hold applies
    And the equipment is not disposed of

  Scenario: An outside disposal vendor is one arranged through Procurement
    Given a piece of workplace equipment is to be disposed of through an outside vendor
    When the disposal is arranged
    Then the vendor is one arranged through Procurement
    And no vendor is engaged from Workplace technology & support

  Scenario: Equipment is wiped only once its records are preserved
    Given a piece of workplace equipment falls due under the retirement schedule
    And the records on it have not been preserved
    When the wipe is put forward
    Then the equipment is not wiped
    And the wipe, a disposal of copies, goes ahead once the records are preserved

  Scenario: Holds are checked again when the disposal takes effect
    Given a disposal of workplace equipment has been put forward with no legal hold found
    And Legal hold handling has since notified Workplace technology & support of a hold covering company data on it
    When the disposal is to take effect
    Then holds are checked again
    And the equipment is not wiped or disposed of while the hold applies
