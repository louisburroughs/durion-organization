# id: pt:catalog/specification/plan-service-level-confirmation
# status: draft
# steward: TBD
# capability: pt:capability/plan-service-level-confirmation
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 6); ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-052)
# Roles and mode are Proposals (AI-led and human-approved; the Site reliability engineer confirms).
# Not specified because undecided: what a confirmation holds; how it reaches Pricing & subscriptions.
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

  # pt-052: Reliability monitoring stays as it is.
  Scenario: Reliability monitoring confirms nothing
    Given reliability has been measured
    Then Reliability monitoring records the measurement only
    And no plan's service levels are confirmed in it
