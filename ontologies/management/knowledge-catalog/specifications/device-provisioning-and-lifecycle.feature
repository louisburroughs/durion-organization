# id: mgmt:catalog/specification/device-provisioning-and-lifecycle
# status: accepted
# version: 1.0.0
# steward: mgmt:role/workplace-technology-administrator
# capability: mgmt:capability/device-provisioning-and-lifecycle
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Shared Operations; Workplace technology & support, Procurement),
#          ontologies/management/domain-models/context-map.md (Procurement to Workplace technology & support, devices and software),
#          ontologies/management/domain-models/journey-map.md (Employing a person a team has selected, stage 8;
#          Equipping a new joiner, stage 2),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 2, Human Resources 6,
#          Shared Operations 14),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-20),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-25, P-45, mgmt3-019, mgmt3-042)
# rules: mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
# Scope: the issue of a device to a new employee (journey mgmt:journey/new-hire-employment), and the recovery
# of a leaver's device (journey mgmt:journey/workplace-leaver-recovery; The Board, C-20).
# Not covered, because undecided or outside these journeys: delivery to a remote worker (the work-location
# data flow is not modelled); a hire that does not go ahead after the device is issued; maintaining and
# replacing devices.
# See Open questions in capabilities/device-provisioning-and-lifecycle.md.
Feature: Device provisioning and lifecycle

  @proposed
  Scenario: A new employee is issued a workplace device
    Given the joiner setup has asked for a workplace device for a new employee
    And a workplace device is available
    When the device is issued to the new employee
    Then the new employee has a working workplace device
    And the joiner setup is told that the device is issued

  Scenario: An issued device is set up within the security and access policies
    Given Business Support's security and access policies apply to workplace devices
    When a workplace device is issued to a new employee
    Then the device is set up within those policies

  Scenario: A new device carries the standard software bundle
    When a workplace device is issued to a new employee
    Then it carries an operating system with updates and disk encryption, an endpoint protection agent and a password manager with a second factor
    And it carries email, calendar and documents, chat and video, and a browser
    And it carries the self-service HR/payroll and expense tools
    And the bundle is listed by kind, with no product names

  Scenario: A device that has not arrived is not a condition of the first day
    Given the joiner setup has asked for a workplace device for a new employee
    And the device has not arrived
    When the new employee's first day comes after eligibility is verified
    Then the hand-over to the team does not wait for the device

  Scenario: A device that has to be bought is bought through Procurement
    Given the joiner setup has asked for a workplace device for a new employee
    And no workplace device is available to allocate
    When a device is needed for the new employee
    Then the purchase is asked of Procurement
    And no order is placed from Workplace technology & support

  Scenario: A leaver's device is recovered and wiped only after the hold check clears
    Given Employment & separation has given the leaver signal
    And the leaver's device has been received back
    When the Workplace technology administrator confirms the return
    Then the device is recorded as recovered for the workplace asset register
    And the device is not wiped until check-legal-hold has cleared for the leaver

  Scenario: A device counts as not returned only after the return period
    Given Employment & separation has given the leaver signal
    And a prepaid return kit was sent and at least two reminders went unanswered
    When 10 business days have passed since the leaver's last working day without the device coming back
    Then the device counts as not returned
    And before then it is not recorded as not returned

  Scenario: A device not returned is decided in Employment & separation
    Given Employment & separation has given the leaver signal
    And the leaver's device counts as not returned
    When the device is recorded as not returned
    Then Employment & separation is told and decides what follows with the person
    And the device is locked remotely at once
    And a remote wipe follows only after check-legal-hold has cleared

  Scenario: Only the device's asset status comes back from Employment & separation
    Given Employment & separation has decided what follows a leaver's device not returned
    When its decision reaches Workplace technology & support
    Then it carries only the device id and its asset status: written off, recovered or still pending
    And it carries no reason, no deduction and no fact about the person
    And the workplace asset register shows that status
