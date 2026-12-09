# id: mgmt:catalog/specification/calculated-allocation-confirmation
# status: draft
# steward: TBD
# capability: mgmt:capability/calculated-allocation-confirmation
# sources: ontologies/management/domain-models/domain-map.md (Accounting & financial reporting),
#          ontologies/management/domain-models/context-map.md (Business Support Team and Accounting & financial reporting),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 9),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-077, bss-027)
# rules: mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
# Not covered, because undecided: what the confirmation tests; a reason for a decline; how often a calculation may be repeated.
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
    And Business Support is told that the allocation is not confirmed
    And the calculation is made again

  Scenario: Confirmation does not change the figures
    Given a calculated allocation has been returned
    When it is confirmed or declined
    Then the calculated figures are as Business Support returned them
