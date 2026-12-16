# id: bss:catalog/specification/access-provisioning
# status: accepted
# version: 1.0.0
# steward: bss:role/access-administrator
# capability: bss:capability/access-provisioning
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Data Management & Security; Decisions
#          from review, emergency access, and where granting a new employee's access sits, 4 December 2026),
#          ontologies/business-support/domain-models/context-map.md
#          (Security policy & risk to Identity & access management, access policies),
#          ontologies/management/domain-models/journey-map.md (Employing a person a team has selected, stage 8),
#          graph node bss:capability/access-provisioning (description and mode reason, candidate),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 13; Human Resources 6),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 15)
# rules: bss:catalog/policy/access-follows-access-policy, bss:catalog/policy/emergency-access-not-held-in-identity-access-management
# Scope: a new employee getting access (mgmt:journey/new-hire-employment, stage 8) only.
# Decided on 4 December 2026 (Business Support domain map, Decisions from review): split. Identity & access
# management grants, reviews and revokes access under the access policy; the Management Team's Workplace
# technology & support creates the accounts and issues the device as part of joiner setup; joiner setup
# triggers access provisioning.
# Not covered, because undecided: which role asks for further access; what the trigger from joiner setup
# carries; the case where no access policy covers the role; the
# case where the person has no identity yet; whether any access waits for eligibility verification.
# See Open questions in capabilities/access-provisioning.md.
Feature: Access provisioning

  Scenario: A new employee is granted the access the access policy sets
    Given a new employee is being equipped to join a team
    And the access policy sets the access for the new employee's role
    When joiner setup triggers access provisioning for the new employee
    Then the new employee is granted the access the access policy sets
    And no access is granted that the access policy does not set

  @proposed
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

  # Management steward survey, Shared Operations 13.
  Scenario: Payroll, finance or billing access for a new joiner needs approval
    Given joiner setup has installed the standard software bundle for a new joiner
    When access to a payroll, finance or billing system is asked for the new joiner
    Then nothing is granted to that system until the owning function's role has approved it and the Access administrator has checked it against the access policy
    And the standard software bundle itself needed no per-joiner approval

  # Product Team steward survey, Product Evolution 15.
  Scenario: On a transfer, access is granted for an overlap
    Given a person is transferring from one team to another
    When the receiving team's access is granted
    Then the sending team's access is still held during the overlap
    And the sending team's access is revoked through access revocation when the overlap ends
