# id: mgmt:catalog/specification/employment-eligibility-verification
# status: draft
# steward: TBD
# capability: mgmt:capability/employment-eligibility-verification
# sources: ontologies/management/domain-models/domain-map.md (Decisions from review, "Does new-hire
#          intake approve the hire a team has selected?"),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/new-hire-employment, stage 4)
# rules: mgmt:catalog/policy/hire-approval-on-published-conditions
# Not covered, because undecided or without evidence: what the law requires (US federal and state
# first, then Canada); how, when and by whom the verification is done; a verification that cannot be
# completed; the record and its retention.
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

  Scenario: Eligibility is verified after the offer is accepted
    Given a hire has been approved on condition that employment eligibility is verified
    And the selected person has accepted the offer
    When employment eligibility is verified before or at the start of work
    Then the condition on the approval is met
