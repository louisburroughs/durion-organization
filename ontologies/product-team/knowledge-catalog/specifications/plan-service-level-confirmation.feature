# id: pt:catalog/specification/plan-service-level-confirmation
# status: accepted
# version: 1.0.0
# steward: pt:role/site-reliability-engineer
# capability: pt:capability/plan-service-level-confirmation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 6); ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-052); ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-032)
# Roles and mode confirmed by The Board on 9 December 2026 (AI-led and human-approved; the Site reliability engineer confirms).
# What a confirmation holds and how it reaches Pricing & subscriptions (the requires edge, no context-map row) are decided (open register 2, pt2-032).
Feature: Plan service level confirmation
  Confirming that the service levels a plan offers can be kept.

  # pt-052; Go-to-Market 6.
  Scenario: SRE confirms a plan's service levels before the team agrees the plan
    Given a drafted plan offers service levels
    And measured reliability is recorded for the product
    When the Site reliability engineer confirms that the service levels can be kept
    Then the confirmation is recorded for the team
    And the plan may go to the team for agreement

  # pt-052: where there are no measurements, the team's recorded targets.
  Scenario: Without measurements the confirmation rests on the team's recorded targets
    Given a drafted plan offers service levels
    And no reliability has been measured for the product
    And the team has recorded its own reliability targets
    When the Site reliability engineer confirms the service levels
    Then the confirmation states that it rests on the team's recorded targets

  Scenario: With neither measurements nor recorded targets nothing is confirmed
    Given a drafted plan offers service levels
    And no reliability has been measured and the team has recorded no targets
    Then no confirmation is given

  Scenario: A drafted confirmation that is not approved is not a confirmation
    Given a confirmation has been drafted
    And the Site reliability engineer has not approved it
    Then the plan's service levels are not confirmed

  Scenario: A declined confirmation does not stand
    Given a confirmation has been drafted
    When the Site reliability engineer declines it
    Then the plan's service levels are not confirmed
    And the plan is not the product's plan

  # Open register 2, pt2-032: what a confirmation records.
  Scenario: A confirmation records each service level with its basis
    Given a drafted plan offers service levels
    When the Site reliability engineer approves or declines the drafted confirmation
    Then the confirmation records the drafted plan it refers to
    And for each service level the plan offers it records the level, whether it can be met and its basis
    And the basis is measured reliability with the period measured, or the team's recorded target where nothing is measured
    And it records whether the Site reliability engineer approved or declined it, and the date

  # pt-052: Reliability monitoring stays as it is.
  Scenario: Reliability monitoring confirms nothing
    Given reliability has been measured
    Then Reliability monitoring records the measurement only
    And no plan's service levels are confirmed in it
