# id: bss:catalog/specification/privileged-access-register
# status: accepted
# version: 1.0.0
# steward: bss:role/access-administrator
# capability: bss:capability/privileged-access-register
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/domain-models/domain-map.md (Data Management & Security; Decisions
#          from review, emergency access),
#          ontologies/business-support/domain-models/journey-map.md (Granting, changing and removing a
#          person's access, stages 4 and 6),
#          graph node bss:capability/privileged-access-register (description, relations and mode reason,
#          candidate); ontologies/business-support/domain-models/decisions-steward-survey.md (Data
#          Management & Security 9)
# rules: bss:catalog/policy/emergency-access-not-held-in-identity-access-management,
#        bss:catalog/policy/access-follows-access-policy
# Scope: a person who gains privileged access and later leaves (bss:journey/person-access-lifecycle,
# stages 4 and 6) only. Services and AI agents, the access review and the security risk assessment are
# not covered.
# Not covered, because undecided: what counts as administrative access, a critical system or a shared
# secret; how access the register cannot see is declared. See Open questions in capabilities/privileged-access-register.md.
Feature: Privileged access register

  Scenario: Administrative access a person holds is shown in the register
    Given a person holds administrative access to a critical system, account or shared secret
    When the privileged access register is brought up to date
    Then the register shows that the person holds that access

  Scenario: Access held by a single person or a single team is flagged
    Given administrative access to a critical system, account or shared secret is held by a single person or a single team
    When the privileged access register is brought up to date
    Then the register flags that access as held by a single person or team

  Scenario: A person who has left is no longer shown as a holder
    Given the register shows a person as a holder of administrative access
    And the person has left Durion and their access has been removed
    When the privileged access register is brought up to date
    Then the register no longer shows the person as a holder
    And access that is now held by a single person or a single team is flagged

  Scenario: The register grants and removes no access
    Given the register shows who holds administrative access
    When the privileged access register is brought up to date
    Then no access is granted by the register
    And no access is removed by the register

  Scenario: Emergency access for a flagged account is not arranged in the register
    Given the register flags an account as held by a single person or team
    When emergency (break-glass) access to that account is asked for
    Then no emergency access is arranged by the register
    And the matter is pointed to Workplace technology & support, where emergency access is held

  Scenario: A single-holder flag goes to the holding team, not to Enterprise risk
    Given the register flags access as held by a single person or a single team
    When the flag is passed on
    Then it goes to the team that holds the access
    And it is not reported to Enterprise risk

  Scenario: Sole-held access is not removed until the team has a second holder
    Given a person who is leaving is the only holder of administrative access to a critical system, account or shared secret
    And the team has named that access in its handover
    When the person's access is to be removed
    Then the team finds a second holder before the access is removed

  Scenario: Only the holding team and Workplace technology & support read the register outside Identity & access management
    Given the register shows who holds administrative access
    When someone outside Identity & access management asks to read it
    Then the holding team may read what it holds
    And Workplace technology & support may read it for break-glass access
    And no one else outside Identity & access management may read it
