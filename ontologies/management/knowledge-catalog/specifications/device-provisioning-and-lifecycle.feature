# id: mgmt:catalog/specification/device-provisioning-and-lifecycle
# status: draft
# steward: TBD
# capability: mgmt:capability/device-provisioning-and-lifecycle
# sources: ontologies/management/domain-models/domain-map.md (Shared Operations; Workplace technology & support, Procurement),
#          ontologies/management/domain-models/context-map.md (Procurement to Workplace technology & support, devices and software),
#          ontologies/management/domain-models/journey-map.md (Employing a person a team has selected, stage 8;
#          Equipping a new joiner, stage 2),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 2, Human Resources 6)
# rules: mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
# Scope: the issue of a device to a new employee only (journey mgmt:journey/new-hire-employment).
# Not covered, because undecided or outside this journey: delivery to a remote worker (the work-location
# data flow is not modelled); a hire that
# does not go ahead after the device is issued; maintaining, replacing and recovering devices.
# See Open questions in capabilities/device-provisioning-and-lifecycle.md.
Feature: Device provisioning and lifecycle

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
