# id: mgmt:catalog/specification/workplace-asset-register
# status: accepted
# version: 1.0.0
# steward: mgmt:role/workplace-technology-administrator
# capability: mgmt:capability/workplace-asset-register
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/knowledge-graph/graph.yaml (the capability's description, mode reason and edges),
#          ontologies/management/domain-models/journey-map.md (Closing out a resignation or retirement, stage 6;
#          Recovering technology from a leaver, outcome and stage 6),
#          ontologies/management/domain-models/domain-map.md (Shared Operations; Decisions from review, where
#          granting a new employee's access sits, 4 December 2026),
#          mgmt:catalog/contract/offboarding (guarantee 3),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 14 and other 18),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-042, P-45),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-05, mgmt4-065)
# rules: mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
# Scope: the leaver side only (journey mgmt:journey/voluntary-separation). Registration on purchase, issue to a
# joiner, loss, disposal, planning and the books are not covered.
# Not covered, because undecided: which other states an asset may be in; who reports a
# recovery in this journey; how long a past holder stays recorded; who is told the register is up to date;
# a resignation withdrawn after recovery has started.
# See Open questions in capabilities/workplace-asset-register.md.
Feature: Workplace asset register

  Scenario: The register tells what a departing employee holds
    Given Employment & separation has asked for a departing employee's devices to be recovered and accounts closed
    When the register is read for that departing employee
    Then it tells which workplace devices the person holds
    And it tells which company software the person holds

  Scenario: A recovered device is no longer recorded as held by the person who left
    Given the register shows a workplace device as held by a departing employee
    When the recovery of that device is reported
    Then the register shows the device as no longer held by that person
    And the register shows the state the device is now in

  Scenario: Released company software is no longer recorded as held by the person who left
    Given the register shows company software as held by a departing employee
    When the release of that software from the person is reported
    Then the register shows the software as no longer held by that person

  Scenario: The register changes only on what is reported
    Given the register shows a workplace device as held by a departing employee
    When no recovery of that device has been reported
    Then the register still shows the device as held by that person
    And the register itself recovers no device, closes no account and removes no access

  Scenario: A returned device is shown on the role holder's confirmation alone
    Given the register shows a workplace device as held by a departing employee
    When the role holder who received the device confirms that it was returned
    Then the register shows the device as no longer held by that person
    And no further agreement is asked for

  Scenario: A device not returned shows the asset status that comes back
    Given a departing employee's device counts as not returned
    And the register shows it as still pending
    When Employment & separation's decision comes back as the device id and its asset status
    Then the register shows the device as written off, recovered or still pending, as the status says
    And the register records no reason, no deduction and no fact about the person

  Scenario: A device still pending after 30 days is flagged overdue and the decision is asked for again
    Given a departing employee's device was recorded as not returned
    And the register has shown it as still pending for 30 calendar days
    When no written off or recovered status has come back
    Then the register flags the device as overdue
    And Employment & separation is asked again for a decision, with the device id and the overdue flag only
    And the device stays locked remotely

  # Added by the fifth open register (The Board, P-11; mgmt5-034, mgmt5-051). Figure not checked against law.
  Scenario: The overdue request repeats until a decision is recorded or the device is returned
    Given a device has been flagged overdue and Employment & separation asked again for a decision
    When a further 30 calendar days pass with no decision recorded and the device not returned
    Then Employment & separation is asked again, with the device id and the overdue flag only
    And the requests stop once a decision is recorded or the device is returned
