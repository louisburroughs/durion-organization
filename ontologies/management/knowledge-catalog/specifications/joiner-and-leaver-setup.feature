# id: mgmt:catalog/specification/joiner-and-leaver-setup
# status: accepted
# version: 1.0.0
# steward: mgmt:role/workplace-technology-administrator
# capability: mgmt:capability/joiner-and-leaver-setup
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Shared Operations; Workplace technology & support),
#          ontologies/management/domain-models/journey-map.md (Employing a person a team has selected, stage 8;
#          Equipping a new joiner, trigger and outcome),
#          ontologies/management/knowledge-graph/graph.yaml (the capability's relates_to edges),
#          ontologies/management/domain-models/domain-map.md (Decisions from review, where granting a new
#          employee's access sits, 4 December 2026),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 13 and 14;
#          Human Resources 2 and 6; Team Management 5),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 2 and 8),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflicts 1, 2 and 25)
# rules: mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
# Scope: the joiner side (journey mgmt:journey/new-hire-employment), and of the leaver side only the order of
# steps Shared Operations 14 sets.
# Decided on 4 December 2026: the joiner setup creates the accounts and issues the device; Business Support's
# Identity & access management grants access under the access policy; joiner setup triggers access provisioning.
# Decided: the joiner signal goes on signing (Human Resources 6); the leaver signal comes from Offboarding
# (Human Resources 2).
# Not covered, because undecided: what the joiner signal carries; a new employee who is not equipped by the
# first day; what happens to the device and accounts of a hire that does not go ahead (beyond revocation);
# who is told that the new employee is equipped.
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

  Scenario: The standard bundle is installed with no per-joiner approval
    Given the joiner setup has started for a new employee
    When the company software is set up
    Then the standard software bundle is installed without an approval for this joiner
    And only access to the payroll, finance or billing system waits for an approval by the owning function's role, and is then checked and granted in Identity & access management

  Scenario: A missing licence starts a corporate purchase and set-up waits
    Given a licence the standard bundle needs is missing for a new employee
    When the company software is set up
    Then a corporate purchase is started for the licence
    And the set-up waits for the licence

  Scenario: On a departure access is revoked at once and nothing is closed before the legal hold check clears
    Given a person is leaving
    And the legal hold check has not cleared
    When the leaver is processed
    Then the leaver's access is revoked at once
    And no account is closed, no licence released and no device wiped
    And an account only the leaver held is taken into break-glass custody first

  Scenario: No account is created before the identity exists
    Given the joiner setup has started for a new employee
    And Identity & access management has not created the person's identity
    When the accounts are to be created
    Then no account is created
    And the accounts are created only once the identity exists, and are linked to it

  Scenario: The leaver steps start on the leaver signal from Offboarding
    Given Offboarding has given the leaver signal for a person
    When the leaver signal is received
    Then the leaver steps start
    And access revocation is triggered in Identity & access management once, as the one signal from the leaver setup
    And no second request for the same revocation is sent from Human Resources

  Scenario: An unfinished handover does not delay revocation
    Given a person is leaving and the team's handover is not finished
    When the departure takes effect
    Then the leaver's access is revoked
    And an account only the leaver held is in break-glass custody
    And the team continues the handover from preserved records and break-glass custody

  Scenario: Each disposal checks holds again when it takes effect
    Given a leaver's access has been revoked and the records on the equipment are preserved
    And the legal hold check has cleared
    When an account is closed, a licence released or a device wiped
    Then holds are checked again when that disposal takes effect
    And a hold found then stops that disposal

  # Decided by The Board, C-23 (10 December 2026).
  Scenario: Closing a leaver's account is approved before it takes effect
    Given a leaver's access has been revoked, the records are preserved and the legal hold check has cleared
    When the leaver's accounts are to be closed
    Then the Workplace technology administrator approves the closure before it takes effect
    And no account is closed without that approval

  Scenario: A move or a hire that does not go ahead triggers access revocation
    Given the joiner setup has started for a person, or a person moves between teams
    When the hire does not go ahead, or the move is signalled
    Then access revocation is triggered in Identity & access management

  Scenario: Access nobody else holds is taken into custody
    Given a departing Management Team member's handover names access that nobody else holds
    When the handover reaches Workplace technology & support
    Then that access is taken into break-glass custody
    And its revocation at the departure is not delayed
