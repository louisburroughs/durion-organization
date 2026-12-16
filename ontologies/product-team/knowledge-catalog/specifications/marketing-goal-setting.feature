# id: pt:catalog/specification/marketing-goal-setting
# status: accepted
# version: 1.0.0
# steward: pt:role/product-marketer
# capability: pt:capability/marketing-goal-setting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode and mode reason),
#          ontologies/product-team/domain-models/journey-map.md (Setting sales and marketing goals, stages 3 and 4),
#          ontologies/business-support/domain-models/journey-map.md (Help for a team applying a method, stage 3),
#          pt:catalog/invariant/consensus-not-voting,
#          bss:catalog/policy/marketing-and-analytics-methods-and-training-only
# Not covered, because undecided: the period goals are set for; which measures, segments and channels; whether
# measures must use common metric definitions; goals against the marketing fund (changing agreed goals is settled by
# Management 7: reopened only by consensus, resting on the Team decision record's specification); whether
# baselines are a condition. See Open questions in capabilities/marketing-goal-setting.md.
Feature: Marketing goal setting

  Scenario: Marketing goals are drafted for the team to agree
    Given the team is setting its marketing goals
    When the Product marketer drafts the marketing goals with the measures they are judged by, per segment and channel
    Then a draft of the marketing goals is recorded
    And it is marked as a draft that the team has not agreed

  Scenario: The marketing goals become the team's only by consensus
    Given a draft of the marketing goals has been recorded
    When the team reaches consensus on the draft
    Then the goals and their measures stand as the team's marketing goals and agreed measures
    And the team's roles can read them

  Scenario: Without consensus there are no agreed marketing goals
    Given a draft of the marketing goals has been recorded
    When the team does not reach consensus on it
    Then the draft stays a draft
    And no vote or tie-breaker makes it the team's marketing goals

  Scenario: The team sets its own goals with Business Support's method
    Given the team has asked Business Support how to apply the method for choosing goals and measures
    When the team asks Business Support to choose its marketing goals
    Then Business Support supplies the method and help in applying it and chooses no goal or measure
    And the goals the team drafts with the method are the team's own

  @proposed
  Scenario: Candidate measures from AI are not goals
    Given AI has supplied data and candidate measures for the marketing goals
    When the draft is recorded
    Then only what the Product marketer has chosen is in the draft
    And nothing AI supplied is a marketing goal until the team has agreed it
