# id: pt:catalog/specification/account-health-monitoring
# status: accepted
# version: 1.0.0
# steward: pt:role/customer-success-partner
# capability: pt:capability/account-health-monitoring
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode and mode reason, role edges),
#          ontologies/product-team/domain-models/domain-map.md (Decisions from review, non-payment),
#          ontologies/product-team/domain-models/journey-map.md (Reviewing product health and continuity,
#          stage 1; Recovering an at-risk account),
#          pt:catalog/contract/product-health-assessment,
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 19)
# rules: pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment
# Not covered, because undecided: what makes an account at risk and how health is scored; which data may
# be used and whether a flag may name a person; how account health reaches Product succession &
# continuity; whether customer success acts on a stopped account.
# See Open questions in capabilities/account-health-monitoring.md.
Feature: Account health monitoring

  @proposed
  Scenario: Each account's health is recorded from its usage and support signals
    Given an account is with Customer success & accounts
    And usage and support signals for the account are available
    When the account's health is monitored
    Then its health is recorded with the signals it rests on, without a person approving it first

  @proposed
  Scenario: An account at risk is flagged and the Customer success partner reviews the flag afterwards
    Given an account's recorded health shows it at risk
    When the account is flagged
    Then the Customer success partner can review the flag after it is raised

  Scenario: A flag decides nothing for the customer
    Given an account has been flagged at risk
    When nothing else has been decided
    Then no renewal, credit, refund, recovery action, off-boarding or contact with the customer follows from the flag alone

  Scenario: An account stopped for non-payment shows the stop and the team does not act on billing
    Given central billing has stopped an account's service for non-payment
    When the account's health is read
    Then the stop is visible to the team
    And the team neither stops nor resumes service, nor tells the customer about the stop

  Scenario: Account health is evidence for the product health review, not its judgement
    Given the team is reviewing the product's health and continuity
    When account health is collected as a health signal
    Then it stands as evidence only
    And the judgement of the product's health stays with the Continuity steward

  Scenario: Account health reaches the roadmap only aggregated
    Given the team's accounts have recorded health
    When account health is passed to Product roadmap & improvement
    Then it is passed aggregated
    And it carries no personal data and names no customer or person
