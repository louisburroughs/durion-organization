# id: bss:catalog/specification/identity-lifecycle-management
# status: draft
# steward: TBD
# capability: bss:capability/identity-lifecycle-management
# sources: ontologies/business-support/domain-models/domain-map.md (Data Management & Security; Decisions
#          from review, where granting a new employee's access sits, 4 December 2026),
#          ontologies/business-support/domain-models/context-map.md (Management Team: the joiner signal
#          and the accounts created, into Identity & access management),
#          ontologies/business-support/domain-models/journey-map.md (Granting, changing and removing a
#          person's access, stages 1 and 6 and outcome),
#          graph node bss:capability/identity-lifecycle-management (description and mode reason, candidate),
#          bss:catalog/contract/access-provisioning (precondition 3)
# rules: bss:catalog/policy/access-follows-access-policy
# Scope: a person who joins Durion and later leaves (bss:journey/person-access-lifecycle, stages 1 and 6)
# only. The identities of services and AI agents, and maintenance on a change of responsibilities, are
# not covered.
# Not covered, because undecided: what an identity is as distinct from an account; what starts
# retirement (no leaver signal reaches Identity & access management); whether retirement waits for
# access revocation; what is kept of a retired identity and for how long; a hire that does not go
# ahead; a person who returns; who is told. See Open questions in
# capabilities/identity-lifecycle-management.md.
Feature: Identity lifecycle management

  Scenario: A new employee has an identity to which access can be granted
    Given the joiner signal and the accounts created in Workplace technology & support have reached Identity & access management
    When identity lifecycle management runs for the new employee
    Then the new employee has an identity
    And access can be granted to that identity in access provisioning

  Scenario: Creating an identity grants no access
    Given the joiner signal and the accounts created in Workplace technology & support have reached Identity & access management
    When identity lifecycle management creates the new employee's identity
    Then no access is granted by identity lifecycle management
    And access is granted only in access provisioning, under the access policy

  Scenario: The identity of a person who has left is retired
    Given a person who held an identity has left Durion
    When identity lifecycle management runs for the person's departure
    Then the person's identity is retired
    And no access is granted to the retired identity

  Scenario: Creation and retirement by rule wait for no approval
    Given the rule for creating or retiring an identity is met
    When identity lifecycle management runs
    Then the identity is created or retired by the rule
    And no role's approval is waited for

  Scenario: No account is created or closed by identity lifecycle management
    Given a person's accounts are created and closed in Workplace technology & support
    When identity lifecycle management creates or retires the person's identity
    Then no account is created by identity lifecycle management
    And no account is closed by identity lifecycle management
