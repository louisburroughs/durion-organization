# id: bss:catalog/specification/access-provisioning
# status: draft
# steward: TBD
# capability: bss:capability/access-provisioning
# sources: ontologies/business-support/domain-models/domain-map.md (Data Management & Security; Decisions
#          from review, emergency access, and where granting a new employee's access sits, 4 December 2026),
#          ontologies/business-support/domain-models/context-map.md
#          (Security policy & risk to Identity & access management, access policies),
#          ontologies/management/domain-models/journey-map.md (Employing a person a team has selected, stage 8),
#          graph node bss:capability/access-provisioning (description and mode reason, candidate)
# rules: bss:catalog/policy/access-follows-access-policy, bss:catalog/policy/emergency-access-not-held-in-identity-access-management
# Scope: a new employee getting access (mgmt:journey/new-hire-employment, stage 8) only.
# Decided on 4 December 2026 (Business Support domain map, Decisions from review): split. Identity & access
# management grants, reviews and revokes access under the access policy; the Management Team's Workplace
# technology & support creates the accounts and issues the device as part of joiner setup; joiner setup
# triggers access provisioning.
# Not covered, because undecided: which role asks for further access; what the trigger from joiner setup
# carries; the case where no access policy covers the role; the
# case where the person has no identity yet; the moment from which access may be granted; what happens
# to granted access when the person does not start. See Open questions in capabilities/access-provisioning.md.
Feature: Access provisioning

  Scenario: A new employee is granted the access the access policy sets
    Given a new employee is being equipped to join a team
    And the access policy sets the access for the new employee's role
    When joiner setup triggers access provisioning for the new employee
    Then the new employee is granted the access the access policy sets
    And no access is granted that the access policy does not set

  Scenario: Access outside the policy's rules, or privileged access, is granted only once a role approves it
    Given access is requested for a new employee
    And the request is outside the access policy's rules or is for privileged access
    When the request reaches access provisioning
    Then nothing is granted until the Access administrator has approved the request
    And once approved, the access approved is granted

  Scenario: A request that is not approved is explained and a path within policy is offered
    Given a request for a new employee's access is outside the access policy's rules
    When the Access administrator does not approve it
    Then the access is not granted
    And the requester is told which access policy stands in the way
    And the requester is helped to find a path within the access policy

  Scenario: Emergency access is not granted through access provisioning
    Given emergency (break-glass) access to a critical account is requested for a new employee
    When the request reaches access provisioning
    Then the emergency access is not granted
    And the requester is pointed to Workplace technology & support, where emergency access is held
