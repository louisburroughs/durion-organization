# id: bss:catalog/specification/recruiting-partner-performance-review
# status: accepted
# version: 1.0.0
# steward: bss:role/recruiting-partner-liaison
# capability: bss:capability/recruiting-partner-performance-review
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# Roles named here are roles from the graph, accepted in approval round 4a.
# No scenario states the measures, the collection rule or how often summaries are reviewed: none is defined.
# sources: ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 6 and 8)
Feature: Recruiting partner performance review
  How engaged recruiting partners perform is tracked, so that later
  recommendations to teams are grounded in results.

  Scenario: The results of an engaged recruiting partner are collected and summarised
    Given a team has engaged a recruiting partner
    When the engagement ends or a periodic review of recruiting partners falls due
    Then the partner's results are collected from the team and from the screening of partner-sourced candidates
    And Recruiting partner sourcing holds an up-to-date partner performance summary for that partner

  @proposed
  Scenario: Summaries are reviewed periodically, not case by case
    Given a partner performance summary has been made for an engaged recruiting partner
    When the summary is needed before the recruiting partner liaison has reviewed it
    Then the summary is available without waiting for that review
    And the recruiting partner liaison reviews the summaries periodically

  Scenario: A later recommendation rests on the partner's results
    Given Recruiting partner sourcing holds a partner performance summary for a recruiting partner
    When a team asks Business Support to find recruiting partners for a hiring need
    Then the partner's results are available to ground the recommendation
    And the choice of partner is the team's

  Scenario: The review informs renewal or exit and the team decides
    Given a team has engaged a recruiting partner
    And Recruiting partner sourcing holds a partner performance summary for that partner
    When the engagement comes up for renewal or exit
    Then the partner's results are available for advice to the team
    And the team decides whether to renew or end the engagement
    And the review renews, ends and chooses nothing

  Scenario: A summary found wrong at review is corrected and its recommendations revisited
    Given Recruiting partner sourcing holds a partner performance summary for a recruiting partner
    And a recommendation of recruiting partners has been made from that summary
    When the periodic review finds the summary wrong
    Then the summary is corrected
    And the recommendation made from it is revisited
