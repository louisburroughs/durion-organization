# id: bss:catalog/specification/access-revocation
# status: accepted
# version: 1.0.0
# steward: bss:role/access-administrator
# capability: bss:capability/access-revocation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Data Management & Security; Decisions
#          from review, emergency access, and where granting a new employee's access sits, 4 December 2026),
#          ontologies/business-support/domain-models/context-map.md
#          (Security policy & risk to Identity & access management, access policies),
#          ontologies/management/domain-models/journey-map.md (Moving an employee between teams, stage 5),
#          ontologies/business-support/domain-models/journey-map.md (Granting, changing and removing a
#          person's access, stage 3 and outcome),
#          graph node bss:capability/access-revocation (description and mode reason, candidate),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management &
#          Security 8, 9), ontologies/product-team/domain-models/decisions-steward-survey.md
#          (Product Evolution 15), ontologies/management/domain-models/decisions-steward-survey.md
#          (Human Resources 2; Shared Operations 14),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflicts 1, 2)
# rules: bss:catalog/policy/access-follows-access-policy, bss:catalog/policy/emergency-access-not-held-in-identity-access-management
# Scope: an employee who moves from one team to another (mgmt:journey/employee-transfer-between-teams,
# stage 5), and the triggers and order decided on 7 December 2026 for a leaver, a move, a hire that does
# not go ahead, review findings and system retirement (Data Management & Security 8), with the change of
# shared secrets at revocation (Data Management & Security 9).
# Not covered, because undecided: which fact Joiner and leaver setup sends for a move; the case
# where no access policy covers the role; how long a transfer's overlap lasts; a member exchange that is not lasting;
# who is told. See Open questions in capabilities/access-revocation.md.
Feature: Access revocation

  Scenario: An employee who has moved keeps no access the access policy does not set for the new team
    Given two teams have agreed that an employee moves from one to the other
    And the access policy sets the access for the employee's role in the new team
    And the employee holds access that the access policy does not set for their role in the new team
    When access revocation runs for the employee's move
    Then that access is removed
    And the employee holds no access that the access policy does not set for their role in the new team

  Scenario: Access the access policy sets for the new team is not removed
    Given two teams have agreed that an employee moves from one to the other
    And the employee holds access that the access policy sets for their role in the new team
    When access revocation runs for the employee's move
    Then that access is not removed

  @proposed
  Scenario: Removal by rule waits for no approval
    Given the employee holds access that the access policy does not set for their role
    When access revocation runs
    Then the access is removed by the rule of the access policy
    And no role's approval is waited for

  Scenario: Emergency access is not removed through access revocation
    Given the employee holds emergency (break-glass) access to a critical account
    When access revocation runs for the employee
    Then the emergency access is not changed by access revocation
    And the matter is pointed to Workplace technology & support, where emergency access is held

  Scenario: The employee's accounts are not closed by access revocation
    Given the employee has accounts created in Workplace technology & support
    When access revocation runs for the employee
    Then access is removed from what the accounts may reach
    And no account is closed by access revocation

  Scenario Outline: Joiner and leaver setup triggers revocation for a leaver, a move and a hire that does not go ahead
    Given <case>
    When Joiner and leaver setup in Workplace technology & support signals it
    Then access revocation runs for the person

    Examples:
      | case                                              |
      | a person leaves Durion                            |
      | a person moves from one team to another           |
      | a hire does not go ahead after access was granted |

  Scenario: Review findings and system retirement use revocation directly
    Given an access review has found access to be removed, or a system is being retired
    When the finding or the retirement is recorded
    Then access revocation runs for that access directly
    And no signal from Joiner and leaver setup is waited for

  Scenario: The team's handover comes before revocation
    Given a person is moving, or is leaving and the departure is not yet effective
    And the team's handover of the person's work is not yet done
    When revocation is asked for
    Then the person's access is not yet removed
    And revocation runs once the handover is done

  # Conflict 2 (OUTCOME.md).
  Scenario: A departure that is already effective is not held back by an unfinished handover
    Given a person's departure has taken effect
    And the team's handover of the person's work is not done
    When access revocation runs for the person
    Then the person's access is revoked at once
    And neither the handover nor the legal hold check delays it
    And the handover continues from preserved records and break-glass custody

  # Conflict 1 (OUTCOME.md).
  Scenario: Identity & access management receives the signal from one sender
    Given Human Resources publishes the fact that a person leaves, moves or will not be hired
    When the fact reaches Joiner and leaver setup in Workplace technology & support
    Then Joiner and leaver setup sends the one signal to Identity & access management
    And no second signal for the same fact comes from Human Resources directly

  Scenario: Shared secrets are changed at revocation
    Given the person knew shared secrets that the team named in its handover
    When access revocation runs for the person
    Then those shared secrets are changed in Identity & access management

  Scenario: Responsibilities and membership stay with the team
    Given access revocation has run for a person who leaves or moves
    When the team's responsibilities and membership change
    Then the team reallocates the responsibilities by consensus
    And the membership change is recorded in Membership & hiring, not in access revocation

  # Management steward survey, Shared Operations 14; Human Resources 2.
  Scenario: On a departure access is revoked at once and the hold check waits only for accounts, licences and devices
    Given Offboarding has triggered Joiner and leaver setup for a person who leaves
    And a legal hold check on the person's records has not yet cleared
    When access revocation runs for the person
    Then the person's access is revoked at once
    And no account is closed, licence released or device wiped until the hold check clears
    And a sole-held account has first gone into break-glass custody in Workplace technology & support

  # Product Team steward survey, Product Evolution 15.
  Scenario: On a transfer, the former team's access is revoked after the overlap
    Given an employee is transferring from one team to another
    And the access for the new team has been granted in access provisioning
    When the overlap during which both teams hold access ends
    Then the access the former team's role carried is revoked
    And it was not revoked before the new team's access was granted
