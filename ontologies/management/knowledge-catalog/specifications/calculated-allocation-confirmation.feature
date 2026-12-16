# id: mgmt:catalog/specification/calculated-allocation-confirmation
# status: accepted
# version: 1.0.0
# steward: mgmt:role/financial-controller
# capability: mgmt:capability/calculated-allocation-confirmation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Accounting & financial reporting),
#          ontologies/management/domain-models/context-map.md (Business Support Team and Accounting & financial reporting),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 9),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-077, bss-027),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-004, mgmt2-005, mgmt2-006, bss2-020)
# rules: mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
# Not covered, because undecided: how often a calculation may be repeated.
# See Open questions in capabilities/calculated-allocation-confirmation.md.
Feature: Calculated allocation confirmation

  Scenario: A calculated allocation is confirmed against the books before it is issued
    Given Business Support has reviewed a calculated allocation and returned it to Accounting & financial reporting
    When a person in Accounting & financial reporting confirms it against the books
    Then the confirmation is recorded
    And Business Support is told that the allocation is confirmed

  Scenario: An unconfirmed allocation is not issued
    Given a calculated allocation has been returned and not yet confirmed
    When Business Support asks to issue the figures to the team
    Then nothing is issued
    And Business Support holds the figures until they are confirmed

  Scenario: Nothing is confirmed that Business Support has not reviewed and returned
    Given a calculated allocation exists that Business Support has not returned
    When confirmation is asked for
    Then nothing is confirmed

  Scenario: A person declines to confirm and the calculation is made again
    Given a calculated allocation has been returned
    When the person in Accounting & financial reporting declines to confirm it
    Then nothing is issued
    And Business Support is told that the allocation is not confirmed, with the reason
    And the reason states which test failed and the difference found, and names no person
    And the calculation is made again

  Scenario: Confirmation does not change the figures
    Given a calculated allocation has been returned
    When it is confirmed or declined
    Then the calculated figures are as Business Support returned them

  Scenario: Each team's results are tested against its closed results
    Given a calculated allocation has been returned
    When it is compared with the books
    Then each team's results the calculation used are compared with that team's closed results for the period

  Scenario: The sum of the shares is tested against the participation total
    Given a calculated allocation has been returned
    When it is compared with the books
    Then the sum of the teams' shares is compared with the participation total the rules give on the closed consolidated results

  Scenario: The rules version is tested against the version in force
    Given a calculated allocation has been returned
    When it is compared with the books
    Then the rules version applied is compared with the version in force for the period

  Scenario: How the rules were applied to a team is not re-judged
    Given a calculated allocation passes all three tests
    When the person reads how the rules were applied to one team
    Then the confirmation does not re-judge that application
    And a team's dispute of the application keeps the route through Product economics & profit participation

  Scenario: The comparison with the books confirms nothing by itself
    Given the comparison with the books has found no difference
    When no person has decided
    Then nothing is confirmed

  Scenario: A confirmation is told on the confirmation event only
    Given a calculated allocation has been returned
    When it is confirmed
    Then Business Support is told on the confirmation event, which carries the confirmed outcome only

  Scenario: A decline is told on its own event
    Given a calculated allocation has been returned
    When it is declined
    Then Business Support is told on the decline event, which carries the reason
    And the decline starts the recalculation in Business Support
