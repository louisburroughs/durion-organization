# id: mgmt:catalog/specification/joiner-and-leaver-setup
# status: draft
# steward: TBD
# capability: mgmt:capability/joiner-and-leaver-setup
# sources: ontologies/management/domain-models/domain-map.md (Shared Operations; Workplace technology & support),
#          ontologies/management/domain-models/journey-map.md (Employing a person a team has selected, stage 8;
#          Equipping a new joiner, trigger and outcome),
#          ontologies/management/knowledge-graph/graph.yaml (the capability's relates_to edges),
#          ontologies/management/domain-models/domain-map.md (Decisions from review, where granting a new
#          employee's access sits, 4 December 2026)
# rules: mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
# Scope: the joiner side only (journey mgmt:journey/new-hire-employment). The leaver side is not covered.
# Decided on 4 December 2026: the joiner setup creates the accounts and issues the device; Business Support's
# Identity & access management grants access under the access policy; joiner setup triggers access provisioning.
# Not covered, because undecided: when the joiner signal is given and what it carries; a new employee who
# is not equipped by the first day; a hire that does not go ahead after the setup has started; who is told
# that the new employee is equipped.
# See Open questions in capabilities/joiner-and-leaver-setup.md.
Feature: Joiner and leaver setup

  Scenario: Equipping starts on the signal that a selected person has been taken on
    Given Talent acquisition signals that a selected person has been taken on
    When the joiner signal is received
    Then the joiner setup starts for the new employee
    And a workplace device is asked for the new employee

  Scenario: A new employee is equipped to work
    Given the joiner setup has started for a new employee
    When the joiner setup is complete
    Then the new employee has a working workplace device
    And the new employee has the company software
    And the new employee has accounts, created in the joiner setup
    And the accounts have the access their role needs, granted in Identity & access management

  Scenario: The joiner setup stays within the security and access policies
    Given Business Support's security and access policies apply to workplace technology
    When a new employee is equipped
    Then the device, the company software and the accounts are set up within those policies
