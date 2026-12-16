# id: pt:catalog/specification/sales-target-setting
# status: accepted
# version: 1.0.0
# steward: pt:role/account-executive
# capability: pt:capability/sales-target-setting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode and mode reason),
#          ontologies/product-team/domain-models/journey-map.md (Setting sales and marketing goals, stages 2, 4 and 5),
#          ontologies/business-support/domain-models/journey-map.md (Help for a team applying a method, stage 3),
#          pt:catalog/invariant/consensus-not-voting,
#          bss:catalog/policy/marketing-and-analytics-methods-and-training-only,
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement other 18)
# Not covered, because undecided: the period targets are set for; which measures and whether they use common metric
# definitions; targets for a named customer. (Changing agreed targets is settled by Management 7: reopened only by
# consensus; it rests on the Team decision record's specification.)
# See Open questions in capabilities/sales-target-setting.md.
Feature: Sales target setting

  Scenario: Sales targets are drafted for the team to agree
    Given the team is setting its sales targets
    When the Account executive drafts the sales targets with the measures used to track them
    Then a draft of the sales targets is recorded
    And it is marked as a draft that the team has not agreed

  Scenario: The sales targets become the team's only by consensus
    Given a draft of the sales targets has been recorded
    When the team reaches consensus on the draft
    Then the targets and their measures stand as the team's sales targets
    And they can be used in the team's revenue expectation

  Scenario: Without consensus there are no agreed sales targets
    Given a draft of the sales targets has been recorded
    When the team does not reach consensus on it
    Then the draft stays a draft
    And no vote or tie-breaker makes it the team's sales targets

  Scenario: The team sets its own targets with Business Support's method
    Given the team has asked Business Support how to apply the method for choosing goals, measures and targets
    When the team asks Business Support to set its sales targets
    Then Business Support supplies the method and help in applying it and sets no target
    And the targets the team drafts with the method are the team's own

  @proposed
  Scenario: Scenarios modelled by AI are not targets
    Given AI has modelled scenarios and proposed measures for the sales targets
    When the draft is recorded
    Then only what the Account executive has chosen is in the draft
    And no modelled scenario is a sales target until the team has agreed it

  Scenario: Agreed targets reach the budget only through the revenue expectation
    Given the team has agreed its sales targets by consensus
    When the team's budget is prepared
    Then the targets are used in Revenue expectation forecasting
    And the revenue expectation, not the targets, goes to Team budget & P&L
