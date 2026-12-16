# id: mgmt:catalog/specification/employment-eligibility-verification
# status: accepted
# version: 1.0.0
# steward: mgmt:role/employment-and-separation-officer
# capability: mgmt:capability/employment-eligibility-verification
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Decisions from review, "Does new-hire
#          intake approve the hire a team has selected?"),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/new-hire-employment, stage 5),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-090, mgmt-092, mgmt-094, mgmt-095)
# rules: mgmt:catalog/policy/hire-approval-on-published-conditions
# Not covered, because undecided or without evidence: what the law requires (US federal and state
# first, then Canada); how and by whom the verification is done; a verification that cannot be
# completed; how long the record is kept and who may see it.
# The right to work is an example in the decision, not yet a published condition.
# See Open questions in capabilities/employment-eligibility-verification.md.
Feature: Employment eligibility verification

  Scenario: A met condition is reported to intake
    Given the right to work in the jurisdiction is a published condition of employment
    And a Product Team has handed over the person it has selected
    When the verification finds that the condition is met
    Then intake is told that the condition is met

  Scenario: An unmet condition is reported to intake, which declines on that condition
    Given the right to work in the jurisdiction is a published condition of employment
    And a Product Team has handed over the person it has selected
    When the verification finds that the condition is not met
    Then intake is told that the condition is not met
    And the hire is declined on that condition

  Scenario: The verification does not weigh the team's choice of person
    Given a Product Team has handed over the person it has selected
    When the person's eligibility for employment is verified
    Then the result says only whether the published condition is met
    And the choice of person remains the team's decision

  # Order decided (open register mgmt-094): the offer is conditional and comes first; eligibility is
  # verified after it is accepted and before the hire approval and the employment agreement.
  Scenario: Eligibility is verified after the offer is accepted and before the hire is approved
    Given the selected person has accepted the offer, conditional on the published conditions
    And no hire approval has been given
    When employment eligibility is verified
    Then intake is told the outcome
    And the hire approval and the employment agreement follow the outcome

  # open register mgmt-095
  Scenario: An eligibility that is not verified lapses the offer
    Given the selected person has accepted the offer, conditional on the published conditions
    When employment eligibility is not verified
    Then intake declines the hire on that published condition and on no other ground
    And the conditional offer lapses by its own condition
    And no employment agreement is prepared
    And nothing is handed to the team
