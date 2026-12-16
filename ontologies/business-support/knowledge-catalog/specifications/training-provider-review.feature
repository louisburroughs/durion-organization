# id: bss:catalog/specification/training-provider-review
# status: accepted
# version: 1.0.0
# steward: bss:role/people-practice-trainer
# capability: bss:capability/training-provider-review
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# Roles named here are roles from the graph, accepted in approval round 4a.
# No scenario states the measures, the collection rule or how often summaries are reviewed: none is defined.
# sources: ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 8 and 9); ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-032, bss-033)
Feature: Training provider review
  How outside training providers perform is tracked against set measures, so
  that adoption, renewal and exit rest on results.

  Scenario: The results of an engaged training provider are collected and summarised
    Given an outside training programme has been adopted and bought from a training provider
    When the review of the provider's results falls due
    Then the provider's results are collected
    And People-practice training & materials holds an up-to-date provider performance summary

  Scenario: Summaries are reviewed periodically, not case by case
    Given a provider performance summary has been made for a training provider
    When the summary is needed before the people-practice trainer has reviewed it
    Then the summary is available without waiting for that review
    And the people-practice trainer reviews the summaries periodically

  Scenario: The review informs renewal or exit and the trainer decides
    Given a training provider's programme is in use
    And People-practice training & materials holds a provider performance summary for that provider
    When the arrangement comes up for renewal or exit
    Then the provider's results are available for advice from Vendor management advice on request
    And the people-practice trainer decides whether to renew or end the arrangement
    And the review adopts, renews, ends and chooses nothing

  Scenario: A summary found wrong at review is corrected and its recommendations revisited
    Given People-practice training & materials holds a provider performance summary for a training provider
    And a recommendation has been made from that summary
    When the periodic review finds the summary wrong
    Then the summary is corrected
    And the recommendation made from it is revisited

  @proposed
  Scenario: No results are held for a provider
    Given no results have been collected for a training provider
    When a summary is asked for
    Then the caller is told that none are held
    And nothing is put in their place
