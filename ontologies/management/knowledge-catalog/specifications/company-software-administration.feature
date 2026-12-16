# id: mgmt:catalog/specification/company-software-administration
# status: accepted
# version: 1.0.0
# steward: mgmt:role/workplace-technology-administrator
# capability: mgmt:capability/company-software-administration
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Shared Operations; Decisions from review, who runs
#          the HR/payroll and finance systems; the standard billing service; where granting a new employee's
#          access sits, 4 December 2026),
#          ontologies/management/domain-models/context-map.md (Procurement to Workplace technology & support),
#          ontologies/management/domain-models/journey-map.md (Equipping a new joiner, stage 4 and outcome),
#          ontologies/management/knowledge-graph/graph.yaml (the capability's mode and relates_to edges),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 13)
# rules: mgmt:catalog/policy/workplace-technology-within-security-and-access-policies,
#        mgmt:catalog/policy/corporate-buying-sits-in-procurement
# Scope: setting up the company software for a new employee (journey mgmt:journey/workplace-joiner-equipping,
# stage 4).
# The standard bundle with no per-joiner approval, and the wait for a missing licence, rest on Shared
# Operations 13.
# Not covered, because undecided: what the standard bundle holds; software outside it; software not set up
# by the first day; a hire that does not go ahead; whether a joiner is set up on the HR/payroll, finance or
# billing platforms.
# See Open questions in capabilities/company-software-administration.md.
Feature: Company software administration

  Scenario: A new employee gets the company software
    Given the joiner setup has started for a new employee
    When the company software is set up
    Then the standard software bundle is set up for the new employee
    And it is set up within Business Support's security and access policies

  Scenario: The standard bundle is set up with no per-joiner approval
    Given the joiner setup has started for a new employee
    And the corporation holds every licence the standard bundle needs
    When the standard bundle is set up
    Then no approval is asked for this joiner
    And only access to the payroll, finance or billing system waits for an approval by the owning function's role, and is then checked and granted in Identity & access management

  Scenario: A missing licence holds the set-up
    Given a licence the standard bundle needs is missing
    When the need is passed to Procurement
    Then a corporate purchase is started
    And the set-up waits for the licence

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
