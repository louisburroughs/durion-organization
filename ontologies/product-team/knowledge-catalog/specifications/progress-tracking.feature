# id: pt:catalog/specification/progress-tracking
# status: accepted
# version: 1.0.0
# steward: pt:role/work-coordinator
# capability: pt:capability/progress-tracking
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 3 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode and mode reason of the capability),
#          ontologies/product-team/domain-models/domain-map.md (Management, Project management),
#          ontologies/product-team/domain-models/context-map.md ("progress & trade-offs"),
#          ontologies/product-team/domain-models/journey-map.md (work-planning-cycle, stages 2 to 5),
#          pt:catalog/contract/work-planning (guarantee 1), pt:catalog/contract/trade-off-reporting (Inputs)
# rules: pt:catalog/invariant/consensus-not-voting; pt:catalog/policy/team-keeps-its-own-tmlu-records
# Not specified because undecided: from which work systems status is gathered and how it comes back from
# Product engineering; what "coordinating it across members" covers; whether the progress members see names
# who delivered what.
# Decided 7 December 2026 (ontologies/product-team/domain-models/decisions-steward-survey.md, Management 7): status
# found wrong is corrected on record, members are told, and a decision is reopened only by consensus.
# See Open questions in capabilities/progress-tracking.md.
Feature: Progress tracking
  Tracking the progress of the team's planned work and coordinating it across members.

  Background:
    Given the Product Team has planned work from an approved work plan

  @proposed
  Scenario: The progress of the planned work is visible to the team's members
    Given the status of planned work can be gathered
    When the status is gathered
    Then the progress of the planned work is recorded
    And it is visible to the team's members without anyone acting on each item

  @proposed
  Scenario: Status that cannot be gathered is not guessed
    Given the status of a piece of planned work cannot be gathered
    When the progress of the planned work is recorded
    Then no status is recorded for that work on a guess
    And that work is shown as not known

  @proposed
  Scenario: The members review the picture afterwards
    Given the progress of the planned work has been recorded and made visible
    When it is reviewed afterwards
    Then the review covers whether the recorded status is accurate
    And the progress was visible before the review

  Scenario: Progress informs the team's trade-off decision and decides nothing
    Given a trade-off in scope, time or capacity touches work under way
    When the trade-off report is drafted
    Then the progress of the planned work is available to it
    And no option is chosen by the tracking

  Scenario: Tracking changes nothing it tracks
    Given the tracked progress shows planned work that is behind
    When the progress is recorded
    Then the planned work, the commitment matches, the allocation of responsibilities and every member's TMLU are unchanged
    And the progress holds nothing of the content of a TMLU

  # Steward survey, Management 7 (7 December 2026).
  Scenario: Status found wrong at the review is corrected on record
    Given the review afterwards finds that recorded status was wrong
    And a trade-off decision of the team used that status
    When the status is corrected
    Then the correction is recorded with the earlier status shown as corrected
    And the team's members are told of the correction
    And the trade-off decision stands until the team reaches consensus to reopen it
