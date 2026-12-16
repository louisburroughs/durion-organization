# id: bss:catalog/specification/identity-lifecycle-management
# status: accepted
# version: 1.0.0
# steward: bss:role/access-administrator
# capability: bss:capability/identity-lifecycle-management
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Data Management & Security; Decisions
#          from review, where granting a new employee's access sits, 4 December 2026),
#          ontologies/business-support/domain-models/context-map.md (Management Team: the joiner signal
#          and the accounts created, into Identity & access management),
#          ontologies/business-support/domain-models/journey-map.md (Granting, changing and removing a
#          person's access, stages 1 and 6 and outcome),
#          graph node bss:capability/identity-lifecycle-management (description and mode reason, candidate),
#          bss:catalog/contract/access-provisioning (precondition 3);
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management &
#          Security 2, 3 and 8)
# rules: bss:catalog/policy/access-follows-access-policy
# Scope: a person who joins Durion and later leaves (bss:journey/person-access-lifecycle, stages 1 and 6),
# and, since identities of persons, AI agents and services share one specification (Data Management &
# Security 2), the suspension of an AI agent's identity in a security incident (Data Management &
# Security 3). Maintenance on a change of responsibilities is not covered.
# Not covered, because undecided: what is kept of a retired identity and for how long; whether the
# identity of a hire that does not go ahead is retired; a person who returns; who is told. See Open
# questions in capabilities/identity-lifecycle-management.md.
Feature: Identity lifecycle management

  Scenario: A new employee has an identity to which access can be granted
    Given the joiner signal from Workplace technology & support has reached Identity & access management
    When identity lifecycle management runs for the new employee
    Then the new employee has an identity
    And access can be granted to that identity in access provisioning

  Scenario: The identity comes before the accounts linked to it
    Given the joiner signal from Workplace technology & support has reached Identity & access management
    When identity lifecycle management creates the new employee's identity
    Then the identity exists at or before the new-hire account stage
    And the accounts Workplace technology & support creates are linked to that identity

  Scenario: Persons, AI agents and services have identities under one specification
    Given a person, an AI agent or a service is to act in Durion's systems
    When its identity is created
    Then it is the one durable record of who or what acts
    And the same rules for creation, retirement and access apply whichever it is

  Scenario: Creating an identity grants no access
    Given the joiner signal from Workplace technology & support has reached Identity & access management
    When identity lifecycle management creates the new employee's identity
    Then no access is granted by identity lifecycle management
    And access is granted only in access provisioning, under the access policy

  Scenario: The identity of a person who has left is retired after their access is revoked
    Given a person who held an identity has left Durion
    And access revocation has removed the person's access
    When identity lifecycle management runs for the person's departure
    Then the person's identity is retired
    And no access is granted to the retired identity

  Scenario: An identity that still holds access is not retired
    Given a person who held an identity has left Durion
    And access revocation has not yet removed all of the person's access
    When retirement of the identity is asked for
    Then the identity is not retired
    And retirement waits for access revocation

  Scenario: An AI agent's identity is suspended once triage confirms an incident
    Given the owning team's halt control has stopped an AI agent
    And triage in Security operations & incident response confirms a security incident involving the agent
    When identity lifecycle management runs for the incident
    Then the agent's identity is suspended
    And the same applies to a corporate agent as to a Product Team agent

  Scenario: A halted agent whose incident is not confirmed keeps its identity
    Given the owning team's halt control has stopped an AI agent
    And triage has not confirmed a security incident
    When the halt is in force
    Then the agent's identity is not suspended by identity lifecycle management

  Scenario: A suspended agent is restored by its owning team once the Security incident responder agrees
    Given an AI agent's identity is suspended for a security incident
    When the owning team restores the agent
    Then the restoration takes effect only once the Security incident responder agrees
    And the suspension is not lifted in Identity & access management before that agreement

  @proposed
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
