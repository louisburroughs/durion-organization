# id: tech:catalog/specification/progress-tracking
# status: accepted
# version: 1.0.0
# steward: tech:role/work-coordinator
# capability: tech:capability/progress-tracking
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 3 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Team Management, Project management),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode, mode reason and role edges of the
#          capability; graph edge of tech:role/work-coordinator to TMLU review), ontologies/technical/domain-models/journey-map.md
#          (tmlu-commitment-shortfall trigger and stage 1), tech:catalog/contract/commitment-matching (guarantee 2),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 12)
# rules: none in the Technical Team's catalog; pt:catalog/policy/team-keeps-its-own-tmlu-records
# Not specified because undecided: from which work systems status is gathered; how a status found wrong is
# corrected in the progress record itself; whether the progress members see names who delivered what; what
# counts as delivered.
# See Open questions in capabilities/progress-tracking.md.
Feature: Progress tracking
  Tracking the progress of the team's work and making it visible to its members.

  Background:
    Given the Technical Team has a work plan
    And planned work has been matched to members' commitments in Commitment matching

  @proposed
  Scenario: The progress of the team's work is visible to its members
    Given the status of planned work can be gathered
    When the status is gathered
    Then the progress of the team's work is recorded
    And it is visible to the team's members without anyone acting on each item

  @proposed
  Scenario: Status that cannot be gathered is not guessed
    Given the status of a piece of planned work cannot be gathered
    When the progress of the team's work is recorded
    Then no status is recorded for that work on a guess
    And that work is shown as not known

  @proposed
  Scenario: The Work coordinator reviews the accuracy afterwards
    Given the progress of the team's work has been recorded and made visible
    When the Work coordinator reviews it afterwards
    Then the review covers whether the recorded status is accurate
    And the progress was visible before the review

  Scenario: Evidence of delivered work is given for a raised shortfall
    Given a member or the team has raised a shortfall in a member's TMLU commitments
    When the TMLU review asks Project management for evidence of the member's delivered work
    Then the evidence shows the progress of the planned work matched to that member's confirmed commitments
    And it holds nothing of the content of the member's TMLU

  Scenario: No evidence about a member is given unasked
    Given no member and not the team has raised a shortfall in a member's commitments
    When the tracked progress shows matched work of that member not delivered
    Then no evidence about the member is given to anyone
    And nobody is pointed to a possible shortfall

  Scenario: Evidence later found wrong reopens the TMLU review
    Given evidence of a member's delivered work has been given to a TMLU review
    When the recorded status behind that evidence later proves wrong
    Then the TMLU review is reopened
    And the member is told

  Scenario: Tracking raises no shortfall and changes nothing it tracks
    Given the tracked progress shows that planned work matched to a member's commitment is not delivered
    When the progress is recorded
    Then no shortfall is raised by the tracking
    And the work plan, the matches and the member's TMLU are unchanged
