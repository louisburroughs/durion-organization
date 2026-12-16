# id: bss:catalog/specification/progress-tracking
# status: accepted
# version: 1.0.0
# steward: bss:role/bss-work-coordinator
# capability: bss:capability/progress-tracking
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 4 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Team Management, Project management),
#          ontologies/business-support/knowledge-graph/graph.yaml (description, mode and mode reason of the capability),
#          ontologies/business-support/domain-models/journey-map.md (team-work-planning-cycle, stages 4 and 5, outcome),
#          bss:catalog/contract/team-work-planning (guarantee 1), bss:catalog/contract/work-to-commitment-matching
#          (output "The matched work"), bss:catalog/contract/tmlu-review (Inputs; guarantee 2);
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 7, Team Management 8)
# rules: bss:catalog/policy/business-support-team-keeps-its-own-tmlu-records
# Decided 7 December 2026 (steward survey, Team Management 7 and 8): progress tracking only shows deviations; evidence
#          of delivered work goes to the TMLU record keeper.
# Not specified because undecided: where status is gathered from; how and how often the team reviews the
# outcome (the scenarios name the accountable role, proposed); what counts as a deviation; whether the progress members see names who delivered what; what follows when the review
# finds status wrong. See Open questions in capabilities/progress-tracking.md.
Feature: Progress tracking
  Tracking the progress of the Business Support Team's work items against the team's work plan.

  Background:
    Given the Business Support Team has a current, approved work plan

  @proposed
  Scenario: The progress of the team's work against the plan is visible without action per item
    Given the status of the planned work items can be gathered
    When the status is gathered
    Then the progress of the team's work against the plan is recorded
    And it is visible to the team's members and the Business Support work coordinator without anyone acting on each item

  @proposed
  Scenario: Status that cannot be gathered is not guessed
    Given the status of a planned work item cannot be gathered
    When the progress of the team's work is recorded
    Then no status is recorded for that work item on a guess
    And that work item is shown as not known

  @proposed
  Scenario: The outcome is reviewed after it is recorded
    Given the progress of the team's work has been recorded and made visible
    When the Business Support work coordinator reviews the outcome for the team
    Then the review covers whether the recorded progress is accurate
    And the progress was visible before the review

  @proposed
  Scenario: Evidence of delivered work for a TMLU review rests on matched work only
    Given planned work has been matched to a member who accepted it
    When evidence of the member's delivered work is asked for a TMLU review
    Then the evidence shows the progress of the work matched to that member
    And it goes to the Business Support TMLU record keeper
    And it holds nothing of the content of the member's TMLU

  # Steward survey, Team Management 7 (7 December 2026).
  Scenario: A deviation is shown and passed on to nobody
    Given the tracked progress shows planned work deviating from the plan
    When the progress is recorded
    Then the deviation is shown to the team's members
    And it is not passed on to replanning or to a TMLU review by the tracking
    And no review of any member is opened by the tracking

  Scenario: Tracking acts on nothing it shows
    Given the tracked progress shows planned work behind the plan
    When the progress is recorded
    Then the work plan, the matches and the members' TMLUs are unchanged
    And no shortfall is raised and no review result is given by the tracking
