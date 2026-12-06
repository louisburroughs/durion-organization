# id: bss:catalog/specification/progress-tracking
# status: draft
# steward: TBD
# capability: bss:capability/progress-tracking
# sources: ontologies/business-support/domain-models/domain-map.md (Team Management, Project management),
#          ontologies/business-support/knowledge-graph/graph.yaml (description, mode and mode reason of the capability),
#          ontologies/business-support/domain-models/journey-map.md (team-work-planning-cycle, stages 4 and 5, outcome),
#          bss:catalog/contract/team-work-planning (guarantee 1), bss:catalog/contract/work-to-commitment-matching
#          (output "The matched work"), bss:catalog/contract/tmlu-review (Inputs; guarantee 2)
# rules: bss:catalog/policy/business-support-team-keeps-its-own-tmlu-records
# Not specified because undecided: where status is gathered from; how and how often the team reviews the
# outcome (the scenarios name the accountable role, proposed); what counts as a deviation and whether tracking
# passes it on itself; whether the progress members see names who delivered what; what follows when the review
# finds status wrong. See Open questions in capabilities/progress-tracking.md.
Feature: Progress tracking
  Tracking the progress of the Business Support Team's work items against the team's work plan.

  Background:
    Given the Business Support Team has a current, approved work plan

  Scenario: The progress of the team's work against the plan is visible without action per item
    Given the status of the planned work items can be gathered
    When the status is gathered
    Then the progress of the team's work against the plan is recorded
    And it is visible to the team's members and the Business Support work coordinator without anyone acting on each item

  Scenario: Status that cannot be gathered is not guessed
    Given the status of a planned work item cannot be gathered
    When the progress of the team's work is recorded
    Then no status is recorded for that work item on a guess
    And that work item is shown as not known

  Scenario: The outcome is reviewed after it is recorded
    Given the progress of the team's work has been recorded and made visible
    When the Business Support work coordinator reviews the outcome for the team
    Then the review covers whether the recorded progress is accurate
    And the progress was visible before the review

  Scenario: Evidence of delivered work for a TMLU review rests on matched work only
    Given planned work has been matched to a member who confirmed it
    When evidence of the member's delivered work is asked for a TMLU review
    Then the evidence shows the progress of the work matched to that member
    And it holds nothing of the content of the member's TMLU

  Scenario: Tracking acts on nothing it shows
    Given the tracked progress shows planned work behind the plan
    When the progress is recorded
    Then the work plan, the matches and the members' TMLUs are unchanged
    And no shortfall is raised and no review result is given by the tracking
