# id: bss:catalog/specification/access-revocation
# status: draft
# steward: TBD
# capability: bss:capability/access-revocation
# sources: ontologies/business-support/domain-models/domain-map.md (Data Management & Security; Decisions
#          from review, emergency access, and where granting a new employee's access sits, 4 December 2026),
#          ontologies/business-support/domain-models/context-map.md
#          (Security policy & risk to Identity & access management, access policies),
#          ontologies/management/domain-models/journey-map.md (Moving an employee between teams, stage 5),
#          ontologies/business-support/domain-models/journey-map.md (Granting, changing and removing a
#          person's access, stage 3 and outcome),
#          graph node bss:capability/access-revocation (description and mode reason, candidate)
# rules: bss:catalog/policy/access-follows-access-policy, bss:catalog/policy/emergency-access-not-held-in-identity-access-management
# Scope: an employee who moves from one team to another (mgmt:journey/employee-transfer-between-teams,
# stage 5) only. A person who leaves and a risk that is found are not covered.
# Not covered, because undecided: what starts the removal and which fact confirms the move; the case
# where no access policy covers the role; whether the former team's access is removed before, with or
# after the new team's access is granted; what "promptly" means; a member exchange that is not lasting;
# a move that does not go ahead; who is told. See Open questions in capabilities/access-revocation.md.
Feature: Access revocation

  Background:
    Given two teams have agreed that an employee moves from one to the other
    And the access policy sets the access for the employee's role in the new team

  Scenario: An employee who has moved keeps no access the access policy does not set for the new team
    Given the employee holds access that the access policy does not set for their role in the new team
    When access revocation runs for the employee's move
    Then that access is removed
    And the employee holds no access that the access policy does not set for their role in the new team

  Scenario: Access the access policy sets for the new team is not removed
    Given the employee holds access that the access policy sets for their role in the new team
    When access revocation runs for the employee's move
    Then that access is not removed

  Scenario: Removal by rule waits for no approval
    Given the employee holds access that the access policy does not set for their role in the new team
    When access revocation runs for the employee's move
    Then the access is removed by the rule of the access policy
    And no role's approval is waited for

  Scenario: Emergency access is not removed through access revocation
    Given the employee holds emergency (break-glass) access to a critical account
    When access revocation runs for the employee's move
    Then the emergency access is not changed by access revocation
    And the matter is pointed to Workplace technology & support, where emergency access is held

  Scenario: The employee's accounts are not closed by access revocation
    Given the employee has accounts created in Workplace technology & support
    When access revocation runs for the employee's move
    Then access is removed from what the accounts may reach
    And no account is closed by access revocation
