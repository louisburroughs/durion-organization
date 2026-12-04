# id: mgmt:catalog/specification/pre-employment-background-check
# status: draft
# steward: TBD
# capability: mgmt:capability/pre-employment-background-check
# sources: ontologies/management/domain-models/domain-map.md (Decisions from review, "Does new-hire
#          intake approve the hire a team has selected?"),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/new-hire-employment, stage 3)
# rules: mgmt:catalog/policy/hire-approval-on-published-conditions
# Not covered, because undecided or without evidence: what the law allows and requires (US federal and
# state first, then Canada); what a check covers and for which roles; the person's agreement and any
# dispute of a result; the screening provider; the order of the check and the offer (the check comes before the employment
# agreement, by decision; the Management Team makes the offer, by decision of 4 December 2026, and a
# check after the accepted offer is proposed in capabilities/offer-of-employment.md); the record and its
# retention. A background check is an example in the decision, not yet a published condition.
# See Open questions in capabilities/pre-employment-background-check.md.
Feature: Pre-employment background check

  Scenario: A met condition is reported to intake
    Given a background check is a published condition of employment
    And a Product Team has handed over the person it has selected
    When the check finds that the condition is met
    Then intake is told that the condition is met

  Scenario: An unmet condition is reported to intake, which declines on that condition
    Given a background check is a published condition of employment
    And a Product Team has handed over the person it has selected
    When the check finds that the condition is not met
    Then intake is told that the condition is not met
    And the hire is declined on that condition

  Scenario: A finding outside the published conditions is not a ground to decline
    Given a background check is a published condition of employment
    And the person meets every published condition of employment
    When the check turns up something no published condition covers
    Then the hire is not declined on it
    And the choice of person remains the team's decision
