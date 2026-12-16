# id: mgmt:catalog/specification/above-limit-price-decision
# status: accepted
# version: 1.0.0
# steward: mgmt:role/chief-executive-officer
# capability: mgmt:capability/above-limit-price-decision
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-022),
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 5),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-010, mgmt2-058, pt2-028)
# Not covered, because undecided: the upper dollar cap on the team pricing limit (draft values set, P-31, P-63, P-64; the cap is set by the Management Team at the first operating budget, K-18).
# See Open questions in capabilities/above-limit-price-decision.md.
Feature: Above-limit price decision

  Scenario: An approved price is a recorded exception for that one price
    Given a team has asked for a price above the team pricing limit
    When the accountable person approves the price
    Then the price is a recorded exception for that one price
    And the team pricing limit is unchanged

  Scenario: A service credit or refund above the limit comes here
    Given a service credit or refund exceeds the team pricing limit
    When the team asks for it
    Then it is decided here as a recorded exception
    And no separate limit for credits and refunds exists

  Scenario: A declined request is returned with reasons
    Given a team has asked for a price above the team pricing limit
    When the accountable person declines it
    Then the request is returned to the team with reasons
    And no exception is recorded

  Scenario: A price within the limit is not decided here
    Given a price is within the team pricing limit
    When it is sent here
    Then it is not decided here
    And it remains the team's own decision

  Scenario: Changing the limit is a separate act
    Given a team's requests above the limit show that the limit no longer fits
    When the limit is to change
    Then it changes only through delegated limit setting under reserved authority
    And prices are re-checked after the published limit changes

  Scenario: The exceptions recorded are the evidence for reviewing the limit
    Given above-limit prices have been approved as recorded exceptions
    When delegated limit setting collects evidence on the current limits
    Then it reads the number of exceptions from the recorded exceptions
    And no separate count is kept
    And Pricing & subscriptions owes no report of a count
