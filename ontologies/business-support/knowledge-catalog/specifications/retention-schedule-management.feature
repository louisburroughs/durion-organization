# id: bss:catalog/specification/retention-schedule-management
# status: accepted
# version: 1.0.0
# steward: bss:role/records-manager
# capability: bss:capability/retention-schedule-management
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Records management & retention;
#          Decisions from review, how far legal holds and the retention schedule reach),
#          ontologies/business-support/domain-models/context-map.md (Privacy & data protection to Records
#          management & retention, retention rules),
#          ontologies/management/domain-models/journey-map.md (Closing out a resignation or retirement,
#          stage 7),
#          graph node bss:capability/retention-schedule-management (description and mode reason, candidate)
# rules: bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything,
#        mgmt:catalog/policy/employment-and-payroll-records-kept (external constraint; US federal and
#        Canada federal only)
# Scope: the employee record of a person whose employment has ended (mgmt:journey/voluntary-separation,
# stage 7) only.
# Not covered, because undecided: whether the stage sets a period or looks one up; the period itself;
# state and provincial law; a retention rule for personal data that points to a shorter period than a
# legal minimum; when the period starts; how the holder learns the period and reports that it was
# carried out; how the schedule is published. See Open questions in
# capabilities/retention-schedule-management.md.
Feature: Retention schedule management

  @proposed
  Scenario: A retention period is published only once the Records manager has approved it
    Given a retention period for the employee records of former employees has been proposed
    When the Records manager approves the proposed period
    Then the period is published in the retention schedule
    And no period is published before that approval

  Scenario: Whoever holds the record carries out the published period
    Given the retention schedule sets a period for the employee records of former employees
    And the employee record of a person whose employment has ended is held in Employment & separation
    When the employee record is closed
    Then the published period applies to that record
    And the period is carried out in Employment & separation, where the record is held
    And no employee record is closed, kept or disposed of in Records management & retention

  Scenario: A proposed period shorter than a recorded legal minimum is not published
    Given the law sets a minimum period for a kind of employment or payroll record, at US federal or Canada federal level
    And a retention period shorter than that minimum has been proposed for that kind of record
    When the proposed period is put to the Records manager
    Then the period is not published

  Scenario: A period for records that hold personal data follows the retention rules from Privacy & data protection
    Given Privacy & data protection has handed over retention rules for personal data
    When a retention period is proposed for a kind of record that holds personal data
    Then the proposed period follows those retention rules

  Scenario: The retention schedule lifts no legal hold
    Given a legal hold covers a record
    When the published period for that kind of record has passed
    Then the hold is not lifted by the retention schedule
