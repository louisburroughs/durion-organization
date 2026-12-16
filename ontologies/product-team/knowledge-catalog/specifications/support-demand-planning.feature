# id: pt:catalog/specification/support-demand-planning
# status: accepted
# version: 1.0.0
# steward: pt:role/support-specialist
# capability: pt:capability/support-demand-planning
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode, secondary mode and mode reason,
#          owner edge, relations to Project management and Business analytics),
#          ontologies/product-team/domain-models/journey-map.md (Designing and reviewing the support service, stages 2, 4 and 5),
#          pt:catalog/contract/support-request-handling, pt:catalog/contract/commitment-and-capacity-matching
# rules: pt:catalog/invariant/consensus-not-voting,
#        bss:catalog/policy/marketing-and-analytics-methods-and-training-only
# Not covered, because undecided: forecast periods; how volume becomes effort; the hand-over of the support effort
# needed to Project management; analysis from Business analytics; which role reviews the effort estimate and what
# follows a review that does not accept it; promised service levels; how long forecasts are kept.
# See Open questions in capabilities/support-demand-planning.md.
Feature: Support demand planning

  @proposed
  Scenario: Support demand is forecast and the effort needed is made known
    Given customer support requests are held in Customer support
    And the support service comes up for review
    When support demand is planned
    Then a support demand forecast is recorded without a person approving it
    And the support effort needed is available to the Support specialist
    And the effort estimate is reviewed for the team afterwards

  Scenario: Actual volume is compared with the forecast
    Given a support demand forecast was recorded for a period that has passed
    And the customer support requests for that period are held in Customer support
    When actual volume is compared with the forecast
    Then the forecast comparison is recorded for the period
    And it is available to the Support specialist for the review of the support service

  Scenario: No comparison is made for a period with no support requests held
    Given a support demand forecast was recorded for a period
    And no customer support requests are held in Customer support for that period
    When actual volume is to be compared with the forecast
    Then no comparison is recorded for the period

  Scenario: The effort needed is evidence, not a commitment or a decision
    Given the support effort needed has been recorded
    When it is asked for as a member's commitment or as the team's decision on support
    Then it is not given as either
    And matching it to members' commitments is taken to Commitment and capacity matching, and changes to support to the team's consensus decision

  Scenario: The team forecasts its own support demand
    Given the team wants its support demand forecast
    When Business Support is asked to do the forecasting
    Then the forecasting stays with the team in Customer support
    And the team may use Business Support's published analytics methods without approval
