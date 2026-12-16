# id: mgmt:catalog/specification/workplace-technology-planning
# status: accepted
# version: 1.0.0
# steward: mgmt:role/workplace-technology-planner
# capability: mgmt:capability/workplace-technology-planning
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Shared Operations; Decisions from review, who plans
#          the company's internal (non-product) systems; who runs the HR/payroll and finance systems; the
#          standard billing service),
#          ontologies/management/domain-models/context-map.md (Procurement to Workplace technology & support),
#          ontologies/management/domain-models/journey-map.md (Introducing, running and retiring an internal
#          system, trigger and stage 1),
#          ontologies/management/knowledge-graph/graph.yaml (the capability's mode and relates_to edges),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 12)
# rules: mgmt:catalog/policy/workplace-technology-within-security-and-access-policies,
#        mgmt:catalog/policy/corporate-buying-sits-in-procurement
# Scope: stating the requirements for a new or replacement internal system the workplace technology plan calls
# for (journey mgmt:journey/internal-system-lifecycle, stage 1).
# "System requirements" is a proposed name for the result of the stage; no source names it.
# The Workplace technology planner's approval follows the graph's mode, a candidate; the owning function's
# acceptance, the security and data check and the stop on a plan change rest on Shared Operations 12.
# Not covered, because undecided: which function owns a system other than the HR/payroll system, the finance
# system and the billing service; needs that conflict with each other or with the security policies;
# requirements that do not fit the funding; where the security and data check is made.
# See Open questions in capabilities/workplace-technology-planning.md.
Feature: Workplace technology planning

  Scenario: The requirements for an internal system are stated with the owning function
    Given the workplace technology plan calls for a new or replacement internal system
    And the function that owns the system has stated what it needs from it
    And the system requirements have been drafted from those needs
    When the Workplace technology planner approves the system requirements
    Then the system requirements stand for sourcing to work from
    And they are stated within Business Support's security policies

  @proposed
  Scenario: Requirements do not stand before they are approved
    Given system requirements have been drafted for an internal system
    When the Workplace technology planner has not approved them
    Then no system requirements stand for the system
    And sourcing has nothing from this capability to work from

  Scenario: What the requirements call for is bought through Procurement
    Given approved system requirements call for something to be bought for the corporation
    When the need for a purchase is stated
    Then the sourcing and the purchase are done in Procurement
    And nothing is sourced or bought in workplace technology planning

  Scenario: Requirements leave a system's configuration and data to its owner
    Given system requirements are stated for the HR/payroll system, the finance system or the billing service
    When a need concerns how the system is configured or the data it holds
    Then that configuration and data are decided in the subdomain that owns them
    And workplace technology planning records the need without deciding it

  Scenario: Requirements pass to sourcing only once the owning function accepts them, after a security and data check
    Given system requirements for an internal system have been approved
    And the owning function has not accepted them, or the security and data check has not been made
    When the requirements are to pass to sourcing
    Then nothing passes to sourcing
    And once both are done, the check's result is recorded without the underlying personal data

  Scenario: A plan change stops sourcing
    Given system requirements for an internal system have passed to sourcing
    When the workplace technology plan changes and no longer calls for the system
    Then sourcing for the system stops
