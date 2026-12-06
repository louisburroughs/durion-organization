# id: mgmt:catalog/specification/equipment-disposal
# status: draft
# steward: TBD
# capability: mgmt:capability/equipment-disposal
# sources: ontologies/management/domain-models/domain-map.md (Workplace technology & support; Decisions from review,
#          disposal of old equipment; reach of legal holds and the retention schedule),
#          ontologies/management/knowledge-graph/graph.yaml (capability description, mode reason, relates_to edges),
#          ontologies/business-support/domain-models/journey-map.md (retention and disposal cycle, stage 5)
# rules: mgmt:catalog/policy/workplace-technology-within-security-and-access-policies,
#        mgmt:catalog/policy/corporate-buying-sits-in-procurement,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
# Not covered, because undecided: whether removing data needs the retention period to have passed; data that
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
