# id: mgmt:catalog/specification/company-software-administration
# status: draft
# steward: TBD
# capability: mgmt:capability/company-software-administration
# sources: ontologies/management/domain-models/domain-map.md (Shared Operations; Decisions from review, who runs
#          the HR/payroll and finance systems; the standard billing service; where granting a new employee's
#          access sits, 4 December 2026),
#          ontologies/management/domain-models/context-map.md (Procurement to Workplace technology & support),
#          ontologies/management/domain-models/journey-map.md (Equipping a new joiner, stage 4 and outcome),
#          ontologies/management/knowledge-graph/graph.yaml (the capability's mode and relates_to edges)
# rules: mgmt:catalog/policy/workplace-technology-within-security-and-access-policies,
#        mgmt:catalog/policy/corporate-buying-sits-in-procurement
# Scope: setting up the company software for a new employee (journey mgmt:journey/workplace-joiner-equipping,
# stage 4).
# The approval in these scenarios follows the graph's primary mode, a candidate. Whether routine set-up of
# ordinary company software needs an approval is an open question.
# Not covered, because undecided: which company software a new employee gets; whether set-up waits for a
# licence; software not set up by the first day; a hire that does not go ahead; whether a joiner is set up
# on the HR/payroll, finance or billing platforms.
# See Open questions in capabilities/company-software-administration.md.
Feature: Company software administration

  Scenario: A new employee gets the company software
    Given the joiner setup has started for a new employee
    And a set-up of the company software for the new employee has been proposed
    When the Workplace technology administrator approves the set-up
    Then the company software is set up for the new employee
    And it is set up within Business Support's security and access policies

  Scenario: Nothing is set up before the set-up is approved
    Given a set-up of the company software for a new employee has been proposed
    When the Workplace technology administrator has not approved it
    Then no company software is set up for the new employee

  Scenario: Company software that is not held is bought through Procurement
    Given the set-up for a new employee needs company software or a licence that the corporation does not hold
    When the need is found
    Then the need is passed to Procurement
    And nothing is bought in Workplace technology & support

  Scenario: Setting up software grants no access
    Given the company software is set up for a new employee
    When the new employee needs access that an account does not yet have
    Then the access is granted in Identity & access management
    And it is not granted in company software administration

  Scenario: Platform administration leaves a system's configuration and data alone
    Given the platform of the HR/payroll system, the finance system or the billing provider's console is administered
    When an account, an integration or the vendor contact is worked on
    Then the configuration and the data of that system are not changed in Workplace technology & support
