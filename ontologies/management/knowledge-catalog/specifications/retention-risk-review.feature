# id: mgmt:catalog/specification/retention-risk-review
# status: accepted
# version: 1.0.0
# steward: mgmt:role/reward-and-retention-specialist
# capability: mgmt:capability/retention-risk-review
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Human Resources; Talent retention),
#          ontologies/management/domain-models/context-map.md (engagement signals; aggregate people risk;
#          advancement and transfer outcomes), ontologies/management/domain-models/journey-map.md,
#          ontologies/technical/domain-models/journey-map.md, ontologies/management/knowledge-graph/graph.yaml,
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 17)
# rules: mgmt:catalog/policy/people-risk-reported-in-aggregate-only, mgmt:catalog/policy/published-roles-and-base-pay,
#        tech:catalog/policy/transfer-needs-selection-by-the-receiving-team, pt:catalog/policy/team-selects-its-own-members,
#        bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
# Not covered, because undecided: whether anything goes
# back to the Technical Team; which signals a
# review must draw on. See Open questions in capabilities/retention-risk-review.md.
Feature: Retention risk review

  Scenario: An approved review makes retention risks known and passes on suggested actions
    Given engagement signals have been gathered and shared with Talent retention
    And a retention-risk review has been compiled from them
    When a person holding the Reward and retention specialist role approves the review
    Then where people may leave is known in aggregate
    And the suggested actions are passed to where retention actions are decided

  @proposed
  Scenario: Nothing from a compiled review is passed on until a person has approved it
    Given a retention-risk review has been compiled by an AI agent
    When no person holding the Reward and retention specialist role has approved it
    Then nothing from the review is passed on
    And no AI agent approves the review

  Scenario: The review suggests actions and decides none
    Given an approved retention-risk review suggests an action on pay or reward
    When the suggestion is passed on
    Then any pay and reward decision is made in Pay and reward decisions, within the published pay rates
    And the review itself changes nobody's pay, reward, benefits or programmes

  Scenario: Retention-risk trends leave Talent retention only in aggregate
    Given an approved retention-risk review
    When retention-risk trends are passed to aggregate people-risk reporting
    Then they are passed in aggregate and are never about one person
    And no fact about one person that the review used leaves Human Resources

  Scenario: A report of a ready member long unselected is reviewed without requiring any team to select
    Given the Talent pathway steward has approved a report that a ready member has remained unselected for a long time
    And the report has reached Talent retention
    When the retention risk is reviewed
    Then no team is required to select the member
    And no advancement or transfer is decided
    And nothing the member said in coaching is taken into the review

  Scenario Outline: The response to a ready member long unselected is noting, a suggestion, or action within published rates
    Given a report that a ready member has remained unselected for a long time has been reviewed
    When the Management Team responds with <response>
    Then the response stays within <limit>

    Examples:
      | response               | limit                                       |
      | noting the report      | the report being noted, with nothing changed |
      | a suggestion           | a suggestion that binds no team              |
      | action                 | the published pay rates                      |

  Scenario: Signals reach the review in aggregate and coaching patterns after a privacy check
    Given engagement signals and patterns from coaching are available to a review
    When the review is compiled
    Then the engagement signals are used in aggregate only
    And the coaching patterns are used only after a privacy check
