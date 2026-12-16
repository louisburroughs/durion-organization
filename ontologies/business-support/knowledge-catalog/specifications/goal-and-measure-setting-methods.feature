# id: bss:catalog/specification/goal-and-measure-setting-methods
# status: accepted
# version: 1.0.0
# steward: bss:role/analytics-methods-steward
# capability: bss:capability/goal-and-measure-setting-methods
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# Roles named here are roles from the graph, accepted in approval round 4a.
Feature: Goal and measure-setting methods
  Teams are given the method they use to choose their own goals,
  measures, baselines and targets and to review their own performance.
  Business Support sets no goal or target for them.

  Scenario: A team chooses its own goals and measures with the method
    Given the analytics methods steward has approved the goal and measure-setting method
    When a team picks the method up
    Then the team chooses its own goals, measures, baselines and targets with it
    And the team reviews its own performance against them
    And no team needs an approval to use the method

  Scenario: Business Support sets no goal or target for a team
    Given a team holds the goal and measure-setting method
    When Business Support is asked to choose a goal, a measure, a baseline or a target for the team
    Then Business Support declines
    And the team still holds the method
    And the choice stays with the team

  Scenario: The Management Team sets its own corporate performance measures with the method
    Given the Management Team has set its corporate themes and goals
    And the goal and measure-setting method is approved
    When the Management Team sets its corporate performance measures
    Then the Management Team chooses the measures, baselines and targets itself
    And Business Support chooses none of them

  @proposed
  Scenario: A method that is not approved is not provided
    Given a new or revised goal and measure-setting method has been drafted
    And the analytics methods steward has not approved it
    When a team picks the method up
    Then the team receives the method as last approved
