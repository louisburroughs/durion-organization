# id: bss:catalog/specification/legal-hold-handling
# status: accepted
# version: 1.0.0
# steward: bss:role/records-manager
# capability: bss:capability/legal-hold-handling
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Records management & retention;
#          Decisions from review, who may request a legal hold, and how far legal holds and the
#          retention schedule reach),
#          ontologies/business-support/domain-models/context-map.md (Legal hold requests),
#          ontologies/management/domain-models/journey-map.md (Recovering technology from a leaver,
#          stage 4),
#          graph node bss:capability/legal-hold-handling (description, mode reason and relates_to
#          edges, candidate),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 13, 14),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 14),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 12),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 25),
#          ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 5)
# rules: bss:catalog/policy/who-may-request-a-legal-hold,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
# Scope: the workplace mail and chat of a departing person, run in Workplace technology & support
# (mgmt:journey/workplace-leaver-recovery, stage 4) only.
# Not covered, because undecided: whether the stage only checks for a hold or can lead to a new one;
# how the holder is told and how it confirms that disposal is suspended; what a hold's scope
# records about a person; what the law requires to be preserved. See Open questions in
# capabilities/legal-hold-handling.md.
Feature: Legal hold handling

  @proposed
  Scenario: A legal hold is placed only once the Records manager has approved what it covers
    Given Legal, Disputes & claims or Compliance has requested a legal hold
    And what the hold covers has been proposed
    When the Records manager approves what the hold covers
    Then the legal hold is placed
    And no holder is told to suspend disposal before that approval

  Scenario: A need for a hold in Tax & statutory filings comes through Compliance
    Given Tax & statutory filings needs records preserved
    When the need reaches Records management & retention as a request from Compliance
    Then it is received as a legal hold request
    And a request made by Tax & statutory filings directly is not received as a legal hold request

  Scenario: A hold that covers a leaver's mailbox and chat is carried out where they are held
    Given a legal hold covers the workplace mail and chat of a departing person
    And the mail and chat are run in Workplace technology & support
    When the person's technology is recovered
    Then disposal of that mail and chat is suspended in Workplace technology & support
    And no mailbox or chat is preserved, kept or disposed of in Records management & retention
    And the person's departure does not lift the hold

  Scenario: Where no hold covers the leaver's mailbox and chat, the retention schedule alone applies
    Given no legal hold covers the workplace mail and chat of a departing person
    When Workplace technology & support asks whether a hold covers them
    Then it learns that none does
    And the mail and chat are kept and disposed of under the retention schedule

  @proposed
  Scenario: A legal hold is lifted only when the matter has ended and the Records manager approves
    Given a legal hold is in place
    And the matter has ended and lifting the hold has been asked for
    When the Records manager approves the release
    Then the hold is lifted
    And the holders are told that disposal is no longer suspended
    And the records return to the retention schedule

  Scenario: Only the requester that placed a hold may ask to lift it
    Given Compliance placed a legal hold
    When Disputes & claims asks for the hold to be lifted
    Then the request to lift is refused
    And the hold stays in place

  Scenario: An urgent hold is placed without waiting for the outside service's view
    Given Legal has requested an urgent legal hold without the outside legal service's view
    When the Records manager approves what the hold covers
    Then the hold is placed and every holder is told to suspend disposal
    And the request is confirmed by Legal afterwards

  Scenario: Every holder is told, and each disposal checks for holds when it takes effect
    Given a legal hold covers records held by several holders
    When the hold is placed
    Then every holder of records it covers is told to suspend disposal
    And when any holder's disposal is about to take effect, it checks again whether a hold covers the records

  # Management steward survey, Shared Operations 14.
  Scenario: On a departure, accounts, licences and devices wait for the hold check to clear
    Given a person is leaving Durion
    When Workplace technology & support checks for holds on the person's mailbox, chat, accounts and devices
    Then no account is closed, licence released or device wiped until the check clears
    And where a hold applies, the records are preserved before anything is closed, released or wiped

  # Conflict 25 (OUTCOME.md): preservation, then hold check, then each disposal re-checks.
  Scenario: Each disposal stage re-checks holds when it takes effect
    Given a person has left and access has been revoked
    And the records on the person's equipment have been preserved
    And the hold check has cleared
    When account closure, licence release or a device wipe is about to take effect
    Then that stage checks again whether a hold covers the records
    And none of the three comes before the preservation or the hold check

  # Product Team steward survey, Product Development 12.
  Scenario: Held data is preserved before a product's switch-off
    Given a product is to be switched off
    And a legal hold covers data in the product
    When the Product Team prepares the switch-off
    Then the Product Team is told of the hold
    And the held data is preserved before the product is switched off

  # The Board, 10 December 2026, point 5 (open register-2 mgmt2-034).
  Scenario: In an outside fraud investigation Compliance holds the hold notice
    Given Compliance has requested a legal hold for the outside investigation of suspected financial fraud
    And the Records manager has approved what the hold covers
    When the hold is placed
    Then the notice to suspend disposal goes to Compliance, which holds it
    And Accounting & financial reporting is told only which records to preserve

  # Contract guarantee 15 (The Board, R-01 and C-06, fourth open register, 11 December 2026;
  # fifth open register, mgmt5-010 (a) and bss5-023, 11 December 2026).
  Scenario: On a hold on finance records the Records manager places, what to preserve comes here and a confirmation goes back to Compliance
    Given Compliance has requested a legal hold on finance records
    And the hold request records the Compliance officer's judgement that someone in Accounting & financial reporting may be implicated, or that it cannot be ruled out
    And Compliance has named which records to preserve
    When the Records manager drafts and approves what the hold covers
    Then the scope takes in which records to preserve, by class, store or reference
    And the notice to suspend disposal goes back to Compliance as the confirmation
    And nothing about the hold, the judgement or what to preserve goes to Accounting & financial reporting
    And the records themselves stay where they are held
