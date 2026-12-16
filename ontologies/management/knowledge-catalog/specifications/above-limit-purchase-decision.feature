# id: mgmt:catalog/specification/above-limit-purchase-decision
# status: accepted
# version: 1.0.0
# steward: mgmt:role/chief-executive-officer
# capability: mgmt:capability/above-limit-purchase-decision
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-15),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-024),
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 5),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 11),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-029, mgmt3-062, R-31)
# Not covered, because undecided: the upper dollar cap on the outside-buying limit (draft value set, P-31).
# See Open questions in capabilities/above-limit-purchase-decision.md.
Feature: Above-limit purchase decision

  Scenario: An approved purchase is a recorded exception for that one purchase
    Given a team has asked to buy something above the outside-buying limit
    When the accountable person approves the purchase
    Then the purchase is a recorded exception for that one purchase
    And the outside-buying limit is unchanged
    And the answer is returned to the team

  Scenario: A declined purchase is returned with reasons
    Given a team has asked to buy something above the outside-buying limit
    When the accountable person declines it
    Then the request is returned to the team with reasons
    And no exception is recorded

  Scenario: A purchase within the limit is not decided here
    Given a planned purchase is within the outside-buying limit
    When it is sent here
    Then it is not decided here
    And it remains the team's own decision

  Scenario: Changing the outside-buying limit is a separate act
    Given a team's requests above the limit suggest that the limit no longer fits
    When the limit is to change
    Then it changes only through delegated limit setting

  Scenario: Payables pays an above-limit purchase only with the recorded decision
    Given the Management Team has approved a team's purchase above the outside-buying limit
    When the team passes the purchase on for payment
    Then the recorded decision comes with the purchase from the team
    And Payables does not weigh the purchase itself
